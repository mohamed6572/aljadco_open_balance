import 'dart:convert';
import 'dart:developer';

import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/location_service.dart';
import 'package:aljadco_open_balance/models/client_init_model.dart';
import 'package:aljadco_open_balance/view/client_feature/models/get_client_body.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/get_sale_offer_by_name_ar_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/get_item_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/get_returned_quntity_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/invoice_serial_responce_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/items_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/repository/invoice_repository.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/selected_item_modedl.dart';
import 'package:location/location.dart';
import 'package:uuid/uuid.dart';

import '../../invoice_return_sales/models/return_data_model.dart';
import '../add_sales_invoice/models/all_product_model.dart';
import '../add_sales_invoice/models/invoice_requst.dart';
import '../models/client_and_company_data_model.dart';
import '../models/item_offer_model.dart';

part 'invoice_state.dart';

class InvoiceCubit extends Cubit<InvoiceState> {
  final InvoiceRepository repository;

  InvoiceCubit(this.repository) : super(InvoiceInitial());

  static InvoiceCubit get(context) => BlocProvider.of<InvoiceCubit>(context);
  InvoiceInit? invoiceInit;
  ScreenSetting? selectedScreenSetting;
  int paymentType = 1;
  int offlineindex = 0;
  bool offlineMode = false;
  bool noConnection = false;

  //userData?.isSalesRepresentative == true
  final ValueNotifier<bool> isPriceValid = ValueNotifier(false);
  double totalPrice = 0.0;
  int currentPage = 1;
  int pageSize = 50;
  int returnCurrentPage = 1;
  int returnPageSize = 50;
  num price = 0.0;
  double priceAfterDiscount = 0.0;
  double? longitude;
  double? latitude;

  bool isTable = true;
  bool isGride = false;
  bool ifInvoiceUnderReview = false;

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

  void changeUnderReview() {
    ifInvoiceUnderReview = !ifInvoiceUnderReview;
    emit(ChangeView());
  }

  final LocationService _locationService = LocationService();

  clientName_Obj? selectedClient;

  Future<void> getClients() async {

debugPrint('Fetching clients from API..----------------------------------------.');


      emit(GetClientsLoading());


    try {
      final response = await repository.getClients(GetClientBody(
        pageNumber: currentPage,
        pageSize: 300,
      ));

      final newItems = response.obj ?? [];



          clientsLocal = newItems;
          await  AuthLocalDataSource.cacheData(
              data: clientsLocal.map((e) => e.toJson()).toList(),
              key: keyString.clientsCash);



        emit(GetClientsSuccess());

    } catch (e) {
      emit(GetClientsError(e.toString()));
    }
  }

  GetSaleOfferByNameArObj? selectedSaleOffer;

  ////
  ClientInitObj? clientInitObj;

  ClientGroupManagment? selectedClientGroupManagment;

  ////
  //PagedResult? selectedProductType;
  AllProductsItemUnits? selectedProduct;
  InvoiceModel? invoiceModel;

  AllProductModel? allProductmodel;
  ItemsModel? allItemsByGroupmodel;
  ItemGroups? selectedGroup;
  ItemsUnits? selectedItemUnit;
  List<ItemGroups>? selectedAllGroup;
  List<ItemGroups>? allItemsByGroupsList;
  bool isAllSelected = true;
  bool isSelected = false;
  List<Trx>? trxList = [];
  List<Trx>? invoicesUnderReview = [];
  List<Trx>? searchedInvoiceList = [];
  List<Trx>? searchedInvoiceUnderReviewList = [];
  List<clientName_Obj> searchResults = [];
  List<GetSaleOfferByNameArObj>? saleOfferSearchResults = [];
  List<clientName_Obj> allClients = [];
  List<clientName_Obj> clientsCashed = [];
  List<AllProductsItemUnits> productSearchResults = [];
  List<ItemsUnits> productSearchResultsLocal = [];
  List<ItemsUnits> allItems = [];
  List<PagedResult> dProductSearchResults = [];
  List<D_SelectedItem> dSelectedItems = [];
  List<AllProductsItemUnits>? allProducts = [];

  ////
  List<PricePolicy>? clientInit_pricePolicyList;
  List<Sales>? clientInit_salesList;
  List<ClientGroupManagment>? clientInit_clientGroupManagmentList;
  List<SupplierGroupManagment>? clientInit_supplierGroupManagmentList;

  ////
  final TextEditingController invoiceNumberController = TextEditingController();
  final TextEditingController invoiceUnderReviewNumberController =
  TextEditingController();
  final TextEditingController discountController = TextEditingController();
  final TextEditingController searchProductController = TextEditingController();
  TextEditingController quantityController = TextEditingController();
  final TextEditingController cashController = TextEditingController();
  final TextEditingController allDiscountController = TextEditingController();
  final TextEditingController allDiscountPersentageController =
  TextEditingController();
  final TextEditingController visaController = TextEditingController();
  final TextEditingController debtController = TextEditingController();
  final TextEditingController offlineListNameController =
  TextEditingController();
  final TextEditingController searchCustomersController =
  TextEditingController();
  final TextEditingController searchSaleOfferController =
  TextEditingController();
  final TextEditingController returnInvoiceDetails = TextEditingController();

  final TextEditingController nameAR = TextEditingController();
  final TextEditingController nameEN = TextEditingController();
  final TextEditingController phoneN = TextEditingController();
  final TextEditingController address = TextEditingController();
  final TextEditingController taxN = TextEditingController();
  final TextEditingController descountN = TextEditingController(text: '0.0');

  // Methods for searching customers and products

  Future<void> searchCustomers(String query) async {
    // If user clears the search field, show nothing or all clients
    if (query
        .trim()
        .isEmpty) {
      searchResults = [];
      emit(SearchCustomersSuccessState());
      return;
    }

    emit(SearchCustomersLoadingState());

    try {
      final clients = await repository.searchCustomers(query);

      // Safety check: ensure we are still relevant to the current search query
      if (searchCustomersController.text
          .trim()
          .isNotEmpty) {
        searchResults = clients.obj ?? [];
        emit(SearchCustomersSuccessState());
      }
    } catch (e) {
      emit(SearchCustomersErrorState('Error: $e'));
    }
  }

  Future<void> searchSaleOfferByNameAr(String query) async {
    if (query.isEmpty) return;

    emit(SearchSaleOfferLoadingState());

    try {
      final saleOffers = await repository.searchSaleOffer(query);
      print('saleOffers ${saleOffers.obj}');
      saleOfferSearchResults = saleOffers.obj ?? [];
      print('saleOfferSearchResults ${saleOfferSearchResults}');
      emit(SearchSaleOfferSuccessState());
    } catch (e) {
      emit(SearchSaleOfferErrorState('Error: $e'));
    }
  }

  Future<void> getCustomers() async {
    emit(GetCustomersLoadingState());
    allClients = [];
    try {
      final clients = await repository.getCustomers();
      print('clients ${clients['Obj']['clients']}');
      clients['Obj']['clients'].forEach((element) {
        print('element ${element}');
        allClients.add(clientName_Obj.fromJson(element));
      });
      emit(GetCustomersSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetCustomersErrorState('Error: $e'));
    }
  }

  void selectScreenSetting(ScreenSetting screen) {
    selectedScreenSetting = screen;
    emit(SelectedScreenSettingState());
    getInvoiceSerial(screenSettingId: selectedScreenSetting?.id);
  }

  InvoiceSerialResponce? invoiceSerialResponce;

  Future<void> getInvoiceSerial({screenSettingId}) async {
    emit(GetInvoiceSerialLoadingState());

    try {
      final responce =
      await repository.getInvoiceSerial(screenSettingId: screenSettingId);

      invoiceSerialResponce = responce;

      emit(GetInvoiceSerialSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetInvoiceSerialErrorState('Error: $e'));
    }
  }

  Future<void> getInvoiceInit(context) async {
    emit(GetInvoiceInitLoadingState());

    try {
      final responce = await repository.getInvoiceInit();
      print('responce empStore ${responce.obj?.empStore}');
      print('responce empTreasury ${responce.obj?.empTreasury}');
      print(
          'responce allowToGiveDiscount ${responce.obj?.allowToGiveDiscount}');
      print('responce isSalesPerson ${responce.obj?.isSalesPerson}');
      print('responce canChangePrice ${responce.obj?.canChangePrice}');
      print('responce saleByMinus ${responce.obj?.saleByMinus}');
      invoiceInit = responce;
      if (invoiceInit!.obj!.defaultClient != null && selectedClient == null) {
        selectedClient = clientName_Obj.fromDefaultClientInvoiceInitModel(
            invoiceInit!.obj!.defaultClient!);
        await AuthLocalDataSource.cacheData(data: selectedClient?.toJson(), key: keyString.defClientCashed);
        selectedClientLocal = selectedClient;
      }
      if (selectedClient?.paymentType != null) {
        print(
            '---------------------------------------===================================================================---------------------------------------------------');
        print('selectedClient.paymentType ${selectedClient?.paymentType}');
        print(
            '---------------------------------------===================================================================---------------------------------------------------');
        paymentType = selectedClient?.paymentType;
      }
      allDiscountPersentageController.text =
          selectedClient?.defaultDiscPer.toString() ?? '0';

      if (selectedClient?.paymentType == null) {
        if (invoiceInit?.obj?.paymentType != null) {
          print(
              '---------------------------------------===================================================================---------------------------------------------------');
          print('invoiceInit.paymentType ${invoiceInit?.obj?.paymentType}');
          print(
              '---------------------------------------===================================================================---------------------------------------------------');

          paymentType = invoiceInit?.obj?.paymentType?.toInt() ?? 1;
        }
        if (invoiceInit?.obj?.isSalesPerson == true &&
            invoiceInit?.obj?.paymentType == null) {
          print(
              '---------------------------------------===================================================================---------------------------------------------------');
          print('null.paymentType 2');
          print(
              '---------------------------------------===================================================================---------------------------------------------------');

          paymentType = 2;
          await AuthLocalDataSource.cacheData(data: invoiceInit?.toJson(), key: keyString.invoiceInit);
          invoiceInitLocal = invoiceInit;
        }
      }
      emit(GetInvoiceInitSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetInvoiceInitErrorState('Error: $e'));
    }
  }

  ItemOfferModel? itemOffer;
  List<ItemOfferModel>? itemOfferList = [];
  GetItemPriceModel? priceModel;

