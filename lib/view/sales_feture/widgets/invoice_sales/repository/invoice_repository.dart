import 'dart:developer';

import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/client_init_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/get_sale_offer_by_name_ar_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
import 'package:dio/dio.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';

import '../../../../client_feature/models/get_client_body.dart';
import '../models/client_and_company_data_model.dart';
import '../models/get_item_price_model.dart';
import '../models/get_returned_quntity_model.dart';
import '../models/invoice_serial_responce_model.dart';
import '../models/item_offer_model.dart';
import '../models/product_quntity_model.dart';

class InvoiceRepository {
  final DioService dioService;

  InvoiceRepository({required this.dioService}) ;
  T _handleError<T>(Object e, T Function({bool isSuccess, int statusCode, String message}) creator) {
    if (e is DioException) {
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';
      return creator(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    }
    return creator(
      isSuccess: false,
      statusCode: 500,
      message: e.toString(),
    );
  }

  Future<clients_model> searchCustomers(String query) async {
    try {
      final response = await dioService.getData(
        url: SEARCHCUSTOMERSINVOICE,
        query: {'trim': query},
      );
      print(response.data);
      return clients_model.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, clients_model.new);
    }
  }
  Future<Map<String,dynamic>> getCustomers() async {
    try {
      final response = await dioService.getData(
        url: GETCUSTOMERS,
      );
      print(response.data);
      return response.data;
    } catch (e) {
      print('Error fetching clients: $e');
      throw Exception('Failed to fetch clients');
    }
  }

  Future<AllProductModel> searchProduct(String query) async {
    try {
      final response = await dioService.getData(
        url: SEARCHPRODUCTINVOICE,
        query: {'pageNumber': 1, 'pageSize': 50, 'searchTerm': query},
      );
      return AllProductModel.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, AllProductModel.new);
    }
  }
  Future<InvoiceInit> getInvoiceInit() async {
    try {
      final response = await dioService.getData(
        url: GETINVOICEINIT,
        query: {'Trx': 1},
      );
      print(response.data);
      return InvoiceInit.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, InvoiceInit.new);

    }
  }
  Future<ItemOfferModel> getItemOffer(barcode) async {
    try {
      final response = await dioService.getData(
        url: GETITEMOFFER,
        query: {'barcode': barcode},
      );
      print(response.data);
      return ItemOfferModel.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, ItemOfferModel.new);

    }
  }

  Future<InvoiceModel> getInvoices({
    required int branchID,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
     num? screenSetingId,
  }) async
  {
    final String url = GETINVOICE;
    print({
      'pageNumber': pageNumber,
      'pageSize': pageSize,

      //'fromDate': fromDate,
    //  'toDate': toDate,
    });
    Map<String, dynamic>? query = {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'fromDate': fromDate,
     'toDate': toDate,
      'branchIds':[branchID]

    };
    if(screenSetingId!=null){
     // query.addAll({'screenSetingId': screenSetingId});
      print('query : ${query}');
      print(query);
    }
    print(query);
    try {
      final response = await dioService.postData(
        url: url,
        data:query
      );
      print(response.data);
      return InvoiceModel.fromJson(response.data);
    }catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, InvoiceModel.new);

    }
  }
  Future<InvoiceModel> getInvoicesUnderReview({
    required int branchID,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
  }) async
  {
    final String url = GETINVOICESUNDERREVIEW;
    print({
      'pageNumber': pageNumber,
      'pageSize': pageSize,

      //'fromDate': fromDate,
    //  'toDate': toDate,
    });
    Map<String, dynamic>? query = {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'fromDate': fromDate,
     'toDate': toDate,
      //'branchId':1

    };


    try {
      final response = await dioService.getData(
        url: url,
        query:query
      );
      print(response.data);
      return InvoiceModel.fromJson(response.data);
    }  catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, InvoiceModel.new);

    }
  }
