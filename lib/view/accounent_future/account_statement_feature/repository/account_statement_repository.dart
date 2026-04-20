import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/models/currency_model.dart';
import 'package:aljadco_open_balance/view/accounent_future/account_statement_feature/models/sales_person_model.dart';
import 'package:dio/dio.dart';
import 'package:http/http.dart';

import '../../../../core/network/remote/end_points.dart';
import '../../../../models/clients_model.dart';
import '../models/account_statement_model.dart';
import '../models/account_statement_requst_model.dart';
import '../models/accountes_names_model.dart';

class AccountStatementRepository {
  final DioService dioService;

  AccountStatementRepository({required this.dioService});

  Future<AccountStatmentModel> getAccountStatement({AccountStatmentRequstModel? data}) async {
    final String url = GETACCOUNTSSTATMENT;
    print(url);
    print(data?.toJson());

    try {
      final response = await dioService.postData(
        url: url,
        data: data?.toJson(),
      );
      if (response.data['IsSuccess'] == false) {
        return AccountStatmentModel(
          isSuccess: response.data['IsSuccess'],
          statusCode: response.data['StatusCode'],
          // Optionally: Add error message field to RolesModel
          message: response.data['Message'],
        );
      }

      return AccountStatmentModel.fromJson(response.data);

    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      // You can access specific error fields if API returns them
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return AccountStatmentModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return AccountStatmentModel(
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
  Future<AccountNamesModel> searchAccountName(accName) async {
    final String url = GETACCOUNTNAMES;
    print(url);

    final response = await dioService.getData(
      url: url,
      query:accName != null ? {'AccName': accName} : {},

    );
    print(response.data);
    return AccountNamesModel.fromJson(response.data);
  }
  Future<SalesPersonModel> searchSalesPerson() async {
    final String url = GETSALESPERSON;
    print(url);

    final response = await dioService.getData(
      url: url,


    );
    print(response.data);
    return SalesPersonModel.fromJson(response.data);
  }

  Future<dynamic> deleteAccountStatement(id) async {
    final String url = DELETEHOLIDAYTYPES;
    print(url);

    final response = await dioService.deleteData(
      url: url,
      query: {'id': id},
    );
    print(response.data);
    return response.data;
  }

  getTransactionInit() async {
    final String url = TRANSACTION_INIT;
    final response = await dioService.getData(
      url: url,
      query: {'trxType': 2},
    );
    return response;
  }

  getAccountReportInit() async {
    final String url = ACCOUNT_REPORT_INIT;
    final response = await dioService.getData(
      url: url,
    );
    return response;
  }


}