  Future<void> getItemOffer(barcode, id) async {
    id = id == null ? selectedItemUnit?.id : id;
    emit(GetItemOfferLoadingState());
    print('getItemOffer barcode ${barcode}');

    itemOffer = null;

    try {
      final responce = await repository.getItemOffer(barcode);
      itemOffer = responce;
      print('item barcode ${barcode}');
      await getItemPrice(id);
      await getProductQuntity();

      emit(GetItemOfferSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetItemOfferErrorState('Error: $e'));
    }
  }

  Future<void> getItemPrice(itemId) async {
    emit(GetItemOfferLoadingState());
    print('getItemPrice ${itemId}');
    priceModel = null;
    GetItemPriceBody body =
    GetItemPriceBody(id: itemId, clientId: selectedClient?.id);
    try {
      final responce = await repository.getItemPrice(body);
      priceModel = responce;

      selectedItemUnit?.price =
          priceModel?.obj?.price ?? selectedItemUnit?.price;
      D_AddItemToList();

      emit(GetItemOfferSuccessState());
    } catch (e) {
      print('Error: $e');
      emit(GetItemOfferErrorState('Error: $e'));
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
      final products = await repository.searchProduct(query);
      products.obj?.pagedResult?.forEach((element) {
        element.itemUnits?.forEach((e) {
          allProducts!.add(e);
        });
      });
      emit(SearchProductSuccessState());
    } catch (e) {
      emit(SearchProductErrorState('Error: $e'));
    }
  }

  Future<void> searchProductLocal(String query) async {
    allItems = [];
    quantityController.text = '1';
    allItemsByGroupsList?.forEach((e) {
      e.item?.forEach((event) {
        event.itemUnits?.forEach((item) {
          allItems.add(item);
        });
      });
    });
    print('allItems ${allItems}');
    if (query.isEmpty) {
      // Reset to show all products
      productSearchResultsLocal = [];
      print('allItems ${allItems}');
      emit(GetAllItemsByGroupSuccessState());
      return;
    }

    emit(SearchProductLoadingState());
    List<ItemsUnits> filteredItems = [];

    try {
      final normalizedQuery = query.trim().toLowerCase();
      allItemsByGroupsList?.forEach((e) {
        e.item?.forEach((event) {
          event.itemUnits?.forEach((item) {
            allItems.add(item);
          });
        });
      });
      // Perform local search on allItemsByGroupsList
      allItemsByGroupsList?.forEach((e) {
        e.item?.forEach((value) {
          final results = value.itemUnits?.where((item) {
            final itemBarcode = item.barcode?.trim().toLowerCase();
            final itemNameAr = item.nameAr?.trim().toLowerCase();
            final itemNameEn = item.nameEn?.trim().toLowerCase();
            final itemCode = item.code?.trim().toLowerCase();

            // Debug prints
            print('item barcode: $itemBarcode');
            print('item ar: $itemNameAr');
            print('item en: $itemNameEn');

            return (itemNameAr?.contains(normalizedQuery) ?? false) ||
                (itemBarcode?.contains(normalizedQuery) ?? false) ||
                (itemNameEn?.contains(normalizedQuery) ?? false) ||
                (itemCode?.contains(normalizedQuery) ?? false);
          }).toList();

          if (results != null) {
            print('results ${results}');
            filteredItems.addAll(results);
          }
        });
      });

      // Update the UI with the filtered list
      if (filteredItems.isNotEmpty) {
        productSearchResultsLocal = filteredItems;
        allItems = filteredItems;
        emit(SearchProductSuccessState());
      } else {
        productSearchResultsLocal = [];
        emit(SearchProductErrorState('No items found for "$query"'));
      }
    } catch (e) {
      print('Error: $e');
      emit(SearchProductErrorState('Error: $e'));
    }
  }

  Future<String> printInvoice({required num id,
    num printType = 1,
    bool fromMobile = true,
    required BuildContext context}) async {
    try {
      emit(PrintLoadingState());
      final invoice = await repository.printInvoice(id, printType, fromMobile);
      print('invoice ${invoice}');
      emit(PrintSuccessState());
      return invoice;
    } catch (error) {
      print('Error: $error');
      emit(PrintErrorState(error.toString()));
      Utils.snackBarFailed(context, message: error.toString());
      return ''; // Return empty string if fetching failed
    }
  }

