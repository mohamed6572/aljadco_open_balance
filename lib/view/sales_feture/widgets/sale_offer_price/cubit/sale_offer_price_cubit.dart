import 'dart:developer';

import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_selected_Item.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/repository/sale_offer_price_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import '../../../../../core/utils/utils.dart';


part 'sale_offer_price_state.dart';

class SaleOfferPriceCubit extends Cubit<SaleOfferPriceState> {
  final SaleOfferPriceRepository repository;

  SaleOfferPriceCubit(this.repository) : super(SaleOfferPriceInitial());

  static SaleOfferPriceCubit get(context) => BlocProvider.of(context);

  int currentPage = 1;
  int pageSize = 50;
  bool isTable = true;
  bool isGride = false;
  double priceAfterDiscount = 0.0;
  double totalPrice = 0.0;
  AllProductsItemUnits? selectedProduct;
  List<AllProductsItemUnits> productSearchResults = [];
  List<SaleOfferSelectedItem> selectedItems = [];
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

  List<SaleOfferPriceList> saleOfferList = [];

  Future<void> getSalesOfferPrice({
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
      saleOfferList = [];
      emit(GetSaleOfferPriceLoadingState(false));
    } else {
      emit(GetSaleOfferPriceLoadingState(true));
    }

    try {
      final responce = await repository.getSaleOfferPrice(
        fromDate: fromDate,
        toDate: toDate,
        pageNumber: pageNumber,
        pageSize: pageSize,
      );
      print(responce);

      if (responce.obj!.list!.isNotEmpty) {
        log(responce.obj!.toString());
        saleOfferList.addAll(responce.obj!.list!);
        emit(GetSaleOfferPriceSuccsesState());
      } else {
        emit(GetSaleOfferPriceErrorState('لايوجد المزيد من الفواتير'));
      }
    } catch (e) {
      print(e);
      emit(GetSaleOfferPriceErrorState('Error: $e'));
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
        // If the item exists, update its quantity and retain the discount
        final existingItem = selectedItems[existingItemIndex];
        final prevQuantity = existingItem.quantity;
        final updatedQuantity = prevQuantity! + newQuantity;
        final pricePerPiece = selectedProduct!.price ?? 0;
        final total = pricePerPiece * updatedQuantity;
        final discount =
            discountValue == 0 ? existingItem.discount! : discountValue;
        final newPriceAfterDiscount = total - discount;
        selectedItems[existingItemIndex] = SaleOfferSelectedItem(
          product: selectedProduct!,
          quantity: updatedQuantity,
          discount: discountValue == 0 ? existingItem.discount! : discountValue,
          pricePerPiece: pricePerPiece,
          priceAfterDiscount: newPriceAfterDiscount.toDouble(),
        );
      } else {
        final pricePerPiece = selectedProduct!.price ?? 0;
        final totalPriceForThisItem = pricePerPiece * newQuantity;
        final newPriceAfterDiscount = totalPriceForThisItem - discountValue;
        selectedItems.add(SaleOfferSelectedItem(
          product: selectedProduct!,
          quantity: newQuantity,
          discount: discountValue,
          pricePerPiece: pricePerPiece,
          priceAfterDiscount: newPriceAfterDiscount,
        ));
      }
      totalPrice = selectedItems
          .map((item) => item.priceAfterDiscount)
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
          .map((item) => item.priceAfterDiscount)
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

    emit(ClearSelectedItemsState());
  }
  void clearAll() {
    discountController.clear();
    quantityController.clear();
    price = 0.0;
    selectedProduct = null;
    priceAfterDiscount = 0.0;
    totalPrice = 0.0;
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
      item.priceAfterDiscount =
          (item.pricePerPiece!.toDouble() * item.quantity!.toDouble()) -
              item.discount!.toDouble();

      totalPrice = selectedItems
          .map((item) => item.priceAfterDiscount)
          .fold(0.0, (previousValue, element) => previousValue + element!);

      emit(AddItemState());
    }
  }

  void decreaseItemQuantityForOne(int index) {
    if (index >= 0 && index < selectedItems.length) {
      final item = selectedItems[index];
      if (item.quantity! > 1) {
        item.quantity = item.quantity! - 1;
        item.priceAfterDiscount =
            (item.pricePerPiece!.toDouble() * item.quantity!.toDouble()) -
                item.discount!.toDouble();
        totalPrice = selectedItems
            .map((item) => item.priceAfterDiscount)
            .fold(0.0, (previousValue, element) => previousValue + element!);

        emit(AddItemState());
      } else {
        removeItemFromList(index);
      }
    }
  }

  Future<void> createSaleOfferPrice(context) async {

    print('totalPrice $totalPrice');

    if (selectedClient?.id == null) {

      emit(CreateSaleOfferPriceErrorState('يرجى اختيار عميل'));
      return;
    }
    if(selectedItems.isEmpty){
      emit(CreateSaleOfferPriceErrorState('يرجى اختيار منتج'));
      return;
    }
    emit(CreateSaleOfferPriceLoadingState());

    try {
      List<Map<String, dynamic>> saleSaleOfferPriceDetails =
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
          "productBarcode": item.product.barcode ?? '',
          "totalPriceAfterVat": item.priceAfterDiscount,
          // "totalPrice": item.priceAfterDiscount,
          "totalPriceAfterDiscount": item.priceAfterDiscount,

          // "totalDisc": 0,
        };
      }).toList();

      var requestBody = {
        "nameAr": serial,//Serial
        "cash": totalPrice,
        //"totalInvoice": totalPrice,
        // "totalDisc": 0,
        "docDate": DateTime.now().toIso8601String(),
        "docNo": docNo,//from init
        "totalInvoiceAfterDisc": totalPrice,
        "totalInvoiceVatAmount": 0.0,
        "totalInvoiceAfterVat": totalPrice, //
        "clientId":selectedClient?.id ?? 0.0,
      "clientName":selectedClient?.nameAr??'',
      "notes": "SaleOfferPrice created via mobile app",
        "isMobile": true,
        "saleOfferPriceDetailsDto": saleSaleOfferPriceDetails,
        "paymentType": 1,
      };

      print('requestBody $requestBody');
      final response = await repository.createSaleOfferPrice(requestBody);

      if ( response.isSuccess ==true) {
        print('ree ${response}');
        // print(
        //     'ree ${response.data['Obj']['SaleSaleOfferPriceDetails'][0]['SaleSaleOfferPriceId']}');

        emit(CreateSaleOfferPriceSuccessState());
        //  '${response.data['Obj']['SaleSaleOfferPriceDetails'][0]['SaleSaleOfferPriceId']}'));
        clearSelectedItems();
      } else {
        print('Failed to create sale offer price: ${response.message}');
        emit(CreateSaleOfferPriceErrorState('${response.message}'));
      }
    } catch (e) {
      print('Error: $e');
      emit(CreateSaleOfferPriceErrorState('Error: $e'));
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

  Future<void> getSaleOfferPriceInit() async {
    emit(GetSaleOfferPriceInitLoadingState());
    try {
      final response = await repository.GetSaleOfferPriceInit({});
        print('/////////////////////////////////////////////////////////////////////////////////////////////}');
      print(response);
      print(response.data['Obj']['docNo']);
      print(response.data['Obj']['Serial']);
      docNo = response.data['Obj']['docNo'];
      serial = response.data['Obj']['Serial'];
      print('/////////////////////////////////////////////////////////////////////////////////////////////}');

      emit(GetSaleOfferPriceInitSuccessState());


    } catch (e) {
      print('Error: $e');
      emit(GetSaleOfferPriceInitErrorState('Error: $e'));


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
    emit(SaleOfferPriceInitial()); // Reset to the initial state
  }

 void editSaleOfferPriceInit(SaleOfferPriceList data) {
    emit(GetSaleOfferPriceInitLoadingState());
print(data.docNo);
    try {
      selectedItems = data.saleOfferPriceDetails!
          .map((item) => SaleOfferSelectedItem(

                product: AllProductsItemUnits(
unitName: item.nameAr,
                  id: item.productId,
                  itemId: item.itemID,

                  nameAr: item.nameAr,
                  price: item.price,
                  barcode: item.productBarcode,
                  unitId: item.uniteId,
                ),
                quantity: item.quantity,
                discount: item.discount,
                pricePerPiece: item.price,
                priceAfterDiscount: item.totalPriceAfterDiscount?.toDouble(),
              ))
          .toList();
      docNo = data.docNo!;
      docId = data.id!;
      serial = data.nameAr!;
      totalPrice = selectedItems
          .map((item) => item.priceAfterDiscount)
          .fold(0.0, (previousValue, element) => previousValue + element!);
      emit(GetSaleOfferPriceInitSuccessState());
    } catch (e) {
      emit(GetSaleOfferPriceInitErrorState('Error: $e'));
    }
  }


void editSaleOfferPrice()async{
  emit(UpdateSaleOfferPriceLoadingState());
  try {
    List<Map<String, dynamic>> saleSaleOfferPriceDetails =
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
      "notes": "SaleOfferPrice created via mobile app",
      "isMobile": true,
      "saleOfferPriceDetailsDto": saleSaleOfferPriceDetails,
      "paymentType": 1,
    };

    print('requestBody $requestBody');
    final response = await repository.updateSaleOfferPrice(requestBody);

    if (response.statusCode == 200 && response.data['IsSuccess']) {
      print('ree ${response.data}');
      emit(UpdateSaleOfferPriceSuccessState());
      //clearSelectedItems();
    } else {
      print('Failed to update sale offer price: ${response.data['Message']}');
      emit(UpdateSaleOfferPriceErrorState('${response.data['Message']}'));
    }
  } catch (e) {
    print('Error: $e');
    emit (UpdateSaleOfferPriceErrorState('Error: $e'));
}}

  void deleteSaleOfferPrice(num num)async {
    emit(DeleteSaleOfferPriceLoadingState());
   await repository.deleteSaleOfferPrice(num).then((value) {
     currentPage = 1; // Reset to first page
      getSalesOfferPrice();
     // emit(DeleteSaleOfferPriceSuccessState());
    }).catchError((e) {
      emit(DeleteSaleOfferPriceErrorState('Error: $e'));
    });
  }














  Future<String> printSaleOffer({
    required num id,
    required BuildContext context,
  }) async {
    emit(PrintSaleOfferLoadingState()); // Emit loading state
    try {
      final invoice = await repository.printSaleOffer(id);

      print('Invoice retrieved: $invoice');
      emit(PrintSaleOfferSuccessState()); // Emit success state
      return invoice;
    } catch (error) {
      print('Error fetching invoice: $error');

      String errorMessage = 'An error occurred while fetching the invoice'; // Default error message

      if (error is DioException && error.response != null) {
        // Extract the error message from the API response
        final responseData = error.response!.data;
        errorMessage = responseData['Message'] ?? errorMessage;
      }

      emit(PrintSaleOfferErrorState(errorMessage)); // Emit error state with the API message
      return ''; // Return empty string to indicate failure
    }
  }














}
