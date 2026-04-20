class DefultMessageResponce {
  bool? isSuccess;
  num? statusCode;
  String? message;
 dynamic errorMessage;

  DefultMessageResponce(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.errorMessage});

  DefultMessageResponce.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}
