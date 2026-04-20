import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/models/roles_model.dart';
import 'package:aljadco_open_balance/view/client_feature/models/get_client_body.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';

import '../../../core/network/remote/end_points.dart';
import '../../home_feture/model/dashboard_model.dart';
import '../../sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';
import '../models/loginDataInfo_model.dart';

class LoginRepository {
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
 final DioService dioService;
  LoginRepository({required this.dioService});
 Future<RolesModel> getUserRoles({id}) async {
   final String url = GETUSERROLES;
   print(url);

   try {
     final response = await dioService.getData(
       url: url,
       query: {'id': id},
     );


     if (response.data['IsSuccess'] == false) {
       debugPrint('===============responce f=================');
       debugPrint('===============${response.data}=================');
       return RolesModel(
         isSuccess: response.data['IsSuccess'],
         statusCode: response.data['StatusCode'],
         // Optionally: Add error message field to RolesModel
         message: response.data['Message'],
       );
     }
     debugPrint('===============responce s=================');
     debugPrint('===============${response.data}=================');
     return RolesModel.fromJson(response.data);

   } on DioException catch (e) {
     print("DioException: ${e.message}");
     print("Status code: ${e.response?.statusCode}");
     print("Error data: ${e.response?.data}");

     // You can access specific error fields if API returns them
     final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

     return RolesModel(
       isSuccess: false,
       statusCode: e.response?.statusCode ?? 400,
       message: errorMessage,
     );
   } catch (e) {
     print("Unexpected error: $e");
     return RolesModel(
       isSuccess: false,
       statusCode: 500,
       message: 'Unexpected error occurred',
     );
   }
 }

 Future<DashboardModel> getDashboardData() async {
   final String url = GETDASHBOARDDATA;
   print(url);

   try {
     final response = await dioService.getData(
       url: url,

     );


     if (response.data['IsSuccess'] == false) {
       return DashboardModel(
         isSuccess: response.data['IsSuccess'],
         statusCode: response.data['StatusCode'],
         // Optionally: Add error message field to DashboardModel
         message: response.data['Message'],
       );
     }

     return DashboardModel.fromJson(response.data);

   } on DioException catch (e) {
     print("DioException: ${e.message}");
     print("Status code: ${e.response?.statusCode}");
     print("Error data: ${e.response?.data}");

     // You can access specific error fields if API returns them
     final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

     return DashboardModel(
       isSuccess: false,
       statusCode: e.response?.statusCode ?? 400,
       message: errorMessage,
     );
   } catch (e) {
     print("Unexpected error: $e");
     return DashboardModel(
       isSuccess: false,
       statusCode: 500,
       message: 'Unexpected error occurred',
     );
   }
 }
 Future<InvoiceInit> getAppInit() async {
   try {
     final response = await dioService.getData(
       url: GETINVOICEINIT,
       query: {'Trx': 1},
     );
     return InvoiceInit.fromJson(response.data);
   } on DioException catch (e) {
     print("DioException: ${e.message}");
     print("Status code: ${e.response?.statusCode}");
     print("Error data: ${e.response?.data}");

     // You can access specific error fields if API returns them
     final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

     return InvoiceInit(
       isSuccess: false,
       statusCode: e.response?.statusCode ?? 400,
       message: errorMessage,
     );
   } catch (e) {
     print("Unexpected error: $e");
     return InvoiceInit(
       isSuccess: false,
       statusCode: 500,
       message: 'Unexpected error occurred',
     );
   }
 }

 getLoginDataInfo( ) async {
    try {
      final response = await dioService.getData(
        url: LOGINDATAINFO,

      );
      print(response.data);
      return LoginDataInfoModel.fromJson(response.data);
    } on Exception catch (e) {
      return _handleError(e, LoginDataInfoModel.new);
    }
  }



}