  Future<void> getInvoices({
    required int branchID,
    num? screenSetingId,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
    bool isLoadingMore = false,
  }) async {
    toDate = toDate == ''
        ? DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 4)))
        : toDate;

    if (!isLoadingMore) {
      trxList = [];
      emit(InvoiceLoadingState(isLoadingMore: false));
    } else {
      emit(InvoiceLoadingState(isLoadingMore: true));
    }

    try {
      final invoices = await repository.getInvoices(
        branchID: branchID,
        fromDate: fromDate,
        toDate: toDate,
        pageNumber: pageNumber,
        screenSetingId: screenSetingId,
        pageSize: pageSize,
      );
      print(invoices);

      if (invoices.obj!.trx!.isNotEmpty) {
        trxList?.addAll(
            invoices.obj!.trx!.where((elem) => elem.branchId == branchID));
        emit(InvoiceSuccessState());
      } else {
        emit(InvoiceErrorState('لايوجد المزيد من الفواتير'));
      }
    } catch (e) {
      print(e);
      emit(InvoiceErrorState('Error: $e'));
    }
  }

  Future<void> getInvoicesUnderReview({
    required int branchID,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
    bool isLoadingMore = false,
  }) async {
    toDate = toDate == ''
        ? DateFormat('yyyy-MM-dd').format(DateTime.now().add(Duration(days: 4)))
        : toDate;

    if (!isLoadingMore) {
      invoicesUnderReview = [];
      emit(InvoiceLoadingState(isLoadingMore: false));
    } else {
      emit(InvoiceLoadingState(isLoadingMore: true));
    }

    try {
      final invoices = await repository.getInvoicesUnderReview(
        branchID: branchID,
        fromDate: fromDate,
        toDate: toDate,
        pageNumber: pageNumber,
        pageSize: pageSize,
      );
      print(invoices);

      if (invoices.obj!.trx!.isNotEmpty) {
        invoicesUnderReview?.addAll(
            invoices.obj!.trx!.where((elem) => elem.branchId == branchID));
        emit(InvoiceSuccessState());
      } else {
        emit(InvoiceErrorState('لايوجد المزيد من الفواتير'));
      }
    } catch (e) {
      print(e);
      emit(InvoiceErrorState('Error: $e'));
    }
  }

  void clearSelectedItems() {
    quantityController.clear();
    searchCustomersController.clear();
    cashController.clear();
    visaController.clear();
    debtController.clear();
    discountController.clear();
    selectedSaleOffer = null;
    saleOfferSearchResults?.clear();
    searchSaleOfferController.clear();
    productSearchResults.clear();
    selectedProduct = null;
    searchProductController.text = '';
    searchCustomersController.text = '';
    // selectedProductType = null;
    price = 0.0;
    totalPrice = 0.0;
    searchResults.clear();

    selectedClient = null;
    emit(ClearSelectedItemsState());
  }

  void onDiscountChanged(String value) {
    int discountValue = int.tryParse(value) ?? 0;
    if (discountValue < 0) discountValue = 0;
    discountController.text = discountValue.toString();
  }

  void m_clearDiscountsFromItemsWithPresentage() {
    for (var i = 0; i < dSelectedItems.length; i++) {
      final item = dSelectedItems[i];

      // Reset discount
      item.discount = 0;
      item.discountPersentage = 0;

      // Recalculate using the centralized model
      item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
          roundedToTwoNo: item.roundedToTwoNo
      );
    }

    // Recalculate invoice total
    totalPrice = roundToTwoOnce(
      dSelectedItems.fold(0.0, (p, e) => p + e.totalAfterVat),
    );

    cash_debet_fill();
    m_applyPercentageDiscountToAllItems();

    emit(ClearDiscountState());
  }

  void m_clearDiscountsFromItems() {
    for (var item in dSelectedItems) {
      item.discount = 0;
      item.discountPersentage = 0;

      item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
          roundedToTwoNo: item.roundedToTwoNo
      );
    }
    double totalDiscountSum = 0.0;
    double totalPriceSum = 0.0;

    for (var e in dSelectedItems) {
      totalDiscountSum = round2(totalDiscountSum + (e.discount * e.quantity));
      totalPriceSum = round2(totalPriceSum + e.totalAfterVat);
    }

    allDiscountController.text = displayNum(totalDiscountSum);
    allDiscountPersentageController.text = displayNum(
        dSelectedItems.fold(0.0, (sum, e) => sum + e.discountPersentage));
    totalPrice = totalPriceSum;

    cash_debet_fill();
    m_distributeDiscountsToItems();

    emit(ClearDiscountState());
  }

  void m_distributeDiscountsToItems() {
    final totalDiscount = double.tryParse(allDiscountController.text) ?? 0;

    double totalItemsPrice = dSelectedItems.fold(
      0.0,
          (sum, item) => sum + (item.pricePerPiece * item.quantity),
    );

    if (totalItemsPrice == 0) return;

    double distributed = 0.0;
    for (var i = 0; i < dSelectedItems.length; i++) {
      final item = dSelectedItems[i];
      double itemTotal = item.pricePerPiece.toDouble() * item.quantity;

      double itemDiscount = round2(
          (itemTotal / totalItemsPrice) * totalDiscount);

      // Handle remainder on the last item to ensure sum(discounts) == totalDiscount
      if (i == dSelectedItems.length - 1) {
        itemDiscount = round2(totalDiscount - distributed);
      }

      distributed = round2(distributed + itemDiscount);

      item.discountPersentage =
      (itemTotal > 0) ? (itemDiscount / itemTotal) * 100 : 0;
      item.discount = itemDiscount / item.quantity;

      item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
          roundedToTwoNo: item.roundedToTwoNo
      );
    }

    double totalPriceSum = 0.0;

    for (var e in dSelectedItems) {
      totalPriceSum = round2(totalPriceSum + e.totalAfterVat);
    }

    totalPrice = totalPriceSum;

    allDiscountPersentageController.text =
        displayNum((totalDiscount / totalItemsPrice) * 100);

    cash_debet_fill();
    emit(DistributeDiscountState());
  }

  void m_applyPercentageDiscountToAllItems() {
    final percentage =
        double.tryParse(allDiscountPersentageController.text) ?? 0;
    if (percentage <= 0) {
      allDiscountController.text = roundTwiceToTwoDigit(percentage).toString();
      return;
    }

    double totalBefore = dSelectedItems.fold(
      0.0,
          (sum, item) => sum + (item.pricePerPiece * item.quantity),
    );

    double totalDiscount =
    roundTwiceToTwoDigits(totalBefore * (percentage / 100));

    double distributed = 0;

    for (var i = 0; i < dSelectedItems.length; i++) {
      final item = dSelectedItems[i];

      double itemTotal = item.pricePerPiece.toDouble() * item.quantity;
      double ratio = itemTotal / totalBefore;

      double discountForItem = roundTwiceToTwoDigits(totalDiscount * ratio);

      if (i == dSelectedItems.length - 1) {
        discountForItem = roundTwiceToTwoDigits(totalDiscount - distributed);
      }

      distributed += discountForItem;

      item.discountPersentage = (discountForItem / itemTotal) * 100;
      item.discount = discountForItem / item.quantity;

      item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
          roundedToTwoNo: item.roundedToTwoNo
      );
    }

    allDiscountController.text = displayNum(totalDiscount);

    m_recalculateTotalPrice();
  }

  double roundTwiceToTwoDigit(num value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 100).roundToDouble() / 100.0;
    } else {
      return (value * 10000).truncateToDouble() / 10000.0;
    }
  }

  Future<void> createReturnInvoice(GetReturnedQuntityInvoice invoiceData,
      List<ReturnInvoiceDetail> returnInvoiceDetails,) async {
    if (returnInvoiceDetails.isEmpty) {
      emit(CreateReturnInvoiceErrorState('لا توجد عناصر لإرجاعها'));
      return;
    }

    emit(CreateReturnInvoiceLoadingState());

    try {
      // ✅ Step 1: Recalculate totals based on correctQty
      for (var item in returnInvoiceDetails) {
        final qty = item.quantity ?? 0;
        final price = item.price ?? 0;
        final discountPercent = item.discountPercent ?? 0;
        final vatPercent = item.vat ?? 0;

        final baseTotal = normalize(qty.toDouble() * price);
        debugPrint('baseTotal = $baseTotal , qty : $qty x price : $price');
        final discountAmount = normalize(baseTotal * discountPercent / 100);
        debugPrint('discountAmount = $discountAmount , baseTotal : $baseTotal x discountPercent : $discountPercent / 100');
        final discountedTotal = normalize(baseTotal - discountAmount);
        debugPrint('discountedTotal = $discountedTotal , baseTotal : $discountAmount - discountAmount : $discountAmount');
        final vatAmount =normalize (discountedTotal * vatPercent / 100);
        debugPrint('vatAmount = $vatAmount , (discountedTotal : $discountedTotal x vatPercent : $vatPercent) / 100');
        final totalAfterVat = roundToTwoOnce(discountedTotal + vatAmount);

        // ✅ Update the item values
        item
          ..discount = discountAmount
          ..vatAmount = vatAmount
          ..totalPriceAfterVat = totalAfterVat;
      }

      // ✅ Step 2: Build the final payload
      final totalCash = returnInvoiceDetails.fold<double>(
        0,
            (sum, item) => sum + (item.totalPriceAfterVat ?? 0),
      );

      final totalDiscount = returnInvoiceDetails.fold<double>(
        0,
            (sum, item) => sum + (item.discount ?? 0),
      );

      final totalVat = returnInvoiceDetails.fold<double>(
        0,
            (sum, item) => sum + (item.vatAmount ?? 0),
      );

      final returnInvoice = ReturnDataInvoice(
        cash: invoiceData.paymentType == 1 ? normalize(totalCash) : 0,
        visa: 0,
        debt: invoiceData.paymentType == 2 ? normalize(totalCash) : 0,
        clientId: invoiceData.clientId ?? 0,
        notes: "مرتجع عبر التطبيق",
        saleInvoiceId: invoiceData.id ?? 0,
        docDate: DateTime.now().toIso8601String(),
        isPendingPayment: invoiceData.isPendingPayment ?? true,
        saleInvoiceNo: invoiceData.id ?? 0,
        treasuryId: invoiceData.treasuryId ?? 0,
        exchangePrice: invoiceData.exchangePrice ?? 0,
        saleInvoiceReturnDetails:
        returnInvoiceDetails.map((e) => e.toJson()).toList(),
        clientType: invoiceData.clientType ?? 0,
        docType: invoiceData.docType ?? 0,
        bankId: invoiceData.bankId ?? 0,
        visaTrxNo: invoiceData.visaTrxNo ?? '',
        visaTrxType: invoiceData.visaTrxType ?? 0,
        paymentType: invoiceData.paymentType ?? 0,
        storeId: invoiceData.storeId ?? 0,
        totalDisc: totalDiscount,
        salesManId: invoiceData.salesManId ?? 0,
        salesManName: invoiceData.salesManName ?? '',
      );

      print('📦 Final Return Invoice Payload:');
      print(returnInvoice.toJson());

      // ✅ Step 3: Send to API
      final response =
      await repository.createReturnInvoice(returnInvoice.toJson());

      if (response.isSuccess == true) {
        emit(CreateReturnInvoiceSuccessState());
        clearReturnInvoiceData();
      } else {
        print('❌ Failed to create return invoice: $response');
        emit(CreateReturnInvoiceErrorState(
            'فشل في إنشاء الفاتورة: ${response}'));
      }
    } catch (e) {
      print('⚠️ Error creating return invoice: $e');
      emit(CreateReturnInvoiceErrorState('حدث خطأ أثناء إنشاء المرتجع: $e'));
    }
  }

  void clearReturnInvoiceData() {
    returnInvoiceDetails.clear();
    emit(ClearReturnInvoiceDataState());
  }

  void searchInvoice(String value) {
    emit(SearchInvoiceLoadingState());
    searchedInvoiceList = trxList
        ?.where((element) => element.docNo.toString().contains(value))
        .toList();
    emit(SearchInvoiceSuccessState());
  }

  void searchInvoiceUnderReview(String value) {
    emit(SearchInvoiceLoadingState());
    searchedInvoiceUnderReviewList = invoicesUnderReview
        ?.where((element) => element.docNo.toString().contains(value))
        .toList();
    emit(SearchInvoiceSuccessState());
  }

  void changePaymentType(int? value) {
    paymentType = value ?? 1;
    cash_debet_fill();
    emit(ChangePaymentTypeState());
  }

  Future<void> getClientInit() async {
    emit(GetClientInitLoadingState());

    try {
      final clientInit = await repository.getClientInit();

      if (clientInit.isSuccess == true) {
        clientInitObj = clientInit.obj;
        clientInit_pricePolicyList = clientInitObj?.pricePolicy;
        clientInit_salesList = clientInitObj?.sales;
        clientInit_clientGroupManagmentList =
            clientInitObj?.clientGroupManagment;
        clientInit_supplierGroupManagmentList =
            clientInitObj?.supplierGroupManagment;
        print(
            'clientInitObj ${clientInitObj?.clientGroupManagment?[0].nameAr}');
        print('clientInitObj ${clientInit_clientGroupManagmentList?.length}');
        emit(GetClientInitSuccessState());
      } else {
        emit(GetClientInitErrorState(
            'Failed to load client initialization data'));
      }
    } catch (e) {
      emit(GetClientInitErrorState('Error: $e'));
    }
  }

  void addClient({required String nameAR,
    required String nameEN,
    required String phoneN,
    required String address,
    required String taxN,
    String descountN = '0.0',
    required double latitude,
    required double longitude}) async {
    emit(AddClientLoadingState());
    try {
      final clientID = Uuid().v4();
      Map<String, dynamic> requstBody = {
        "nameAr": nameAR,
        "nameEn": nameEN,
        "branchId": BrId,
        //"clientCode": "$clientID",  /// doc number from client init
        "taxNo": taxN,
        "vatClient": true,
        "isDefault": false,
        "phoneNo": phoneN,
        "address": address,
        "defaultDiscPer": double.parse(descountN),
        "clientCode": "${clientInitObj?.docNo}",
        "customerGroups": selectedClientGroupManagment?.id,
        "customerGroupName": selectedClientGroupManagment?.nameAr,
        "firstDate": DateTime.now().toIso8601String(),
        "excelflag": true,
        "handlingCondition": 1,
        "isCollectTypeByInvoice": false,
        "clientAsSupplier": false,
        "supplierGroups": 0,
        "latitude": latitude.toString(),
        "longitude": longitude.toString(),
        "isMobile": true,
        "isClient": true
      };
      print('requstBody $requstBody');
      final responce = await repository.createClient(requstBody);
      print('responce ${responce['Message']}');
      if (responce['IsSuccess']) {
        print(responce);

        emit(AddClientSuccessState());
        clearClientDetails();
      } else {
        print('Failed to create client');
        emit(AddClientErrorState('${responce['Message']}'));
      }
    } catch (e) {
      print('Error: $e');
      emit(AddClientErrorState('Error: $e'));
    }
  }

  Future<void> getLocationData() async {
    emit(LocationLoading());
    try {
      LocationData? locationData = await _locationService.getLocationOnce();
      if (locationData != null) {
        longitude = locationData.longitude;
        latitude = locationData.latitude;
        emit(LocationLoaded(
            latitude: locationData.latitude!,
            longitude: locationData.longitude!));
      } else {
        emit(LocationError("Failed to fetch location"));
      }
    } catch (e) {
      emit(LocationError("Error occurred while fetching location: $e"));
    }
  }

  void clearClientDetails() {
    nameAR.clear();
    nameEN.clear();
    phoneN.clear();
    address.clear();
    taxN.clear();
    descountN.clear();
    selectedClientGroupManagment = null;
    emit(ClearClientDetailsState());
  }

  Future<void> getAllProduct() async {
    emit(GetAllProductLoadingState());
    try {
      final allProductResponce = await repository.getAllProduct();
      if (allProductResponce['IsSuccess']) {
        allProductmodel = AllProductModel.fromJson(allProductResponce);
        allProductmodel!.obj!.pagedResult!.forEach((element) {
          element.itemUnits!.forEach((element) {
            allProducts?.add(element);
          });
        });
        //  allProducts = allProductmodel!.obj!.pagedResult;
        print('allProductResponce ${allProducts}');
        emit(GetAllProductSuccessState());
      } else {
        print('Failed to fetch all products ${allProductResponce['Message']}');
        emit(GetAllProductErrorState(
            "Failed to fetch all products ${allProductResponce['Message']}"));
      }
    } catch (e) {
      print('Error occurred while fetching products: $e');
      emit(GetAllProductErrorState(
          "Error occurred while fetching products: $e"));
    }
  }