Future<InvoiceSerialResponce> getInvoiceSerial({
    required int screenSettingId,

  }) async {
    final String url = GETINVOICESERIAL;

    try {
      final response = await dioService.getData(
        url: url,
        query: {
          'id': screenSettingId,

        },
      );
      print(response.data);
      return InvoiceSerialResponce.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, InvoiceSerialResponce.new);

    }
  }

  Future<ClientAndCompanyDataModel> getClientAndCompanyData({
    required int invoiceId,
    required int clientId,

  }) async {
    final String url = CLIENTANDCOMPANYDATA;

    try {
      final response = await dioService.getData(
        url: url,
        query: {
          'invoiceId': invoiceId,
          'clientId': clientId,

        },
      );
      print(response.data);
      return ClientAndCompanyDataModel.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, ClientAndCompanyDataModel.new);

    }
  }


  Future<GetReturnedQuntity> getReturnedQuntity({
    required var id,

  }) async {
    final String url = GETRETURNEDINVOICEQUNTITY;

    try {
      final response = await dioService.getData(
        url: url,
        query: {
          'data': id,

        },
      );
      print(response.data);
      return GetReturnedQuntity.fromJson(response.data);
    }catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, GetReturnedQuntity.new);

    }
  }

  Future<String> printInvoice(num id,num printType,bool fromMobile) async {
    print({'id': id, 'FromMobile': fromMobile,'PrintType': printType});
    final response = await dioService.getData(
      url:PRINTINVOICE,
      query: {'id': id, 'PrintType': printType,'FromMobile':fromMobile},
    );
    print(response.statusCode);
    print(response.data);
    if(response.data['Obj']['LayoutData'] == null){
      throw Exception('Failed to get invoice layout');
    }
    return response.data['Obj']['LayoutData'] == null ? response.data['Message'] : response.data['Obj']['LayoutData'] as String;
  }

  Future<Response> createInvoice(Map<String, dynamic> requestBody) async {
    print('////////////// start create invoice //////////////////////');
    print(CREATEINVOICE);
    print(requestBody);
    // --- Print cURL command ---
    String curl = "curl -X POST '$CREATEINVOICE' "
        "-H 'Content-Type: application/json' "
        "-d '${requestBody.toString()}'";
    print('cURL Command:');
    print(curl);
    // --------------------------
    var response =  await dioService.postData(
      url: CREATEINVOICE,

      data: requestBody,
    );

    return response;
  }


  Future<ReturnedQuntityResponce> createReturnInvoice(Map<String, dynamic> requestBody) async {
    try {
      final response = await dioService.postData(
        url: CREATERETURNINVOICE,
        data: requestBody,
      );
      print(response.data);
      return ReturnedQuntityResponce.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      // You can access specific error fields if API returns them
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return ReturnedQuntityResponce(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return ReturnedQuntityResponce(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }

  Future<GetItemPriceModel> getItemPrice(GetItemPriceBody requestBody) async {
    try {
      print('============getItemPrice=============');
      print('${requestBody.toJson()}');
      print('============end=============');
      final response = await dioService.getData(
        url: GETITEMPRICE,
        query: requestBody.toJson(),
      );
      print(response.data);
      return GetItemPriceModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      // You can access specific error fields if API returns them
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return GetItemPriceModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return GetItemPriceModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
  // Future<GetItemPriceModel> getItemPrice(GetItemPriceBody requestBody) async {
  //   try {
  //     print('============getItemPrice=============');
  //     print('${requestBody.toJson()}');
  //     print('============end=============');
  //     final response = await dioService.getData(
  //       url: GETITEMPRICE,
  //       query: requestBody.toJson(),
  //     );
  //     print(response.data);
  //     return GetItemPriceModel.fromJson(response.data);
  //   } on DioException catch (e) {
  //     print("DioException: ${e.message}");
  //     print("Status code: ${e.response?.statusCode}");
  //     print("Error data: ${e.response?.data}");
  //
  //     // You can access specific error fields if API returns them
  //     final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';
  //
  //     return GetItemPriceModel(
  //       isSuccess: false,
  //       statusCode: e.response?.statusCode ?? 400,
  //       message: errorMessage,
  //     );
  //   } catch (e) {
  //     print("Unexpected error: $e");
  //     return GetItemPriceModel(
  //       isSuccess: false,
  //       statusCode: 500,
  //       message: 'Unexpected error occurred',
  //     );
  //   }
  // }

  Future<ClientInitModel> getClientInit() async {
    try {
      final response = await dioService.getData(
        url: GETCLIENTINIT,
      );
      return ClientInitModel.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, ClientInitModel.new);
    }

  }

  Future<Map<String, dynamic>> createClient(Map<String, dynamic> requestBody) async {
    final response = await dioService.postData(
      url: CREATECLIENT,
      data: requestBody,
    );
    print(response.data);

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to create client');
    }
  }

  Future<Map<String, dynamic>> getAllProduct() async {
    final response = await dioService.getData(
      url: GETALLPRODUCT,
      query: {'pageNumber': 1, 'pageSize': 50},
    );

    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to get all products');
    }
  }
  Future<Map<String, dynamic>> getAllItemsByGroup() async {
    final response = await dioService.getData(
      url: GETALLITEMSBYGROUP,

    );
    print('////////////////////////////////////////0');
print(response.data);
log('////////////////////////////////////////');


    if (response.statusCode == 200) {
      return response.data;
    } else {
      throw Exception('Failed to get all products');
    }
  }

  Future<GetSaleOfferByNameArModel> searchSaleOffer(String query)async {
    final response = await dioService.getData(
      url: GETSALEOFFERBYNAMEAR,
      query: {'NameAr': query},
    );
    return GetSaleOfferByNameArModel.fromJson(response.data);
  }


  Future<ProductQuntityModel> getProductQuntity({required num itemId,required num storeId})  async {
    try {
      final response = await dioService.getData(
        url: GETPRODUCTQUNTITY,
        query: {'itemUnitId': itemId, 'storeId': storeId},
      );

      print('...................quntity');
      print(response.data);
      return ProductQuntityModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      // You can access specific error fields if API returns them
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return ProductQuntityModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return ProductQuntityModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
  Future<clients_model> getClients(GetClientBody model) async {
    final String url = GETCLIENTPAGED;

    print('---------------------');
    print('POST to $url');
    print(model.toJson());
    print('---------------------');

    try {
      final response = await dioService.postData(
        url: url,
        data: model.toJson(),
      );

      print(response.data);

      return clients_model(
        message: response.data['Message'] ?? 'Success',
        statusCode: response.statusCode ?? 200,
        isSuccess: response.statusCode == 200,
       errorMessage: response.data['ErrorMessage'],
        obj: response.data['Obj'] != null && response.data['Obj']['PagedResult'] != null
            ? (response.data['Obj']['PagedResult'] as List)
            .map((e) => clientName_Obj.fromJson(e))
            .toList()
            : null,
      );
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return clients_model(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return clients_model(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
}
