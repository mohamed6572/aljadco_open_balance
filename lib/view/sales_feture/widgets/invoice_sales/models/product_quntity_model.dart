class ProductQuntityModel {
  bool? isSuccess;
  num? statusCode;
  String? message;
  num? obj;
  dynamic? errorMessage;

  ProductQuntityModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ProductQuntityModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    data['Obj'] = this.obj;
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}
