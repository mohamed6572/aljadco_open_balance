import '../../../../core/network/remote/dio_service.dart';
import '../../../../core/network/remote/end_points.dart';
import '../../../../core/network/remote/handle_error.dart';
import '../models/my_task_model.dart';

class MyTasksRepository {
  final DioService dioService;

  MyTasksRepository({required this.dioService});

  Future<MyTaskResponse> getMyTasks() async {
    try {
      final response = await dioService.getData(url: GETMYTASKS);
      return MyTaskResponse.fromJson(response.data);
    } catch (e) {
      return handleError<MyTaskResponse>(e, MyTaskResponse.new);
    }
  }

  Future<BaseResponse> completeTask({
    required int taskId,
    required String action,
    required String notes,
  }) async {
    try {
      final response = await dioService.postData(
        url: COMPLETETASK,
        data: {
          "taskId": taskId,
          "action": action,
          "notes": notes,
        },
      );
      return BaseResponse.fromJson(response.data);
    } catch (e) {
      return handleError<BaseResponse>(e, BaseResponse.new);
    }
  }
}

class BaseResponse {
  bool? isSuccess;
  num? statusCode;
  String? message;
  dynamic obj;
  String? errorMessage;

  BaseResponse({this.isSuccess, this.statusCode, this.message, this.obj, this.errorMessage});

  BaseResponse.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'];
    errorMessage = json['ErrorMessage'];
  }
}