/////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////////
  ///desktop
  Future<void> getAllItemsByGroup() async {
    emit(GetAllItemsByGroupLoadingState());
    try {
      final allItemsByGroupResponce = await repository.getAllItemsByGroup();

      if (allItemsByGroupResponce['IsSuccess']) {
        // print('//////////////////////////////1');
        // print('allItemsByGroupResponce ${allItemsByGroupResponce}');
        // print(allItemsByGroupResponce);
        // print('//////////////////////////////2');
        allItemsByGroupmodel = ItemsModel.fromJson(allItemsByGroupResponce);
        print("all items ${allItemsByGroupmodel?.toJson()}");

        allItemsByGroupsList = allItemsByGroupmodel!.obj!.itemGroups ?? [];
        isAllSelected = true;
        selectedGroup = null;
        AuthLocalDataSource.saveUser(
            boxName: keyString.kCachedItemsByGroup,
            data: allItemsByGroupmodel!.toJson());

        emit(GetAllItemsByGroupSuccessState());
      } else {
        print(
            'Failed to fetch all products ${allItemsByGroupResponce['Message']}');
        emit(GetAllItemsByGroupErrorState(
            "Failed to fetch all products ${allItemsByGroupResponce['Message']}"));
      }
    } catch (e) {
      print('Error occurred while fetching products: $e');
      emit(GetAllItemsByGroupErrorState(
          "Error occurred while fetching products: $e"));
    }
  }

  Future<void> loadItemsFromCache() async {
    emit(GetAllItemsByGroupLoadingState());

    final cache = await AuthLocalDataSource.getUser(
      boxName: keyString.kCachedItemsByGroup,
    );
    invoiceInitLocal = await AuthLocalDataSource.getCachedData(
    key:    keyString.invoiceInit,
    ).then((data) => data != null ? InvoiceInit.fromJson(data) : null);
    print('=============================');
    print('invoiceInitLocal ${invoiceInitLocal?.toJson()}');
    print('=============================');
    if (cache != null && cache is Map<String, dynamic>) {
      allItemsByGroupmodel = ItemsModel.fromJson(cache);
      allItemsByGroupsList = allItemsByGroupmodel!.obj!.itemGroups ?? [];

      isAllSelected = true;
      selectedGroup = null;

      print('=============================');
      print('allItemsByGroupsList ${allItemsByGroupsList?.length}');
      print('=============================');

      emit(GetAllItemsByGroupSuccessState());
    } else {
      print('=============================');
      print('No cached items found');
      print('=============================');

      emit(GetAllItemsByGroupErrorState('No cached data'));
    }
  }

  void selectItemByGroup(ItemGroups? item) {
    if (item != null) {
      selectedGroup = item; // Set the selected group
      isAllSelected = false; // "All" should not be selected anymore
      isSelected = true; // Mark that an item is selected
      emit(SelectItemByGroupState());
    }
  }

  void selectAllItems() {
    isAllSelected = true;
    selectedGroup = null;
    isSelected = false;
    selectedAllGroup = allItemsByGroupsList;
    emit(
        InvoiceItemsSelected()); // Emit the updated state with all items selected
  }

  void D_removeItemFromList(int index) {
    // Step 1: Check if the index is valid
    if (index < 0 || index >= dSelectedItems.length) {
      print("Invalid index. Cannot remove item.");
      return; // Exit if the index is invalid
    }

    // Step 2: Remove the item at the given index

    final removedItem = dSelectedItems.removeAt(index);
    // Step 3: Recalculate the total price after removal
    m_recalculateTotalPrice();

    // Step 4: Update payment-specific controllers

    updatePaymentControllers();
    if (allDiscountController.text.isNotEmpty) {
      allDiscountController.clear();
      m_clearDiscountsFromItems();
    }
    // Step 5: Debug information and emit state
    print("Removed Item: ${removedItem.product.nameAr}");
    print("Total Price after removal: $totalPrice");
    printDebugInfo();
    _recalcInvoiceDiscount();
    emit(RemoveItemState()); // Emit state after item removal
  }

  /// تقريب/قص بناءً على roundedToTwoNo للقيم المرسلة للباك إند
  double normalize(double value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return double.parse(value.toStringAsFixed(2));
    } else {
      // قص لـ 4 خانات
      return (value * 10000).truncate() / 10000.0;
    }
  }

  Future<void> D_createInvoice() async {
    double cashAmount = double.tryParse(cashController.text) ?? 0;
    double visaAmount = double.tryParse(visaController.text) ?? 0;
    double debtAmount = double.tryParse(debtController.text) ?? 0;
    var totalDiscount = 0.0;
    print('.................................');
    print('cash ${normalize(cashAmount)}');
    print('token ${userData?.accessToken}');
    print('.................................');
    double enteredTotal = normalize(cashAmount + visaAmount + debtAmount);
    double normalizedTotalPrice = normalize(totalPrice);

    if (enteredTotal.round() != normalizedTotalPrice.round()) {
      print(
          '//////// ${enteredTotal.round()} //// ${normalizedTotalPrice
              .round()}');
      emit(CreateInvoiceErrorState('تأكد من الاجمالي للفاتورة'));
      return;
    }

    bool isInvalidSale = dSelectedItems.any((item) {
      final productQuantity =
      (item.availableQuantity).clamp(0, double.infinity);

      print(
          'Checking item: ${item.product.id} - Quantity: ${item
              .quantity} vs Available: $productQuantity');

      return invoiceInit?.obj?.saleByMinus == false &&
          item.quantity > productQuantity;
    });

    if (isInvalidSale) {
      emit(CreateInvoiceErrorState('تأكد من الكمية للفاتورة'));
      print("Invalid sale: Some items exceed available quantity!");
      return;
    }
    if (selectedClient?.id == null) {
      emit(CreateInvoiceErrorState('يرجى اختيار عميل'));
      return;
    }

    // print('BrID ${BrId}');
    // print('BrID ${userData?.accessToken}');
    emit(CreateInvoiceLoadingState());

    List<SaleInvoiceDetail> saleInvoiceDetails = dSelectedItems.map((item) {
      // print('///////');
      print('//// ${item.vatAmount} ///');
      print('//// ${item.product.vat} ///');
      print('//// ${selectedClient?.vatClient} ///');
      // print('///////');
      // print('///////');
      // print('product barcode ${item.product.barcode}');
      // print('product code ${item.product.code}');
      // print('///////');
      final currentItemDiscount =
      normalize(item.discount.toDouble() * item.quantity);
      totalDiscount += currentItemDiscount;
      return SaleInvoiceDetail(
          price: item.priceWithoutVat.toDouble(),
          discount: currentItemDiscount,
          totalDisc: currentItemDiscount,
          discountPercent: item.discountPersentage.toDouble(),
          vat: double.parse((item.product.vat ?? 0.0).toStringAsFixed(2)),
          itemID: item.product.id?.toInt(),
          quantity: item.quantity,
          uniteId: item.product.unitId?.toInt(),
          productId: item.product.id?.toInt(),
          vatAmount: invoiceInit?.obj?.roundedToTwoNo == false
              ? item.vatAmount
              : normalize(item.vatAmount),
          productBarcode: item.product.barcode?.isNotEmpty == true
              ? item.product.barcode
              : null,
          totalPriceAfterVat: normalize(item.totalAfterVat),
          totalPriceAfterDiscount: normalize(item.priceAfterDiscount),
          isProductFree: item.isGift);
    }).toList();
    saleInvoiceDetails.forEach((e) {
      print(e.toJson());
    });
    double totalAfterDiscoun = 0.0;
    double totalVat = 0.0;
    double totalPriceSum = 0.0;

    for (var element in dSelectedItems) {
      // Sum the already-rounded values from each line item
      totalAfterDiscoun =
          round2(totalAfterDiscoun + element.priceAfterDiscount);
      totalVat = round2(totalVat + element.vatAmount);
      totalPriceSum = round2(totalPriceSum + element.totalAfterVat);
    }

    normalizedTotalPrice = normalize(totalPriceSum);
     Currencies? currency ;
    CurrancyExchange? exchange ;
 invoiceInit?.obj?.currencies?.forEach((e){
   if(e.isDefault == true){
     currency = e;
   }
 });
 invoiceInit?.obj?.currancyExchange?.forEach((e){
  if(e.currencyId == currency?.id){
    exchange = e;
  }
 });
    InvoiceRequest invoiceRequest = InvoiceRequest(
      cash: normalize(cashAmount),
      visa: normalize(visaAmount),
      currencyId:currency?.id?.toInt()??1,
       currencyName: currency?.nameAr,
       equivalent:exchange==null? normalizedTotalPrice: normalize(normalizedTotalPrice /(exchange?.exchangeRate??1)),
       exchangePrice: exchange?.exchangeRate?.toDouble()??1,
      exchangePriceId:exchange==null?null: exchange?.id?.toInt()??0,
      debt: normalize(debtAmount),
      storeId: invoiceInit?.obj?.empStore?.toInt() ?? 0,
      isPendingPayment: false,
      treasuryId: invoiceInit?.obj?.empTreasury?.toInt() ?? 0,
      clientId: selectedClient?.id?.toInt() ?? 0,
      salesManId: invoiceInit?.obj?.showEmpAsSalesMan == true
          ? userData?.employeeId?.toInt()
          : null,
      salesManName: invoiceInit?.obj?.showEmpAsSalesMan == true
          ? userData?.userName
          : null,
//id: 0,
      serial: invoiceSerialResponce?.obj?.serial,
      no: invoiceSerialResponce?.obj?.no,
      screenSetingId: selectedScreenSetting?.id,
      //  saleNotAffectStorage: false,
      //  no: 1200,
      saveAndPost: false,
      totalDisc: totalDiscount,
      notes: "Invoice created via mobile app ${Utils.versionApp}",
      isMobile: true,
      saleInvoiceDetails: saleInvoiceDetails,
      saleInvNotesDto: [],
      // Empty notes
      docDate: DateTime.now().toIso8601String(),
      //totalDiscRate: 5,

      totalInvoiceAfterVat: normalizedTotalPrice,
      totalInvoiceAfterVatIncluded: normalizedTotalPrice,
      totalInvoiceVatAmount: round2(totalVat),
      totalInvoiceAfterDisc: round2(totalAfterDiscoun),

      paymentType: paymentType,
    );
    print('.................................');
    print(
        'total price ${dSelectedItems.fold(
            0.0, (p, e) => p + e.totalAfterVat)}');
    print('.................................');
    var requestBody = invoiceRequest.toJson();
    print(requestBody);
    String jsonString = jsonEncode(invoiceRequest.toJson());
    log(jsonString,
        name:
        'InvoiceRequest'); // This will show in the "Run" or "Debug Console" tab
    //
    try {
      final response = await repository.createInvoice(requestBody);
      print('response ${response}');
      print('status code ${response.statusCode} ');

      if (response.statusCode == 200) {
        final responseData = response.data;

        if (responseData['IsSuccess'] == true && responseData['Obj'] != null) {
          print('Invoice created successfully: ${responseData['Obj']}');

          // Safely access SaleInvoiceDetails if it exists
          final saleInvoiceDetails = responseData['Obj']['SaleInvoiceDetails'];
          if (saleInvoiceDetails != null && saleInvoiceDetails.isNotEmpty) {
            emit(CreateInvoiceSuccessState(
              responseData['Message'] == 'تم حفظ الفاتوره تحت الاعتماد'
                  ? 'تحت الاعتماد'
                  : '${saleInvoiceDetails[0]['SaleInvoiceId']}',
            ));
          } else {
            emit(CreateInvoiceSuccessState(
                'Invoice created, but no details found.'));
          }
        } else {
          final message =
              responseData['Message'] ?? 'Failed to create invoice.';
          emit(CreateInvoiceErrorState(message));
        }
      } else {
        final message = response.data['Message'] ?? 'Unknown error occurred.';
        log('Failed to create invoice: $message');
        emit(CreateInvoiceErrorState(message));
      }
    } catch (e) {
      log('Error: $e');
      emit(CreateInvoiceErrorState('Unexpected error: $e'));
    }
  }

  void D_clearSelectedItems() {
    quantityController.clear();
    searchCustomersController.clear();
    cashController.clear();
    visaController.clear();
    debtController.clear();
    discountController.clear();
    productSearchResults.clear();
    selectedProduct = null;
    searchProductController.text = '';
    searchCustomersController.text = '';
    // selectedProductType = null;
    price = 0.0;
    totalPrice = 0.0;
    searchResults.clear();
    allDiscountController.clear();
    selectedClient = null;
    dSelectedItems.clear();
    emit(ClearSelectedItemsState());
  }

  void updateFieldValues(double totalAmount, String changedField) {
    if (paymentType == 1) {
      double visaValue = double.tryParse(visaController.text) ?? 0;
      double debtValue = double.tryParse(debtController.text) ?? 0;

      double remainingTotal = totalAmount - (visaValue + debtValue);

      //if (remainingTotal >= 0) {
      cashController.text = displayNum(remainingTotal);
      // cubit.cashController.text = remainingTotal.toStringAsFixed(3);
      // } else {
      //   cubit.cashController.text = '0.00';
      // }
    }
    if (paymentType == 2) {
      double cashValue = double.tryParse(cashController.text) ?? 0;
      double visaValue = double.tryParse(visaController.text) ?? 0;

      double remainingTotal = totalAmount - (cashValue + visaValue);

      //if (remainingTotal >= 0) {
      debtController.text = displayNum(remainingTotal);
      //cubit.debtController.text = remainingTotal.toStringAsFixed(3);
      // } else {
      //   cubit.debtController.text = '0.00';
      // }
    }
  }

  void afterScanBarcode(String barcode) async {
    print('afterScanBarcode $barcode');
    allItemsByGroupsList!.forEach((element) {
      element.item?.forEach((e) {
        print('element.id ${element.id}');

        e.itemUnits?.forEach((value) {
          if (value.barcode.toString() == barcode.toString()) {
            print('element.id ${element.id}');
            print('found barcode ${value.barcode}');
            selectedItemUnit = value;

            print('selectedItemUnit ${selectedItemUnit}');
          }
        });
      });
    });
    if (selectedItemUnit != null) {
      quantityController.text = '1';
      await getItemOffer(selectedItemUnit?.barcode!, selectedItemUnit?.id);
      print('selectedItemUnit ${selectedItemUnit}');
    } else {
      Utils.showOverlay(
          message: 'لا يوجد منتج بهذا الباركود', color: Colors.red);
    }
    selectedItemUnit = null;
  }

  void dispose() {
    trxList?.clear();
    searchedInvoiceList?.clear();
    searchResults.clear();
    allClients.clear();
    productSearchResults.clear();
    dProductSearchResults.clear();
    dSelectedItems.clear();
    allProducts?.clear();

    // Clear other relevant data
    selectedClient = null;
    clientInitObj = null;
    clientInit_pricePolicyList?.clear();
    clientInit_salesList?.clear();
    clientInit_clientGroupManagmentList?.clear();
    clientInit_supplierGroupManagmentList?.clear();
    allItemsByGroupsList?.clear();
    selectedAllGroup?.clear();
    // Clear TextEditingController fields
    invoiceNumberController.clear();
    discountController.clear();
    searchProductController.clear();
    quantityController.clear();
    cashController.clear();
    visaController.clear();
    debtController.clear();
    searchCustomersController.clear();
    returnInvoiceDetails.clear();
    nameAR.clear();
    nameEN.clear();
    phoneN.clear();
    address.clear();
    taxN.clear();
    descountN.clear();

    // Reset other fields
    paymentType = 1;
    totalPrice = 0.0;
    price = 0.0;
    priceAfterDiscount = 0.0;
    isTable = true;
    isGride = false;
    selectedGroup = null;
    selectedItemUnit = null;

    emit(
        InvoiceClearedState()); // Emit a custom state indicating data has been cleared
  }

  void cash_debet_fill() {
    if (paymentType == 1 && invoiceInit?.obj?.isSalesPerson == false) {
      debtController.clear();
      visaController.clear();
      cashController.text = displayTotalPrice;
    }
    if (paymentType == 2 && invoiceInit?.obj?.isSalesPerson == true) {
      cashController.clear();
      visaController.clear();
      debtController.text = displayTotalPrice;
    }
    if (paymentType == 2 && invoiceInit?.obj?.isSalesPerson == false) {
      cashController.clear();
      visaController.clear();
      debtController.text = displayTotalPrice;
    }
    if (paymentType == 1 && invoiceInit?.obj?.isSalesPerson == true) {
      cashController.text = displayTotalPrice;
      visaController.clear();
      debtController.clear();
    }
  }

  void fillFromSaleOffer(context) {
    if (selectedSaleOffer == null) return;
    if (selectedSaleOffer?.saleOfferPriceDetails == null &&
        selectedSaleOffer!.saleOfferPriceDetails!.isEmpty) {
      Utils.snackBarFailed(context, message: 'لا يوجد منتجات');
      return;
    }
    if (selectedSaleOffer != null) {
      selectedClient = clientName_Obj(
        nameAr: selectedSaleOffer!.clientName,
        nameEn: selectedSaleOffer!.clientName,
        id: int.tryParse(selectedSaleOffer!.clientId.toString()) ?? 0,
      );
      selectedSaleOffer?.saleOfferPriceDetails?.forEach((element) {
        print('nameAr ${element.nameAr}');
        print('barcode ${element.productBarcode}');
        print('price ${element.price}');
        print('unitId ${element.uniteId}');
        print('itemId ${element.itemID}');
        print('element ${element.productId}');
        print('id ${element.id}');
        print('start fillFromSaleOffer');
        selectedItemUnit = ItemsUnits(
          id: element.productId,
          nameAr: element.nameAr,
          nameEn: element.nameEn,
          barcode: element.productBarcode,
          price: element.price,
          unitId: element.uniteId,
          qty: element.quantity,
          itemId: element.itemID,
          vat: element.vat,
        );
        quantityController.text = '1';
        discountController.text = '0';
        print('selectedItemUnit ${selectedItemUnit}');
        D_AddItemToList();
      });
    }
  }

  Future<void> getProductQuntity() async {
    emit(GetProductQuntityLoadingState());
    try {
      print('dSelectedItems $dSelectedItems');
      print('start ///////${invoiceInit?.obj?.saleByMinus}');

      for (var e in dSelectedItems) {
        if (e.isGift) {
          e.availableQuantity = 0;
          continue;
        }

        final response = await repository.getProductQuntity(
          itemId: e.product.id ?? 0,
          storeId: invoiceInit?.obj?.empStore ?? 0,
        );

        if (response.isSuccess == true) {
          e.availableQuantity = response.obj ?? 0;
        } else {
          print('Failed to load product quantity data');
          emit(GetProductQuntityErrorState('${response.message}'));
          return;
        }
      }

      emit(GetProductQuntitySuccessState());
    } catch (e) {
      print('Error occurred while fetching product quantity: $e');
      emit(GetProductQuntityErrorState(e.toString()));
    }
  }

  void _removeGiftsForItem(D_SelectedItem mainItem) {
    print('================ _removeGiftsForItem =================');
    print('Main Item ID: ${mainItem.product.itemId}');
    print('Main Item Qty: ${mainItem.quantity}');
    print('Is Main Item Gift? ${mainItem.isGift}');

    final offer = mainItem.itemOffer?.offers;

    print('Offer exists? ${offer != null}');
    print('Offer type: ${offer?.typeofer}');
    print('Offer free items: ${offer?.freeitems?.length ?? 0}');

    // ❌ مفيش عرض أو مش هدايا
    if (offer == null) {
      print('❌ Exit: offer == null');
      return;
    }

    if (offer.typeofer != 3) {
      print('❌ Exit: offer type is NOT GIFT (type = ${offer.typeofer})');
      return;
    }

    if (offer.freeitems == null || offer.freeitems!.isEmpty) {
      print('❌ Exit: freeitems empty or null');
      return;
    }

    print('🟢 Start removing gifts...');

    final giftIds = offer.freeitems!.map((f) => f.itemId).toList();

    print('Gift IDs from offer: $giftIds');

    print('Items BEFORE remove:');
    for (final e in dSelectedItems) {
      print(' - ID:${e.product.itemId}, isGift:${e.isGift}, qty:${e.quantity}');
    }

    dSelectedItems.removeWhere((e) {
      final shouldRemove = e.isGift && giftIds.contains(e.product.itemId);

      if (shouldRemove) {
        print(
            '🗑 Removing Gift Item -> ID:${e.product.itemId}, qty:${e
                .quantity}');
      }
      return shouldRemove;
    });

    print('Items AFTER remove:');
    for (final e in dSelectedItems) {
      print(' - ID:${e.product.itemId}, isGift:${e.isGift}, qty:${e.quantity}');
    }

    print('=======================================================');

    emit(AddItemState());
  }

  // Add gifts according to the mainItem bonusMultiplier
  void _addGiftsForItem(D_SelectedItem mainItem) {
    final offers = mainItem.itemOffer?.offers;
    if (offers?.typeofer != 3) return;
    print('add offer : ${mainItem.itemOffer?.toJson()}');

    if (offers == null || offers.freeitems == null) return;
    if (mainItem.bonusMultiplier == 0) return;
    print('ainItem.bonusMultiplier : ${mainItem.bonusMultiplier}');

    for (var f in offers.freeitems!) {
      final qty = (f.freeItemQuantity ?? 1) * mainItem.bonusMultiplier;
      print('qty  : ${qty}');
      print('f.freeItemQuantity  : ${f.freeItemQuantity}');

      // Avoid duplicate identical gift entries: try to find an existing gift for same product & same offer
      final existIndex = dSelectedItems.indexWhere((e) =>
      e.isGift &&
          e.product.itemId == f.itemId &&
          e.itemOffer == mainItem.itemOffer);

      if (existIndex != -1) {
        // update quantity of existing gift
        final gift = dSelectedItems[existIndex];
        gift.quantity = qty;
        gift.recalcAll(
            useInvoiceIncludeVat: gift.useInvoiceIncludeVat,
            clientVatRegistered: gift.clientVatRegistered);
      } else {
        // create new gift item — note: price fields are zeroed for gifts
        final giftItem = D_SelectedItem(
          product: mainItem.product,
          quantity: qty,
          discountPersentage: 0,
          discount: 0,
          pricePerPiece: 0,
          priceAfterDiscount: 0,
          priceWithoutVat: 0,
          priceIncludeVat: 0,
          vatAmount: 0,
          totalAfterVat: 0,
          hasBonus: true,
          isGift: true,
          itemOffer: mainItem.itemOffer,
          clientVatRegistered: mainItem.clientVatRegistered,
          useInvoiceIncludeVat: mainItem.useInvoiceIncludeVat,
        );
        dSelectedItems.add(giftItem);
      }
    }
    emit(AddItemState());
  }

  void D_updateItemQuantity(int index, double newQuantity) {
    final item = dSelectedItems[index];
    final offer = item.itemOffer?.offers;

    // 1) Update quantity
    item.quantity = newQuantity;

    // 2) Recalculate main item
    item.recalcAll(
      useInvoiceIncludeVat: item.useInvoiceIncludeVat,
      clientVatRegistered: item.clientVatRegistered,
      roundedToTwoNo: item.roundedToTwoNo
    );
    // -------------------------------
    // ❌ OFFER NOT VALID ANYMORE
    // -------------------------------
    if (offer != null) {
      final minQty = offer.itemQty ?? 0;

      if (newQuantity < minQty) {
        // 🧹 remove gifts
        _removeGiftsForItem(item);
        item.discount = 0;
        item.discountPersentage = 0;
        // 🧹 remove discounts
        allDiscountController.text = '0';
        allDiscountPersentageController.text = '0';
        item.recalcAll(
          useInvoiceIncludeVat: item.useInvoiceIncludeVat,
          clientVatRegistered: item.clientVatRegistered,
            roundedToTwoNo: item.roundedToTwoNo
        );

        // 🧮 update total
        totalPrice = roundToTwoOnce(
          dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat),
        );

        updatePaymentControllers();
        emit(InvoiceUpdatedState());
        return; // ⛔ مهم جدًا
      }
    }
    // 3️⃣ Reset invoice discount fields (default)
    allDiscountController.text = '0';
    allDiscountPersentageController.text = '0';

    // 4️⃣ Handle offers
    if (offer != null) {
      /// ===============================
      /// 🟢 TYPE 3 → FREE ITEMS
      /// ===============================
      if (offer.typeofer == 3) {
        _removeGiftsForItem(item);

        if (item.bonusMultiplier > 0) {
          _addGiftsForItem(item);
        }
      }

      /// ===============================
      /// 🟡 TYPE 1 → DISCOUNT %
      /// ===============================
      else if (offer.typeofer == 1) {
        _removeGiftsForItem(item); // أمان

        final percentage = offer.itemDiscount ?? 0;
        item.discountPersentage = percentage;

        allDiscountController.text = displayNum(item.discount);
        allDiscountPersentageController.text =
            displayNum(item.discountPersentage);
      }

      /// ===============================
      /// 🔵 TYPE 2 → DISCOUNT VALUE
      /// ===============================
      else if (offer.typeofer == 2) {
        _removeGiftsForItem(item); // أمان
        final discountValue = offer.itemDiscountVal ?? 0;
        item.discount = discountValue;

        allDiscountController.text = item.discount.toString();
        allDiscountPersentageController.text =
            displayNum(item.discountPersentage);
      }
    }

    // 5️⃣ Update invoice total (excluding gifts)

    // Update invoice total
    totalPrice = roundToTwoOnce(
        dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat));
    _recalcInvoiceDiscount();
    print('Updated total price: $totalPrice');

    final currentItemDiscount =
    normalize(item.discount.toDouble() * item.quantity);
    var totalDis = dSelectedItems.fold(
        0.0, (sum, e) => sum + normalize(e.discount.toDouble() * e.quantity));

    print('Updated discount: ${ totalDis}');
    allDiscountController.text = totalDis.toString();
    allDiscountPersentageController.text = displayNum(item.discountPersentage);
    updatePaymentControllers();
    emit(InvoiceUpdatedState());
  }

  void D_updateItemPriceWithoutVat(int index, double newPrice) {
    final item = dSelectedItems[index];
    final vatRate = selectedClient?.vatClient == true ? item.product.vat : 0;
    print('vatRate $vatRate');
    print(
        'invoiceInit?.obj?.priceIncludeVat ${invoiceInit?.obj
            ?.priceIncludeVat}');
    print('newPrice $newPrice');
    item.priceWithoutVat = newPrice;
    item.vatAmount = newPrice * vatRate! / 100;
    item.priceIncludeVat = newPrice + item.vatAmount;
    item.pricePerPiece = newPrice;
    print('item.priceWithoutVat ${item.priceWithoutVat}');
    print('item.vatAmount ${item.vatAmount}');
    print('item.priceIncludeVat ${item.priceIncludeVat}');
    print('item.pricePerPiece ${item.pricePerPiece}');
    // Recalculate total after VAT per item

    item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
        isPriceWithVat: false,
        roundedToTwoNo: item.roundedToTwoNo
    );

    // Update invoice total
    double totalPriceSum = 0.0;
    for (var e in dSelectedItems) {
      totalPriceSum = round2(totalPriceSum + e.totalAfterVat);
    }
    totalPrice = totalPriceSum;

    updatePaymentControllers();
    emit(InvoicePriceUpdated());
  }

  void D_updateItemDiscount(int index, double newDiscountPercentage) {
    final item = dSelectedItems[index];

    // تحديث نسبة الخصم
    item.discountPersentage = newDiscountPercentage;

    item.recalcAll(
      useInvoiceIncludeVat: item.useInvoiceIncludeVat,
      clientVatRegistered: item.clientVatRegistered,
        roundedToTwoNo: item.roundedToTwoNo
    );

    // Update overall totals using the standard method
    m_recalculateTotalPrice();
    emit(InvoiceUpdatedState());
  }

  void D_updateItemPricePerPiece(int index, double newPrice,
      {required bool clientHasVat, required double clientVat})
  {
    final item = dSelectedItems[index];
debugPrint('Updating price per piece for item: ${item.product.nameAr} - New Price: $newPrice - Client Has VAT: $clientHasVat - Client VAT Rate: $clientVat');
    final vatRate = clientHasVat ? clientVat : item.product.vat;

    item.pricePerPiece = newPrice;

    if (invoiceInit?.obj?.priceIncludeVat == true) {
      debugPrint('Price includes VAT. Calculating price without VAT and VAT amount...');
      item.priceIncludeVat = newPrice;
      debugPrint('Set priceIncludeVat to $newPrice');
      item.priceWithoutVat = newPrice / (1 + vatRate! / 100);
      debugPrint('Calculated priceWithoutVat: ${item.priceWithoutVat} using vatRate: $vatRate');
      item.vatAmount = newPrice - item.priceWithoutVat;
      debugPrint('Calculated vatAmount: ${item.vatAmount}');
    } else {
      debugPrint('Price does NOT include VAT. Calculating price without VAT and VAT amount...');
      item.priceWithoutVat = newPrice;
      debugPrint('Set priceWithoutVat to $newPrice');
      item.vatAmount = newPrice * vatRate! / 100;
      debugPrint('Calculated vatAmount: ${item.vatAmount} using vatRate: $vatRate');
      item.priceIncludeVat = newPrice + item.vatAmount;
      debugPrint('Calculated priceIncludeVat: ${item.priceIncludeVat}');
    }

    item.recalcAll(
      useInvoiceIncludeVat: item.useInvoiceIncludeVat,
      clientVatRegistered: item.clientVatRegistered,
        roundedToTwoNo: item.roundedToTwoNo,
      isPrice:true
    );

    m_recalculateTotalPrice();
    emit(InvoicePriceUpdated());
  }

