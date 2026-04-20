
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/model/item_from_barcode_model.dart';
import 'package:aljadco_open_balance/view/home_feture/model/open_balance_body.dart';

import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/get_returned_quntity_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/items_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/repository/invoice_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/selected_item_modedl.dart';
import 'package:decimal/decimal.dart';

import '../../../../../core/network/remote/defult_message_responce.dart';
import '../../../../home_feture/model/open_balance_init_model.dart' as open_balance;


part 'invoice_state.dart';

class InvoiceCubit extends Cubit<InvoiceState> {
  final InvoiceRepository repository;

  InvoiceCubit(this.repository) : super(InvoiceInitial());

  static InvoiceCubit get(context) => BlocProvider.of<InvoiceCubit>(context);
  InvoiceInit? invoiceInit;
  open_balance.OpenBalanceInitObj? openBalanceInitObj;
  open_balance.Branches? openBalanceBranch;
  bool noConnection = false;

  double totalPrice = 0.0;








  // Open-balance scanned items list from barcode API model.
  final List<ItemFromBarcodeObj> openBalanceItems = [];

  final TextEditingController searchProductController = TextEditingController();
  TextEditingController quantityController = TextEditingController();

  double get openBalanceGrandTotal =>
      openBalanceItems.fold<double>(0, (sum, item) {
        return round2(sum + _getOpenBalanceLineTotal(item));
      });







  void _normalizeOpenBalanceItem(ItemFromBarcodeObj item) {
    item.qty = round2(item.qty ?? 0);
    item.price = round2(item.price ?? 0);
  }

  double _getOpenBalanceLineTotal(ItemFromBarcodeObj item) {
    final quantity = item.qty ?? 0;
    final price = item.price ?? 0;
    debugPrint('price $price x qty : $quantity');
    debugPrint('total  ${price * quantity}');
    debugPrint('total R  ${round2(price * quantity)}');
    return round2(price * quantity);
  }

  Future<void> getOpenBalanceItemByBarcode(String barcode) async {
    final trimmedBarcode = barcode.trim();
    if (trimmedBarcode.isEmpty) return;

    emit(OpenBalanceBarcodeLoadingState());
    try {
      final response = await repository.getItemByBarcode(barcode: trimmedBarcode);
      if (response.isSuccess != true) {
        emit(OpenBalanceBarcodeErrorState(response.message?.toString() ?? 'تعذر جلب الصنف'));
        return;
      }

      final itemInfo = (response.obj != null && response.obj!.isNotEmpty)
          ? response.obj!.first
          : null;
      if (itemInfo == null) {
        emit(OpenBalanceBarcodeErrorState('لا يوجد صنف لهذا الباركود'));
        return;
      }

      final existingIndex = openBalanceItems.indexWhere(
        (e) => e.itemId == itemInfo.itemId && e.unitId == itemInfo.unitId,
      );

      if (existingIndex != -1) {
        final currentQty = (openBalanceItems[existingIndex].qty ?? 0).toDouble();
        openBalanceItems[existingIndex].qty = currentQty + 1;
        _normalizeOpenBalanceItem(openBalanceItems[existingIndex]);
      } else {
        final itemId = itemInfo.id;
        if (itemId == null) {
          emit(OpenBalanceBarcodeErrorState('تعذر تحديد سعر الصنف'));
          return;
        }

        final priceResponse = await repository.getItemPrice(id: itemId);
        if (priceResponse.isSuccess != true) {
          emit(OpenBalanceBarcodeErrorState(
            priceResponse.message?.toString() ?? 'تعذر جلب سعر الصنف',
          ));
          return;
        }

        itemInfo.qty = 1;
        itemInfo.price = priceResponse.obj?.price ?? 0;
        _normalizeOpenBalanceItem(itemInfo);
        openBalanceItems.add(itemInfo);
      }

      emit(OpenBalanceBarcodeSuccessState(trimmedBarcode));
      emit(InvoiceUpdatedState());
    } catch (e) {
      emit(OpenBalanceBarcodeErrorState(e.toString()));
    }
  }

  void updateOpenBalanceItemQuantity(int index, double newQuantity) {
    if (index < 0 || index >= openBalanceItems.length || newQuantity <= 0) return;
    openBalanceItems[index].qty = newQuantity;
    _normalizeOpenBalanceItem(openBalanceItems[index]);
    emit(InvoiceUpdatedState());
  }

  void updateOpenBalanceItemPrice(int index, double newPrice) {
    if (index < 0 || index >= openBalanceItems.length || newPrice <= 0) return;
    openBalanceItems[index].price = newPrice;
    _normalizeOpenBalanceItem(openBalanceItems[index]);
    emit(InvoiceUpdatedState());
  }

  void removeOpenBalanceItem(int index) {
    if (index < 0 || index >= openBalanceItems.length) return;
    openBalanceItems.removeAt(index);
    emit(InvoiceUpdatedState());
  }

