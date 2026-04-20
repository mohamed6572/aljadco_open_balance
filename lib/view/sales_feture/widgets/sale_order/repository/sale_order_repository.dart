import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/models/all_product_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/models/sale_order_init_model.dart';
import 'package:dio/dio.dart';

import '../models/add_sale_order_body.dart';
import '../models/create_sale_order_responce.dart';
import '../models/get_paged_sale_order_body.dart';
import '../models/sale_order_model.dart';

class SaleOrderFeatureRepository {
  final DioService dioService;

  SaleOrderFeatureRepository({required this.dioService});

  Future<SaleOrderModel> getSaleOrder( {required GetSaleOrderBody saleOrderBody}) async {
    final String url = GETSALEORDER;
    print(url);
    print('body ${saleOrderBody.toJson()}');
    try {
      final response = await dioService.postData(
        url: url,
        data: saleOrderBody.toJson(),
      );

      print(response.data);

      return SaleOrderModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage =
          e.response?.data['Message'] ?? 'Unknown error occurred';

      return SaleOrderModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return SaleOrderModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }













  Future<AllProductModel> searchProduct(String query) async {
    try {
      final response =  await dioService.getData(
        url: SEARCHPRODUCTINVOICE,
        query: {'pageNumber': 1, 'pageSize': 50, 'searchTerm': query},
      );

      print(response.data);

      return AllProductModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage =
          e.response?.data['Message'] ?? 'Unknown error occurred';

      return AllProductModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return AllProductModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }

  Future<CreateSaleOrderResponce>  createSaleOrder(AddSaleOrderBody requestBody) async {
    try {
      print('body ${requestBody.toJson()}');
      final response = await dioService.postData(
        url: CREATESALEORDERPRICE,
        data: requestBody.toJson(),
      );

      print(response.data);

      return CreateSaleOrderResponce.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage =
          e.response?.data['Message'] ?? 'Unknown error occurred';

      return CreateSaleOrderResponce(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return CreateSaleOrderResponce(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }








  Future<Response> deleteSaleOrder(id) async {
    final String url = DELETESALEORDER;
    try {
      final response = await dioService.deleteData(
        url: url,
          query: {'id': id}
      );

      print(response.data);

      return response;
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage =
          e.response?.data['Message'] ?? 'Unknown error occurred';

      return Response(
        requestOptions: RequestOptions(),
        statusCode: e.response?.statusCode ?? 400,
        statusMessage: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return Response(
        requestOptions: RequestOptions(),
        statusCode: 500,
        statusMessage: 'Unexpected error occurred',
      );

    }
  }







  Future<SaleOrderInitModel> getSaleOrderInit() async {
    final String url = SALEORDERINIT;
    try {
      final response = await dioService.getData(
        url: url,
      );

      print('responce ${response.data}');
      //print('docNo ${response.data['obj']['docNo']}, serial ${response.data['obj']['serial']}');


      return SaleOrderInitModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage =
          e.response?.data['Message'] ?? 'Unknown error occurred';

      return SaleOrderInitModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return SaleOrderInitModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }

  Future<clients_model> searchCustomers(String query) async {
    final response = await dioService.getData(
      url: SEARCHCUSTOMERSINVOICE,
      query: {'trim': query},
    );
    return clients_model.fromJson(response.data);
  }

  updateSaleOrder(Map<String, Object> requestBody) {
    return dioService.postData(
      url: UPDATESALEOFFERPRICE,
      data: requestBody,
    );
  }



  Future<String> printSaleOrder(num id) async {
    try {
      print({'id': id});
      final response = await dioService.getData(
        url: PRINTSALEORDER,
        query: {'id': id},
      );

      print(response.statusCode);
      print(response.data);

      if (response.statusCode != 200 || response.data['IsSuccess'] == false) {
        // Handle API failure or bad response
        throw Exception(
            response.data['Message'] ?? 'Failed to get invoice layout');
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
