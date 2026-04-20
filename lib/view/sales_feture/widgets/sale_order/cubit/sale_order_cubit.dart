
import 'dart:developer';

import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/models/add_sale_order_body.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/models/get_paged_sale_order_body.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/models/sale_order_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/models/sale_order_selected_Item.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/repository/sale_order_repository.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../invoice_sales/add_sales_invoice/models/all_product_model.dart';
import '../models/sale_order_init_model.dart';
part 'sale_order_state.dart';

class SaleOrderCubit extends Cubit<SaleOrderState> {
  final SaleOrderFeatureRepository repository;

  SaleOrderCubit(this.repository) : super(SaleOrderInitial());

  static SaleOrderCubit get(context) => BlocProvider.of(context);

  int currentPage = 1;
  int pageSize = 50;
  bool isTable = true;
  bool isGride = false;
  double priceAfterDiscount = 0.0;
  double totalPrice = 0.0;
  double totalDis = 0.0;
  double totalVat = 0.0;
  AllProductsItemUnits? selectedProduct;
  List<AllProductsItemUnits> productSearchResults = [];
  List<SaleOrderSelectedItem> selectedItems = [];
String serial = '';
num docNo = 0;
num docId = 0;
  List<clientName_Obj> searchResults = [];
  List<clientName_Obj> allClients = [];
  num price = 0.0;
  clientName_Obj? selectedClient;
  final TextEditingController searchCustomersController = TextEditingController();
  final TextEditingController invoiceNumberController = TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController searchProductController = TextEditingController();
  final TextEditingController quantityController = TextEditingController();
  final TextEditingController priceController = TextEditingController();

  void changeView(text) {
    if (text == 'table') {
      isTable = true;
      isGride = false;
      emit(ChangeView());
    }
    if (text == 'gride') {
      isTable = false;
      isGride = true;
      emit(ChangeView());
    }
    if (text == 'list') {
      isTable = false;
      isGride = false;
      emit(ChangeView());
    }
  }

  List<SaleOrderList> saleOrderList = [];

