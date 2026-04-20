import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:dio/dio.dart';


class SaleOfferPriceRepository {
  final DioService dioService;

  SaleOfferPriceRepository({required this.dioService}) ;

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



  Future<SaleOfferPriceModel> getSaleOfferPrice({
    String? fromDate = '',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
  }) async {
    final String url = GETSALEOFFERPRICE;
    print(url);
    try {
      final response = await dioService.postData(
        url: url,
        query: {
          'pageNumber': pageNumber,
          'pageSize': pageSize,
          'fromDate': fromDate,
          'toDate': toDate,
        },
      );
      print(response.data);
      return SaleOfferPriceModel.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, SaleOfferPriceModel.new);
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

  Future<RespModel> createSaleOfferPrice(Map<String, dynamic> requestBody) async {
    try {
      var response = await dioService.postData(
        url: CREATESALEOFFERPRICE,
        data: requestBody,
      );
      return RespModel.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, RespModel.new);
    }
  }
  Future<Response> GetSaleOfferPriceInit(Map<String, dynamic> requestBody) async {


      return await dioService.getData(
        url: SALEOFFERPRICEINIT,
      );


  }

  Future<clients_model> searchCustomers(String query) async {
    try {
      final response = await dioService.getData(
        url: SEARCHCUSTOMERSINVOICE,
        query: {'trim': query},
      );
      return clients_model.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, clients_model.new);
    }
  }

  updateSaleOfferPrice(Map<String, Object> requestBody) {
    return dioService.postData(
      url: UPDATESALEOFFERPRICE,
      data: requestBody,
    );


  }

  deleteSaleOfferPrice(num num) {
    return dioService.deleteData(url: DELETESALEOFFERPRICE, query: {'id': num});
  }








  Future<String> printSaleOffer(num id) async {
    try {
      print({'id': id});
      final response = await dioService.getData(
        url: PRINTSALEOFFER,
        query: {'id': id},
      );

      print(response.statusCode);
      print(response.data);

      if (response.statusCode != 200 || response.data['IsSuccess'] == false) {
        // Handle API failure or bad response
        throw Exception(response.data['Message'] ?? 'Failed to get invoice layout');
      }

      final layoutData = response.data['Obj']?['LayoutData'];
      if (layoutData == null) {
        throw Exception('Invoice layout data is missing.');
      }

      return layoutData as String;
    } catch (e) {
      print('Error fetching invoice: $e');
      rethrow; // Propagate the error to higher-level methods
    }
  }






}
class RespModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  dynamic obj;
  dynamic errorMessage;

  RespModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  RespModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'];
    errorMessage = json['ErrorMessage'];
  }


}