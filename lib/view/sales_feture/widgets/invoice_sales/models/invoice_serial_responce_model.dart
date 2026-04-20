class InvoiceSerialResponce {
  bool? isSuccess;
  int? statusCode;
  String? message;
  InvoiceSerialObj? obj;
  String? errorMessage;

  InvoiceSerialResponce({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  InvoiceSerialResponce.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? InvoiceSerialObj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['IsSuccess'] = isSuccess;
    data['StatusCode'] = statusCode;
    data['Message'] = message;
    if (obj != null) {
      data['Obj'] = obj!.toJson();
    }
    data['ErrorMessage'] = errorMessage;
    return data;
  }
}

class InvoiceSerialObj {
  int? no;
  String? serial;

  InvoiceSerialObj({this.no, this.serial});

  InvoiceSerialObj.fromJson(Map<String, dynamic> json) {
    no = json['No'];
    serial = json['Serial'];
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['No'] = no;
    data['Serial'] = serial;
    return data;
  }
}