  Future<void> getsaleOrder({
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
    bool isLoadingMore = false,
  }) async
  {
    toDate =
        toDate == '' ? DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 1))) : toDate;

    if (!isLoadingMore) {
      saleOrderList = [];
      emit(GetSaleOrderLoadingState(false));
    } else {
      emit(GetSaleOrderLoadingState(true));
    }

    try {
      final responce = await repository.getSaleOrder(
        saleOrderBody: GetSaleOrderBody(
          fromDate: fromDate,
          toDate: toDate,
          pageNumber: pageNumber,
          pageSize: pageSize,
        )
      );
      print(responce);

      if (responce.obj!.list!.isNotEmpty) {
        log(responce.obj!.toString());
        saleOrderList.addAll(responce.obj!.list!);
        emit(GetSaleOrderSuccsesState());
      } else {
        emit(GetSaleOrderErrorState('لايوجد المزيد من الفواتير'));
      }
    } catch (e) {
      print(e);
      emit(GetSaleOrderErrorState('Error: $e'));
    }
  }

  Future<void> searchProduct(String query) async {
    quantityController.text = '1';
    if (query.isEmpty) {
      emit(GetAllProductSuccessState());
      return;
    }

    emit(SearchProductLoadingState());

    try {
      productSearchResults.clear();
      final products = await repository.searchProduct(query);
      products.obj?.pagedResult?.forEach((element) {
        element.itemUnits?.forEach((unit) {
          unit.nameAr = '${element.nameAr} - ${unit.unitName}';
          unit.nameEn = '${element.nameEn} - ${unit.unitName}';
          productSearchResults.add(unit);
        });
      });
   //   productSearchResults = products.obj?.pagedResult ?? [];
      emit(SearchProductSuccessState());
    } catch (e) {
      emit(SearchProductErrorState('Error: $e'));
    }
  }

  void calculatePrice() {
    if (selectedProduct != null) {
      num productPrice = selectedProduct!.price ?? 0;
      double discountValue = double.tryParse(discountController.text) ?? 0;
      double priceAfterDiscount = (productPrice - discountValue);

      if (priceAfterDiscount < 0) priceAfterDiscount = 0;
      addItemToList();
    }
  }

  void addItemToList() {
    print(
        'add item to list////////////////////////////////////////////////////////////////////////////////');
    print('add item to list');
    if (selectedProduct != null) {
      final newQuantity = int.tryParse(quantityController.text) ?? 1;
      final discountValue = double.tryParse(discountController.text) ?? 0;

      print('newQuantity $newQuantity');
      print('discountValue $discountValue');
      final existingItemIndex = selectedItems
          .indexWhere((item) => item.product.id == selectedProduct!.id);

      if (existingItemIndex != -1) {
        final existingItem = selectedItems[existingItemIndex];
        final updatedQuantity = existingItem.quantity! + newQuantity;
        final pricePerPiece = selectedProduct!.price ?? 0;

        final total = pricePerPiece * updatedQuantity;
        final discount = discountValue == 0 ? existingItem.discount! : discountValue;

        final netPrice = total - discount;
       // final vatAmount = netPrice * (selectedProduct?.vat ?? 0) / 100;
        final vatAmount = netPrice * (15 ?? 0) / 100;

        selectedItems[existingItemIndex] = SaleOrderSelectedItem(
          product: selectedProduct!,
          quantity: updatedQuantity,
          vat: vatAmount,
          discount: discount,
          pricePerPiece: pricePerPiece,
          priceAfterDiscount: netPrice,
          priceAfterVat: netPrice + vatAmount,
        );
      } else {
        final pricePerPiece = selectedProduct!.price ?? 0;
        final totalPriceForThisItem = pricePerPiece * newQuantity;

        final netPrice = totalPriceForThisItem - discountValue;
       // final vatAmount = netPrice * (selectedProduct?.vat ?? 0) / 100;
        final vatAmount = netPrice * (15 ?? 0) / 100;

        selectedItems.add(SaleOrderSelectedItem(
          product: selectedProduct!,
          quantity: newQuantity,
          discount: discountValue,
          pricePerPiece: pricePerPiece,
          vat: vatAmount,
          priceAfterDiscount: netPrice,
          priceAfterVat: netPrice + vatAmount,
        ));
      }
      totalPrice = selectedItems
          .map((item) => item.priceAfterVat)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      totalDis = selectedItems
          .map((item) => item.discount)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      totalVat = selectedItems
          .map((item) => item.vat)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      print("Total Price: $totalPrice");
      selectedItems.forEach((item) {
        print(
            "Item: ${item.product.nameAr}, Price: ${item.pricePerPiece}, Discount: ${item.discount}, Quantity: ${item.quantity}, Price After Discount: ${item.priceAfterDiscount}");
      });
      emit(AddItemState());
      clearSelectedItems();
    }
  }

  void removeItemFromList(int index) {
    if (index >= 0 && index < selectedItems.length) {
      selectedItems.removeAt(index);
      totalPrice = selectedItems
          .map((item) => item.priceAfterVat)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      totalDis = selectedItems
          .map((item) => item.discount)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      totalVat = selectedItems
          .map((item) => item.vat)
          .fold(0.0, (previousValue, element) => previousValue + element!);

      emit(RemoveItemState());
    }
  }

  void clearSelectedItems() {
    discountController.clear();
    quantityController.clear();
    price = 0.0;
    selectedProduct = null;
    priceAfterDiscount = 0.0;
    priceController.clear();

    emit(ClearSelectedItemsState());
  }
  void clearAll() {
    discountController.clear();
    quantityController.clear();
    price = 0.0;
    selectedProduct = null;
    priceAfterDiscount = 0.0;
    totalPrice = 0.0;
    totalVat=0.0;
    totalDis=0.0;
    selectedItems = [];
    searchCustomersController.clear();
    invoiceNumberController.clear();
    searchProductController.clear();
    searchProductController.clear();
    priceController.clear();
     selectedClient = null;

    emit(ClearSelectedItemsState());
  }

  void increaseItemQuantityForOne(int index) {
    if (index >= 0 && index < selectedItems.length) {
      final item = selectedItems[index];

      item.quantity = item.quantity! + 1;
      print('discount ${item.discount}');

      item.priceAfterDiscount =
          ((item.pricePerPiece!.toDouble() * item.quantity!.toDouble()) -
              item.discount!.toDouble());

      final vatAmount = item.priceAfterDiscount! * (15 ?? 0) / 100;
      print('vatAmount $vatAmount');
      item.vat=vatAmount;
      item.priceAfterVat = item.priceAfterDiscount! + vatAmount;
      print('price after discont ${item.priceAfterDiscount}');
      print('price after vat ${item.priceAfterVat}');

      totalPrice = selectedItems
          .map((item) => item.priceAfterVat)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      print('total price $totalPrice');
      totalDis = selectedItems
          .map((item) => item.discount)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      print('total discount $totalDis');
      totalVat = selectedItems
          .map((item) => item.vat)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      print('total vat $totalVat');
      emit(AddItemState());
    }
  }

  void decreaseItemQuantityForOne(int index) {
    if (index >= 0 && index < selectedItems.length) {
      final item = selectedItems[index];
      if (item.quantity! > 1) {
        item.quantity = item.quantity! - 1;

      //  item.quantity = item.quantity! - 1;

        item.priceAfterDiscount =
            (item.pricePerPiece!.toDouble() * item.quantity!.toDouble()) -
                item.discount!.toDouble();

        final vatAmount = item.priceAfterDiscount! * (15 ?? 0) / 100;
        item.vat=vatAmount;
        item.priceAfterVat = item.priceAfterDiscount! + vatAmount;
        totalPrice = selectedItems
            .map((item) => item.priceAfterVat)
            .fold(0.0, (previousValue, element) => previousValue + element!);
        totalDis = selectedItems
            .map((item) => item.discount)
            .fold(0.0, (previousValue, element) => previousValue + element!);
        totalVat = selectedItems
            .map((item) => item.vat)
            .fold(0.0, (previousValue, element) => previousValue + element!);
        emit(AddItemState());
      } else {
        removeItemFromList(index);
      }
    }
  }

  Future<void> createSaleOrder(context) async {
//getSaleOrderInit();
    print('docNo ${saleOrderInitModel?.obj?.docNo}');
    print('docNo ${saleOrderInitModel?.obj?.serial}');
    print('totalPrice $totalPrice');

    if (selectedClient?.id == null) {

      emit(CreateSaleOrderErrorState('يرجى اختيار عميل'));
      return;
    }
    if(selectedItems.isEmpty){
      emit(CreateSaleOrderErrorState('يرجى اختيار منتج'));
      return;
    }
    emit(CreateSaleOrderLoadingState());

    try {
      List<SaleOrderDetailsDto> saleSaleOrderDetails =

          selectedItems.map((item) {
        //var totalDis = item.discount!  ;
        return SaleOrderDetailsDto(

          price: item.pricePerPiece,
         discount: item.discount,
         vat: 15,
          itemID: item.product.itemId,
          itemCode: item.product.itemCode,

          vatAmount: item.vat,
          quantity: item.quantity,
          uniteId: item.product.unitId,
          productId: item.product.id,
         productBarcode: item.product.barcode ,
          totalPriceAfterVat: item.priceAfterVat,
          // "totalPrice": item.priceAfterDiscount,
         totalPriceAfterDiscount: item.priceAfterDiscount,
            totalDisc: item.discount,
          totalPrice: item.priceAfterDiscount,





          // "totalDisc": 0,
        );
      }).toList();

      AddSaleOrderBody requestBody =
          AddSaleOrderBody(
            nameAr: serial,
            debt: totalPrice,
            cash: 0,
            visa: 0,
            paymentType: 2,
            totalDiscRate: 0,
            //docType: 10,
            docDate: DateTime.now().toIso8601String(),
            docNo: docNo,
            totalDisc: totalDis,
            totalInvoice: totalPrice-totalVat,
            totalInvoiceAfterDisc: (totalPrice-totalDis)-totalVat,
            totalInvoiceAfterVat: totalPrice,
            totalInvoiceVatAmount: totalVat,
            totalInvoiceDu: totalPrice,
            exchangePrice: 1,
            equalvment: 0,
            isStoreRow: false,
            notes: "SaleOrder created via mobile app",
            saleOrderDetailsDto: saleSaleOrderDetails,
            clientId: selectedClient?.id,
            clientName: selectedClient?.nameAr,
            clientType: 1,
            storeId: saleOrderInitModel?.obj?.empStore




          );

      final response = await repository.createSaleOrder(requestBody);

      if ( response.isSuccess==true) {
        print('ree ${response.obj?.toJson()}');
        // print(
        //     'ree ${response.data['Obj']['SaleSaleOrderDetails'][0]['SaleSaleOrderId']}');

        emit(CreateSaleOrderSuccessState());
        //  '${response.data['Obj']['SaleSaleOrderDetails'][0]['SaleSaleOrderId']}'));
        clearSelectedItems();
      } else {
        print('Failed to create sale offer price: ${response.message}');
        emit(CreateSaleOrderErrorState('${response.message}'));
      }
    } catch (e) {
      print('Error: $e');
      emit(CreateSaleOrderErrorState('Error: $e'));
    }
  }
  Future<void> searchCustomers(String query, {bool isEdit = false}) async {
    if (query.isEmpty) return;

    emit(SearchCustomersLoadingState());

    try {
      final clients = await repository.searchCustomers(query);
      print('clients ${clients.obj?[0].toJson()}');
      if(isEdit){
        selectedClient = clients.obj?[0];
      }
      searchResults = clients.obj ?? [];
      emit(SearchCustomersSuccessState());
    } catch (e) {
      emit(SearchCustomersErrorState('Error: $e'));
    }
  }
  SaleOrderInitModel? saleOrderInitModel;
  Future<void> getSaleOrderInit() async {
    emit(GetSaleOrderInitLoadingState());
    try {
      final response = await repository.getSaleOrderInit();
        print('/////////////////////////////////////////////////////////////////////////////////////////////}');
saleOrderInitModel=response;
      docNo = response.obj?.docNo??0;
      serial = response.obj?.serial??'';
      var defClient = response.obj?.defaultClient;
      selectedClient=clientName_Obj(
        nameAr: defClient?.nameAr,
        nameEn: defClient?.nameEn,
        id: defClient?.id,
        clientCode: defClient?.clientCode,
      );

      print('/////////////////////////////////////////////////////////////////////////////////////////////}');

      emit(GetSaleOrderInitSuccessState());


    } catch (e) {
      print('Error: $e');
      emit(GetSaleOrderInitErrorState('Error: $e'));


    }
  }
  void dispose() {
    searchCustomersController.clear();
    invoiceNumberController.clear();
    discountController.clear();
    searchProductController.clear();
    quantityController.clear();
    selectedItems.clear();
    productSearchResults.clear();
    searchResults.clear();
    totalPrice = 0.0;
    selectedClient = null;
    selectedProduct = null;
    emit(SaleOrderInitial()); // Reset to the initial state
  }

