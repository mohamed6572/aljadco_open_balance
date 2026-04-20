class AccountStatmentModel {
  bool? isSuccess;
  num? statusCode;
  String? message;
  accountStatementObj? obj;
  dynamic errorMessage;


  AccountStatmentModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  AccountStatmentModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new accountStatementObj.fromJson(json['Obj']) : null;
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

class accountStatementObj {
  List<BalanceGls>? balanceGls;

  accountStatementObj({this.balanceGls});

  accountStatementObj.fromJson(Map<String, dynamic> json) {
    if (json['balanceGls'] != null) {
      balanceGls = <BalanceGls>[];
      json['balanceGls'].forEach((v) {
        balanceGls!.add(new BalanceGls.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.balanceGls != null) {
      data['balanceGls'] = this.balanceGls!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class BalanceGls {
  num? drAmount;
  num? crAmount;
  num? balance;
  num? drPrevious;
  num? crPrevious;
  num? previousBalance;
  String? accTreeCode;
  String? accTreeName;

  BalanceGls(
      {this.drAmount,
        this.crAmount,
        this.balance,
        this.drPrevious,
        this.crPrevious,
        this.previousBalance,
        this.accTreeCode,
        this.accTreeName});

  BalanceGls.fromJson(Map<String, dynamic> json) {
    drAmount = json['DrAmount'];
    crAmount = json['CrAmount'];
    balance = json['Balance'];
    drPrevious = json['DrPrevious'];
    crPrevious = json['CrPrevious'];
    previousBalance = json['PreviousBalance'];
    accTreeCode = json['AccTreeCode'];
    accTreeName = json['AccTreeName'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['DrAmount'] = this.drAmount;
    data['CrAmount'] = this.crAmount;
    data['Balance'] = this.balance;
    data['DrPrevious'] = this.drPrevious;
    data['CrPrevious'] = this.crPrevious;
    data['PreviousBalance'] = this.previousBalance;
    data['AccTreeCode'] = this.accTreeCode;
    data['AccTreeName'] = this.accTreeName;
    return data;
  }
}