  double getOpenBalanceItemQuantity(int index) {
    if (index < 0 || index >= openBalanceItems.length) return 0;
    return round2(openBalanceItems[index].qty ?? 0);
  }

  double getOpenBalanceItemPrice(int index) {
    if (index < 0 || index >= openBalanceItems.length) return 0;
    return round2(openBalanceItems[index].price ?? 0);
  }

  double getOpenBalanceItemTotal(int index) {
    if (index < 0 || index >= openBalanceItems.length) return 0;
    return _getOpenBalanceLineTotal(openBalanceItems[index]);
  }






  double round2(num value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 100).roundToDouble() / 100.0;
    } else {
      return (value * 100000).truncateToDouble() / 100000.0;
    }
  }

  Future<void> getInvoiceInit() async {
    emit(GetInvoiceInitLoadingState());

    try {
      final responce = await repository.getInvoiceInit();
      print('responce empStore ${responce.obj?.empStore}');
      print('responce empTreasury ${responce.obj?.empTreasury}');
      print('responce roundToTwo ${responce.obj?.roundedToTwoNo}');
      invoiceInit = responce;




      emit(GetInvoiceInitSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetInvoiceInitErrorState('Error: $e'));
    }
  }
  Future<void> getOpenBalanceInit() async {
    emit(GetOpenBalanceInitLoadingState());

    try {
      final responce = await repository.getOpenBalanceInit();
      print('responce branches ${responce.obj?.branches?.length}');
      print('responce docNo ${responce.obj?.docNo}');
      openBalanceInitObj = responce.obj;
      _syncOpenBalanceBranchWithInitData();




      emit(GetOpenBalanceInitSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetOpenBalanceInitErrorState('Error: $e'));
    }
  }

  void _syncOpenBalanceBranchWithInitData() {
    final branches = (openBalanceInitObj?.branches ?? const [])
        .whereType<open_balance.Branches>()
        .toList();
    if (branches.isEmpty) {
      openBalanceBranch = null;
      return;
    }

    if (openBalanceBranch == null) {
      openBalanceBranch = branches.first;
      return;
    }

    final selectedId = openBalanceBranch?.id;
    final matchedBranch = branches.where((b) => b.id == selectedId).toList();
    openBalanceBranch = matchedBranch.isNotEmpty ? matchedBranch.first : branches.first;
  }

  void changeOpenBalanceBranch(open_balance.Branches? branch) {
    openBalanceBranch = branch;
    emit(OpenBalanceBranchChangedState());
  }

  void saveOpenBalance() async{
    try{
      emit(CreateOpenBalanceLoadingState());
      if(openBalanceBranch == null){
        emit(CreateOpenBalanceErrorState('يرجى اختيار الفرع'));
        return;
      }
      if(openBalanceItems.isEmpty){
        emit(CreateOpenBalanceErrorState('يرجى إضافة أصناف للرصيد الافتتاحي'));
        return;
      }
      final items = openBalanceItems.map((item) {
        return StoreOpenDetailsDto(
          productBarcode: item.barcode,
          itemID: item.itemId,
          nameAr: item.item?.nameAr,
          price: item.price,
          productId: item.id,
          quantity: item.qty,
          totalPrice: round2((item.price ?? 0) * (item.qty ?? 0)),
            totalPriceAfterDiscount: round2((item.price ?? 0) * (item.qty ?? 0)),
          totalPriceAfterVat: round2((item.price ?? 0) * (item.qty ?? 0)),
          productCode: item.itemCode,
          itemCode: item.itemCode,
          unitId: item.unitId,
          unitName: item.unitName,



        );
      }).toList();

      OpenBalanceBody body = OpenBalanceBody (
        storeOpenDetailsDto: items,
        totalInvoice: totalPrice,
        totalInvoiceAfterDisc: totalPrice,
        totalInvoiceAfterVat: totalPrice,
        storeId: openBalanceBranch?.id,
        storeName: openBalanceBranch?.nameAr,
        nameAr:
        "رصيد افتتاحى للأصناف",
        docType: 11,
        docNo: openBalanceInitObj?.docNo,
        totalDisc: 0,
        totalInvoiceVatAmount: 0,
          date: DateTime.now().toIso8601String(),
          docDate: DateTime.now().toIso8601String()

      );
debugPrint('body : ${body.toJson()}');
      DefultMessageResponce responce =await repository.createOpenBalance(body);
      if(responce.isSuccess==true){
        emit(CreateOpenBalanceSuccessState());
      }else{
        debugPrint('error ${responce.errorMessage??responce.message}');
        emit(CreateOpenBalanceErrorState((responce.errorMessage??responce.message).toString()));
      }


    }catch(e){
      debugPrint('e $e');
      emit(CreateOpenBalanceErrorState(e.toString()));

    }
  }

  void clearData() {
    totalPrice = 0.0;
    openBalanceItems.clear();
    openBalanceBranch = null;
    openBalanceInitObj = null;
     invoiceInit = null;
     searchProductController.clear();
     quantityController.clear();
     emit(InvoiceClearedState());
  }


}