//  void editSaleOrderInit(SaleOrderList data) {
//     emit(GetSaleOrderInitLoadingState());
// print(data.docNo);
//     try {
//       selectedItems = data.saleOrderDetails!
//           .map((item) => SaleOrderSelectedItem(
//
//                 product: AllProductsItemUnits(
// unitName: item.nameAr,
//                   id: item.productId,
//                   itemId: item.itemID,
//
//                   nameAr: item.nameAr,
//                   price: item.price,
//                   barcode: item.productBarcode,
//                   unitId: item.uniteId,
//                 ),
//                 quantity: item.quantity,
//                 discount: item.discount,
//                 vat: item.vat,
//                 pricePerPiece: item.price,
//                 priceAfterDiscount: item.totalPriceAfterDiscount?.toDouble(),
//               ))
//           .toList();
//       docNo = data.docNo!;
//       docId = data.id!;
//       serial = data.nameAr!;
//       totalPrice = selectedItems
//           .map((item) => item.priceAfterDiscount)
//           .fold(0.0, (previousValue, element) => previousValue + element!);
//       totalDis = selectedItems
//           .map((item) => item.discount)
//           .fold(0.0, (previousValue, element) => previousValue + element!);
//       totalVat = selectedItems
//           .map((item) => item.vat)
//           .fold(0.0, (previousValue, element) => previousValue + element!);
//       emit(GetSaleOrderInitSuccessState());
//     } catch (e) {
//       emit(GetSaleOrderInitErrorState('Error: $e'));
//     }
//   }


