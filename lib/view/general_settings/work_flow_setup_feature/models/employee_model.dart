class EmployeeResponseModel {
  bool? isSuccess;
  num? statusCode;
  String? message;
  List<EmployeeObj>? obj;
  String? errorMessage;

  EmployeeResponseModel({this.isSuccess, this.statusCode, this.message, this.obj, this.errorMessage});

  EmployeeResponseModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      obj = <EmployeeObj>[];
      json['Obj'].forEach((v) {
        obj!.add(EmployeeObj.fromJson(v));
      });
    }
    errorMessage = json['ErrorMessage'];
  }
}

class EmployeeObj {
  num? id;
  String? nameAr;
  String? nameEn;
  num? jobId;
  num? branchId;
  num? divisionId;

  EmployeeObj({this.id, this.nameAr, this.nameEn, this.jobId, this.branchId, this.divisionId});

  EmployeeObj.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    jobId = json['JobId'];
    branchId = json['BranchId'];
    divisionId = json['DivisionId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['Id'] = id;
    data['NameAr'] = nameAr;
    data['NameEn'] = nameEn;
    data['JobId'] = jobId;
    data['BranchId'] = branchId;
    data['DivisionId'] = divisionId;
    return data;
  }
}
