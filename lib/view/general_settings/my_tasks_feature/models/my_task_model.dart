class MyTaskModel {
  int? id;
  String? title;
  String? taskUrl;
  String? status;
  String? createdDate;
  String? entityType;
  int? entityId;
  String? docNo;
  int? branchId;

  MyTaskModel({
    this.id,
    this.title,
    this.taskUrl,
    this.status,
    this.createdDate,
    this.entityType,
    this.entityId,
    this.docNo,
    this.branchId,
  });

  MyTaskModel.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    title = json['Title'];
    taskUrl = json['TaskUrl'];
    status = json['Status'];
    createdDate = json['CreatedDate'];
    entityType = json['EntityType'];
    entityId = json['EntityId'];
    docNo = json['DocNo'];
    branchId = json['BranchId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['Title'] = title;
    data['TaskUrl'] = taskUrl;
    data['Status'] = status;
    data['CreatedDate'] = createdDate;
    data['EntityType'] = entityType;
    data['EntityId'] = entityId;
    data['DocNo'] = docNo;
    data['BranchId'] = branchId;
    return data;
  }
}

class MyTaskResponse {
  bool? isSuccess;
  num? statusCode;
  String? message;
  List<MyTaskModel>? obj;
  String? errorMessage;

  MyTaskResponse({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  MyTaskResponse.fromJson(dynamic json) {
    if (json is List) {
       isSuccess = true;
       obj = json.map((v) => MyTaskModel.fromJson(v)).toList();
    } else if (json is Map<String, dynamic>) {
      isSuccess = json['IsSuccess'];
      statusCode = json['StatusCode'];
      message = json['Message'];
      if (json['Obj'] != null && json['Obj'] is List) {
        obj = <MyTaskModel>[];
        json['Obj'].forEach((v) {
          obj!.add(MyTaskModel.fromJson(v));
        });
      }
      errorMessage = json['ErrorMessage'];
    }
  }
}