void editSaleOrder()async{
  emit(UpdateSaleOrderLoadingState());
  try {
    List<Map<String, dynamic>> saleSaleOrderDetails =
        selectedItems.map((item) {
      //var totalDis = item.discount!  ;
      return {
        "price": item.pricePerPiece,
        "discount": item.discount,
        "vat": 0,
        "itemID": item.product.id,
        "quantity": item.quantity,
        "uniteId": item.product.unitId,
        "productId": item.product.id,
        "productBarcode": item.product.barcode ?? 0,
        "totalPriceAfterVat": item.priceAfterDiscount,
        // "totalPrice": item.priceAfterDiscount,
        "totalPriceAfterDiscount": item.priceAfterDiscount,

        // "totalDisc": 0,
      };
    }).toList();

    var requestBody = {
'id': docId,
      'nameAr': serial,//Serial
      "cash": totalPrice,
      //"totalInvoice": totalPrice,
      // "totalDisc": 0,
      "docDate": DateTime.now().toIso8601String(),
      "docNo": docNo,//from init
      "totalInvoiceAfterDisc": totalPrice,
      "totalInvoiceVatAmount": 0,
      "totalInvoiceAfterVat": totalPrice, //
      "clientId":selectedClient?.id ?? 0,
      "clientName":selectedClient?.nameAr??'',
      "notes": "SaleOrder created via mobile app",
      "isMobile": true,
      "saleOrderDetailsDto": saleSaleOrderDetails,
      "paymentType": 1,
    };

    print('requestBody $requestBody');
    final response = await repository.updateSaleOrder(requestBody);

    if (response.statusCode == 200 && response.data['IsSuccess']) {
      print('ree ${response.data}');
      emit(UpdateSaleOrderSuccessState());
      //clearSelectedItems();
    } else {
      print('Failed to update sale offer price: ${response.data['Message']}');
      emit(UpdateSaleOrderErrorState('${response.data['Message']}'));
    }
  } catch (e) {
    print('Error: $e');
    emit (UpdateSaleOrderErrorState('Error: $e'));
}}

  void deleteSaleOrder(num num)async {
    emit(DeleteSaleOrderLoadingState());
   await repository.deleteSaleOrder(num).then((value) {
     currentPage = 1; // Reset to first page
      getsaleOrder();
     // emit(DeleteSaleOrderSuccessState());
    }).catchError((e) {
      emit(DeleteSaleOrderErrorState('Error: $e'));
    });
  }














  Future<String> printSaleOrder({
    required num id,
    required BuildContext context,
  }) async {
    emit(PrintSaleOrderLoadingState()); // Emit loading state
    try {
      final invoice = await repository.printSaleOrder(id);

      print('Invoice retrieved: $invoice');
      emit(PrintSaleOrderSuccessState()); // Emit success state
      return invoice;
    } catch (error) {
      print('Error fetching invoice: $error');

      String errorMessage = 'An error occurred while fetching the invoice'; // Default error message

      if (error is DioException && error.response != null) {
        // Extract the error message from the API response
        final responseData = error.response!.data;
        errorMessage = responseData['Message'] ?? errorMessage;
      }

      emit(PrintSaleOrderErrorState(errorMessage)); // Emit error state with the API message
      return ''; // Return empty string to indicate failure
    }
  }














}
