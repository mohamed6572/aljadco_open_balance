import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/view/client_feature/models/client_responce_model.dart';
import 'package:aljadco_open_balance/view/client_feature/models/get_client_body.dart';
import 'package:aljadco_open_balance/view/client_feature/models/update_client_body.dart';

import 'package:dio/dio.dart';

import '../../../models/client_init_model.dart';
import '../../../models/clients_model.dart';
import '../models/client_by_id_responce_model.dart';
import '../models/update_client_responce.dart';


class ClientRepository {
  final DioService dioService;

  ClientRepository({required this.dioService});




  Future<ClientResponceModel> getClients(GetClientBody model) async {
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

      return ClientResponceModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return ClientResponceModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return ClientResponceModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
  Future<ClientInitModel> getClientInit() async {
    final String url = GETCLIENTINIT;

    print('---------------------');
    print('POST to $url');
    print('---------------------');

    try {
      final response = await dioService.getData(
        url: url,

      );

      print(response.data);

      return ClientInitModel.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return ClientInitModel(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return ClientInitModel(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }



  Future<clients_model> searchClients(String query) async {
    final String url = SEARCHCUSTOMERSINVOICE;

    print('---------------------');
    print('POST to $url');

    print('---------------------');

    try {
      final response = await dioService.getData(
        url: url,
        query: {'trim': query},
      );

      print(response.data);

      return clients_model.fromJson(response.data);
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

  Future<ClientResponse> clientById(num id) async {
    final String url = GETCLIENTBYID;

    print('---------------------');
    print('Get to $url');

    print('---------------------');

    try {
      final response = await dioService.getData(
        url: url,
        query: {'id': id},
      );

      print(response.data);

      return ClientResponse.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return ClientResponse(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return ClientResponse(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
  Future<UpdateClientResponce> updateClient(UpdateClientBody model) async {
    final String url = UPDATECLIENT;

    print('---------------------');
    print('POST to $url');
     print(model.nameAr);
    // print(model.latitude);
    print(model.toJson());
    print('---------------------');

    try {
      final response = await dioService.putData(
        url: url,
        data: model.toJson(),
       //  data: {
       //    "id": 9,
       //    "docNo": "9",
       //    "branchId": 1,
       //    "isMobile": false,
       //    "isClient": true,
       //    "vatClient": true,
       //    "isDefault": false,
       //    "excelflag": false,
       //    "firstDate": "2024-11-13T00:00:00Z",
       //    "clientCode": "9",
       //    "creditDays": 0,
       //    "isSubClient": false,
       //    "batchesNumber": 0,
       //    "defaultDiscPer": 0,
       //    "clientAsSupplier": false,
       //    "customerGroupName": "المجموعة الافتراضية",
       //    "nameAr": "عميل 6",
       //    "isCollectTypeByInvoice": false,
       //    "customerGroups": 1,
       //    "clientBranches": [],
       //    "clientSalesmen": [],
       //    "clientNotes": []
       //  },
      );

      print(response.data);

      return UpdateClientResponce.fromJson(response.data);
    } on DioException catch (e) {
      print("DioException: ${e.message}");
      print("Status code: ${e.response?.statusCode}");
      print("Error data: ${e.response?.data}");

      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';

      return UpdateClientResponce(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    } catch (e) {
      print("Unexpected error: $e");
      return UpdateClientResponce(
        isSuccess: false,
        statusCode: 500,
        message: 'Unexpected error occurred',
      );
    }
  }
}