// -------------- helper -----------------
  void _recalculateItemTotals(int index) {
    final item = dSelectedItems[index];

    item.recalcAll(
      useInvoiceIncludeVat: item.useInvoiceIncludeVat,
      clientVatRegistered: item.clientVatRegistered,
      roundedToTwoNo: item.roundedToTwoNo,
    );

    updatePaymentControllers();
  }

  // 1️⃣ دالة لطباعة تفاصيل كل صنف والمجموع الكلي
  void printInvoiceDetails() {
    print('===== Invoice Details =====');
    for (int i = 0; i < dSelectedItems.length; i++) {
      final item = dSelectedItems[i];
      print('Item ${i + 1}: ${item.product.nameAr}');
      print('  Quantity: ${item.quantity}');
      print('  Price Per Piece: ${item.pricePerPiece}');
      print('  Price Without VAT: ${item.priceWithoutVat}');
      print('  VAT Amount: ${item.vatAmount}');
      print('  Price Include VAT: ${item.priceIncludeVat}');
      print('  Discount %: ${item.discountPersentage}');
      print('  Discount Value: ${item.discount}');
      print('  Price After Discount: ${item.priceAfterDiscount}');
      print('  Total After VAT: ${item.totalAfterVat}');
      print('  item gift: ${item.isGift}');
      print('  item offer: ${item.itemOffer}');
      print('  Total After VAT: ${item.totalAfterVat}');

      print('----------------------------');
    }
    print('Total Invoice Price: $totalPrice');
    print('============================');
  }

  void D_AddItemToList() {
    print('vat client : ${selectedClient?.vatClient}');
    if (selectedItemUnit == null) return;

    final quantity = int.tryParse(quantityController.text) ?? 1;
    num discountPercentage = double.tryParse(discountController.text) ?? 0;
    discountPercentage = selectedClient?.defaultDiscPer ?? discountPercentage;

    final basePrice = selectedItemUnit!.price ?? 0;
    final vatRate =
    selectedClient?.vatClient == true ? selectedItemUnit!.vat : 0;

    // ------------------------------------
    // 1️⃣ Check if item already exists
    // ------------------------------------
    final existingItemIndex = dSelectedItems.indexWhere((e) =>
    e.product.itemId == selectedItemUnit!.itemId &&
        e.product.unitId == selectedItemUnit!.unitId);

    if (existingItemIndex != -1) {
      // ------------------------------------
      // 2️⃣ Item exists → update quantity only
      // ------------------------------------
      final existingItem = dSelectedItems[existingItemIndex];

      final newQuantity = existingItem.quantity + quantity;
      existingItem.quantity = newQuantity;
      existingItem.useInvoiceIncludeVat =
          invoiceInit?.obj?.priceIncludeVat ?? false;
      existingItem.clientVatRegistered = selectedClient?.vatClient ?? false;
      existingItem.roundedToTwoNo = invoiceInit?.obj?.roundedToTwoNo ?? false;
      print('item offer existing : ${existingItem.itemOffer?.toJson()}');
// set itemOffer if available
      existingItem.itemOffer = itemOffer?.obj ?? existingItem.itemOffer;

      existingItem.recalcAll(
        useInvoiceIncludeVat: existingItem.useInvoiceIncludeVat,
        clientVatRegistered: existingItem.clientVatRegistered,
        roundedToTwoNo: existingItem.roundedToTwoNo,
      );

      // handle gifts
      _removeGiftsForItem(existingItem);
      _addGiftsForItem(existingItem);

      // تحديث إجمالي الفاتورة
      totalPrice = round2(
        dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat),
      );

      updatePaymentControllers();
      emit(AddItemState());
      print("UPDATED ITEM QUANTITY → $newQuantity");
      printInvoiceDetails();
      return; // مهم جدًا → علشان منضفش item جديد
    }

    // ------------------------------------
    // 3️⃣ Item doesn't exist → continue and add new
    // ------------------------------------

    double priceWithoutVat;
    double vatAmount;
    double priceIncludeVat;

    if (invoiceInit?.obj?.priceIncludeVat == true) {
      priceIncludeVat = basePrice.toDouble();
      priceWithoutVat = basePrice / (1 + vatRate! / 100);
      vatAmount = basePrice - priceWithoutVat;
    } else {
      priceWithoutVat = basePrice.toDouble();
      vatAmount = basePrice * vatRate! / 100;
      priceIncludeVat = basePrice + vatAmount;
    }

    final discount = priceWithoutVat * discountPercentage / 100;
    final priceAfterDiscount = priceWithoutVat - discount;

    final newItem = D_SelectedItem(
      useInvoiceIncludeVat: invoiceInit?.obj?.priceIncludeVat ?? false,
      clientVatRegistered: selectedClient?.vatClient ?? false,
      roundedToTwoNo: invoiceInit?.obj?.roundedToTwoNo ?? false,
      itemOffer: itemOffer?.obj,
      product: selectedItemUnit!,
      quantity: quantity,
      discountPersentage: discountPercentage,
      discount: discount,
      pricePerPiece: basePrice,
      priceAfterDiscount: priceAfterDiscount,
      priceWithoutVat: priceWithoutVat,
      priceIncludeVat: priceIncludeVat,
      vatAmount: vatAmount,
      totalAfterVat: priceIncludeVat * quantity,
    );

    dSelectedItems.add(newItem);

    // add gifts if any
    _removeGiftsForItem(newItem);
    _addGiftsForItem(newItem);

    totalPrice = round2(
      dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat),
    );
    double totalDiscountSum = 0.0;
    double totalPriceSum = 0.0;
    for (var e in dSelectedItems) {
      totalDiscountSum = round2(totalDiscountSum + (e.discount * e.quantity));
      totalPriceSum = round2(totalPriceSum + e.totalAfterVat);
    }

    allDiscountController.text = displayNum(totalDiscountSum);
    allDiscountPersentageController.text = displayNum(
        dSelectedItems.fold(0.0, (sum, e) => sum + e.discountPersentage));
    totalPrice = totalPriceSum;
    updatePaymentControllers();
    emit(AddItemState());
    printInvoiceDetails();
  }

