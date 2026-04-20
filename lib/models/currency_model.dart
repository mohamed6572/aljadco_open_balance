class CurrencyModel {
  bool? isSuccess;
  num? statusCode;
  dynamic? message;
  CurrencObj? obj;
  dynamic? errorMessage;

  CurrencyModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  CurrencyModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new CurrencObj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    if (this.obj != null) {
      data['Obj'] = this.obj!.toJson();
    }
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class CurrencObj {
  List<Currencies>? currencies;

  CurrencObj({this.currencies});

  CurrencObj.fromJson(Map<String, dynamic> json) {
    if (json['Currencies'] != null) {
      currencies = <Currencies>[];
      json['Currencies'].forEach((v) {
        currencies!.add(new Currencies.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.currencies != null) {
      data['Currencies'] = this.currencies!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class Currencies {
  num? id;
  String? nameAr;
  bool? isDefault;

  Currencies({this.id, this.nameAr, this.isDefault});

  Currencies.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    nameAr = json['NameAr'];
    isDefault = json['IsDefault'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['NameAr'] = this.nameAr;
    data['IsDefault'] = this.isDefault;
    return data;
  }
}