// 4️⃣ نفس الشيء تقدر تضيفه في دوال تعديل السعر أو الخصم أو الكمية
  void D_updateItemPriceIncludeVat(int index, double newPrice) {
    final item = dSelectedItems[index];

    final vatRate = selectedClient?.vatClient == true ? item.product.vat : 0;

    // === الخطوة الوحيدة المطلوبة ===
    item.priceIncludeVat = newPrice;

    if (invoiceInit?.obj?.priceIncludeVat == true) {
      // السعر المدخل شامل الضريبة
      item.pricePerPiece = newPrice;
      item.priceWithoutVat = newPrice / (1 + vatRate! / 100);
    } else {
      // السعر المدخل غير شامل الضريبة
      item.priceWithoutVat = newPrice;
      item.pricePerPiece = newPrice;
    }

    // لا نحسب VAT أو total هنا — recalcAll ستتولى الحساب
    item.recalcAll(
        useInvoiceIncludeVat: item.useInvoiceIncludeVat,
        clientVatRegistered: item.clientVatRegistered,
        roundedToTwoNo: invoiceInit?.obj?.roundedToTwoNo ?? false,
        isPriceWithVat: true);

    double totalPriceSum = 0.0;
    for (var e in dSelectedItems) {
      totalPriceSum = round2(totalPriceSum + e.totalAfterVat);
    }
    totalPrice = totalPriceSum;

    updatePaymentControllers();
    emit(InvoicePriceUpdated());

    printInvoiceDetails();
  }

  void _recalcInvoiceDiscount() {
    print('================= _recalcInvoiceDiscount =================');
    final nonGiftItems = dSelectedItems.where((e) => !e.isGift).toList();

    double invoiceTotalBeforeVat = 0.0;
    for (var e in nonGiftItems) {
      invoiceTotalBeforeVat =
          round2(invoiceTotalBeforeVat + (e.pricePerPiece * e.quantity));
    }

    print('invoiceTotalBeforeVat = $invoiceTotalBeforeVat');

    if (invoiceTotalBeforeVat == 0) {
      allDiscountController.text = '0.00';
      allDiscountPersentageController.text = '0.00';
      return;
    }

    D_SelectedItem? discountItem;

    try {
      discountItem = dSelectedItems
          .where((e) =>
      e.itemOffer?.offers != null &&
          (e.itemOffer!.offers!.typeofer == 1 ||
              e.itemOffer!.offers!.typeofer == 2))
          .first;
    } catch (_) {
      discountItem = null;
    }

    if (discountItem == null) {
      // Don't clear manual discounts if no offer is found
      return;
    }

    final offer = discountItem.itemOffer!.offers!;
    final minQty = offer.itemQty ?? 0;

    /// ✅ total qty
    final totalEligibleQty = dSelectedItems
        .where((e) => !e.isGift)
        .fold<int>(0, (sum, e) => sum + e.quantity.toInt());

    print('Eligible Qty = $totalEligibleQty / Required = $minQty');

    if (totalEligibleQty < minQty) {
      print('❌ Discount NOT applied (qty not enough)');
      allDiscountController.text = '0.00';
      allDiscountPersentageController.text = '0.00';
      return;
    }

    /// 🔁 multiplier (زي الهدايا)
    final multiplier = totalEligibleQty ~/ minQty;
    print('🔁 multiplier = $multiplier');

    num discountValue = 0;
    num discountPercent = 0;

    /// 🟡 TYPE 1 → %
    if (offer.typeofer == 1) {
      final basePercent = offer.itemDiscount ?? 0;
      discountPercent = basePercent * multiplier;
      discountValue = invoiceTotalBeforeVat * discountPercent / 100;
    }

    /// 🔵 TYPE 2 → FIXED VALUE
    else if (offer.typeofer == 2) {
      final baseValue = offer.itemDiscountVal ?? 0;
      discountValue = baseValue * multiplier;
      discountPercent = (discountValue / invoiceTotalBeforeVat) * 100;
    }

    discountValue = roundToTwoOnce(discountValue.toDouble());
    discountPercent = roundToTwoOnce(discountPercent.toDouble());

    allDiscountController.text = discountValue.toStringAsFixed(2);
    allDiscountPersentageController.text = discountPercent.toStringAsFixed(2);
    print('✅ FINAL DISCOUNT => $discountValue (${discountPercent}%)');
  }

  void getOffline() async {
    // Use a standard for loop to avoid race conditions
    for (var item in dSelectedItems) {
      // 1. Store the ORIGINAL quantity before starting the update
      // This prevents the "2 calls = 2 qty" bug
      final originalQty = item.quantity;

      selectedItemUnit = item.product;

      // 2. Fetch the latest Price/Offer from the server
      if (item.product.barcode == null) {
        await getItemPrice(item.product.id);
      } else {
        await getItemOffer(item.product.barcode!, item.product.id);
      }

      // 3. RE-SET the quantity back to the original offline value
      // This cancels out the +1 added by the auto-add in getItemPrice
      item.quantity = originalQty;

      // 4. Refresh calculations with the fetched data
      item.recalcAll(
        useInvoiceIncludeVat: invoiceInit?.obj?.priceIncludeVat ?? false,
        clientVatRegistered: selectedClient?.vatClient ?? false,
        roundedToTwoNo: invoiceInit?.obj?.roundedToTwoNo ?? false,
      );
    }

    // 5. Finalize totals
    totalPrice = round2(
      dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat),
    );

    updatePaymentControllers();
    emit(AddItemState());
  }

  void updatePaymentControllers() {
    printInvoiceDebug();
    if (paymentType == 1 && invoiceInit?.obj?.isSalesPerson == false) {
      debtController.clear();
      visaController.clear();
      cashController.text = displayTotalPrice;
    }
    if (paymentType == 2 && invoiceInit?.obj?.isSalesPerson == true) {
      cashController.clear();
      visaController.clear();
      debtController.text = displayTotalPrice;
    }
    if (paymentType == 2 && invoiceInit?.obj?.isSalesPerson == false) {
      cashController.clear();
      visaController.clear();
      debtController.text = displayTotalPrice;
    }
    if (paymentType == 1 && invoiceInit?.obj?.isSalesPerson == true) {
      cashController.text = displayTotalPrice;
      visaController.clear();
      debtController.clear();
    }
    printInvoiceDebug();
  }

  void printDebugInfo() {
    print("Total Price: $totalPrice");
    dSelectedItems.forEach((item) {
      print(
          "Item: ${item.product.nameAr}, Price per Piece: ${item
              .pricePerPiece}, Discount: ${item.discount}, Quantity: ${item
              .quantity}, Price After Discount: ${item
              .priceAfterDiscount}, Total After VAT: ${item.totalAfterVat}");
    });
  }

  double calculatePriceAfterDiscount(num price, num discount) {
    if (discount < 0 || discount > 100) {
      throw ArgumentError('Discount must be between 0 and 100');
    }
    final discounted = price - (price * (discount / 100));
    return double.parse(discounted.toStringAsFixed(2));
  }

  void D_updateItem(int index, {num? newQuantity, double? newDiscount}) {
    final existingItem = dSelectedItems[index];

    final updatedQuantity = newQuantity ?? existingItem.quantity;
    final basePricePerPiece = existingItem.pricePerPiece;

    // Use the original base price for calculations
    final totalPrice = basePricePerPiece * updatedQuantity;

    // Recalculate discount based on original base price
    final discountValue = roundTwiceToTwoDigits(
        (newDiscount?.toDouble()) ?? existingItem.discount.toDouble());
    final totalPriceAfterDiscount =
    roundTwiceToTwoDigits(totalPrice - discountValue);

    double vatAmount = 0.0;
    double totalAfterVat = totalPriceAfterDiscount;

    if (selectedClient?.vatClient == true) {
      vatAmount = roundTwiceToTwoDigits(
          totalPriceAfterDiscount * (existingItem.product.vat! / 100));
      totalAfterVat =
          roundTwiceToTwoDigits(totalPriceAfterDiscount + vatAmount);
    }

    dSelectedItems[index] = D_SelectedItem(
        product: existingItem.product,
        quantity: updatedQuantity,
        discountPersentage: newDiscount ?? existingItem.discountPersentage,
        discount: existingItem.discount,
        pricePerPiece: basePricePerPiece,
        priceAfterDiscount: totalPriceAfterDiscount,
        vatAmount: vatAmount,
        totalAfterVat: totalAfterVat,
        hasBonus: existingItem.hasBonus,
        isGift: existingItem.isGift,
        itemOffer: existingItem.itemOffer);

    m_recalculateTotalPrice();
    emit(AddItemState());
  }

  void D_increaseItemQuantity(int index) {
    final existingItem = dSelectedItems[index];
    D_updateItem(index, newQuantity: existingItem.quantity + 1);
  }

  void D_decreaseItemQuantity(int index) {
    final existingItem = dSelectedItems[index];

    if (allDiscountController.text.isNotEmpty) {
      allDiscountController.clear();
      m_clearDiscountsFromItems();
    }

    if (existingItem.quantity > 1) {
      D_updateItem(index, newQuantity: existingItem.quantity - 1);
    } else {
      D_removeItemFromList(index);
    }
  }

  void D_replaceGiftItem(int index, ItemsUnits newProduct, context) {
    if (index < 0 || index >= dSelectedItems.length) return;

    dSelectedItems[index] = dSelectedItems[index].copyWith(
      product: newProduct,
      pricePerPiece: 0.0,
      discount: 0.0,
      totalAfterVat: 0.0,
      vatAmount: 0,
      isGift: true,
      hasBonus: true,
      itemOffer: itemOffer?.obj,

      quantity: dSelectedItems[index].quantity, // Retain the current quantity
    );
    emit(InvoiceUpdatedState());
    InvoiceCubit.get(context).getProductQuntity();
  }

  double round2(num value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 100).roundToDouble() / 100.0;
    } else {
      return (value * 10000).truncateToDouble() / 10000.0;
    }
  }

  double round1(double value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 10).roundToDouble() / 10.0;
    } else {
      return (value * 10000).truncateToDouble() / 10000.0;
    }
  }

  double roundTwiceToTwoDigits(double value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 100).roundToDouble() / 100.0;
    } else {
      return (value * 10000).truncateToDouble() / 10000.0;
    }
  }

  double roundToTwoOnce(double value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return (value * 100).roundToDouble() / 100.0;
    } else {
      return (value * 10000).truncateToDouble() / 10000.0;
    }
  }

  /// عرض الأرقام في الـ UI بناءً على invoiceInit?.obj?.roundedToTwoNo
  /// true  → تقريب نصف للأعلى (Round Half-Up) بخانتين
  /// false → يعرض الرقم مقرّب لـ 4 خانات عشرية
  String displayNum(num value) {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return value.toStringAsFixed(2);
    } else {
      return value.toStringAsFixed(4);
    }
  }

  /// عرض الإجمالي الكلي (totalPrice) حسب الأوبشن
  String get displayTotalPrice {
    if (invoiceInit?.obj?.roundedToTwoNo == true) {
      return ((totalPrice * 100).roundToDouble() / 100.0).toStringAsFixed(2);
    } else {
      // Use higher precision if rounding is disabled
      return ((totalPrice * 10000).truncateToDouble() / 10000.0)
          .toStringAsFixed(4);
    }
  }

  void m_recalculateTotalPrice() {
    double rawTotal = 0.0;

    for (var item in dSelectedItems) {
      // Sum the individually rounded line-item totals
      rawTotal = round2(rawTotal + item.totalAfterVat);
    }

    totalPrice = rawTotal;

    cash_debet_fill();
    updatePaymentControllers();
    _recalcInvoiceDiscount();
    emit(DistributeDiscountState());

    print("Total price recalculated: $totalPrice");
  }

  GetReturnedQuntityObj? returnedInvoiceQuntity;
  int? activeReturnInvoiceId;

  void getReturnedInvoiceQuntity({id}) async {
    emit(GetReturnedQuntityLoadingState());
    activeReturnInvoiceId = id;
    try {
      var responce = await repository.getReturnedQuntity(id: id);
      if (responce.isSuccess == true) {
        print('responce.obj ${responce.obj}');
        returnedInvoiceQuntity = responce.obj;
        emit(GetReturnedQuntitySuccessState());
      } else {
        print('Failed to load returned invoice quantity data');
        emit(GetReturnedQuntityErrorState('${responce.message}'));
      }
    } catch (e) {
      print(e);
      emit(GetReturnedQuntityErrorState(e.toString()));
    }
  }

  Future<void> saveOfflineInvoice() async {
    emit(SaveOfflineInvoicesLoadingState());

    try {
      // 1. Get the existing list first
      final existingData =
      await AuthLocalDataSource.getCachedData(key: 'offline_invoices');

      List<dynamic> currentList = [];
      if (existingData != null && existingData is List) {
        currentList = List.from(existingData);
      }

      // 2. Create the new invoice object
      final newInvoice = OfflineDSelectedItemModel(
        listName: offlineListNameController.text,
        items: List.from(dSelectedItems), // Copy current selected items
        createdAt: DateTime.now(),
      );

      // 3. Add new invoice to the existing list
      currentList.add(newInvoice.toJson());

      // 4. Save the updated list (now contains old + new)
      await AuthLocalDataSource.cacheData(
        key: 'offline_invoices',
        data: currentList,
      );

      emit(SaveOfflineInvoicesSuccessState());

      // 5. Clear fields and refresh the UI list
      offlineListNameController.clear();
      D_clearSelectedItems();
      await getOfflineInvoices();
    } catch (e) {
      emit(SaveOfflineInvoicesErrorState(e.toString()));
    }
  }

  Future<void> getOfflineInvoices() async {
    emit(GetOfflineInvoicesLoadingState());

    try {
      final cached =
      await AuthLocalDataSource.getCachedData(key: 'offline_invoices');

      offlineList.clear();

      if (cached != null && cached is List) {
        // Convert each individual item in the list to your Model
        offlineList = cached.map((item) {
          // cast 'item' to Map, NOT the whole 'cached' list
          return OfflineDSelectedItemModel.fromJson(
              Map<String, dynamic>.from(item as Map));
        }).toList();
      }
      dSelectedItems.clear();
      quantityController.clear();

      emit(GetOfflineInvoicesSuccessState());
    } catch (e) {
      emit(GetOfflineInvoicesErrorState(e.toString()));
    }
  }

  Future<void> deleteOfflineInvoice(int index) async {
    final cached =
        await AuthLocalDataSource.getCachedData(key: 'offline_invoices') ?? [];

    final list = List.from(cached);
    if (index < list.length) {
      list.removeAt(index);

      // Using new function name: cacheData
      await AuthLocalDataSource.cacheData(
        key: 'offline_invoices',
        data: list,
      );
      await getOfflineInvoices();
    }
  }

  void printInvoiceDebug() {
    print('--- INVOICE DEBUG REPORT ---');
    print('Total Items in List: ${dSelectedItems.length}');
    for (var i = 0; i < dSelectedItems.length; i++) {
      final item = dSelectedItems[i];
      print('Item [$i]: ${item.product.nameAr}');
      print('  - Qty: ${item.quantity}');
      print('  - Price Per Piece: ${item.pricePerPiece}');
      print('  - Total After VAT: ${item.totalAfterVat}');
    }
    print('Total Invoice Price: $totalPrice');
    print('---------------------------');
  }

  List<OfflineDSelectedItemModel> offlineList = [];

  void loadOfflineInvoiceToActive(List<D_SelectedItem> itemsFromOffline) {
    // 1. Clear current items to avoid mixing old data
    dSelectedItems.clear();
    printInvoiceDebug();
    // 2. Add the items exactly as they were saved
    // We use List.from to ensure we have a fresh copy of the objects
    for (var item in itemsFromOffline) {
      print(item.quantity);
      printInvoiceDebug();
      dSelectedItems.add(item);
    }
    printInvoiceDebug();
    // 3. Manually update the total price based on the added items
    totalPrice = dSelectedItems.fold(0.0, (sum, e) => sum + e.totalAfterVat);
    printInvoiceDebug();
    // 4. Update the UI and payment fields
    updatePaymentControllers();
    emit(AddItemState());
  }
  ClientAndCompanyDataObj? clientAndCompanyData;
  int? activeInvoicePrintId;

  Future<void> getClientAndCompanyData({
    required int invoiceId,
    required int clientId,
  }) async {
    activeInvoicePrintId = invoiceId;
    emit(GetClientAndCompanyDataLoadingState());
    try {
      final response = await repository.getClientAndCompanyData(
        invoiceId: invoiceId,
        clientId: clientId,
      );
      if (response.isSuccess == true) {
        print('-------------------------------------------------------------------------------');
        print('Client and Company Data: ${clientAndCompanyData?.client?.customerGroupName}');
        print('-------------------------------------------------------------------------------');
        print('Client and Company Data: ${response.obj}');
        clientAndCompanyData  = response.obj;
        emit(GetClientAndCompanyDataSuccessState());

      } else {
        print('Failed to load client and company data');
        emit(GetClientAndCompanyDataErrorState('${response.message}'));
        throw Exception('Failed to load client and company data: ${response.message}');
      }
    } catch (e) {
      print('Error fetching client and company data: $e');
      emit(GetClientAndCompanyDataErrorState(e.toString()));
      throw Exception('Error fetching client and company data: $e');
    }
  }

}
