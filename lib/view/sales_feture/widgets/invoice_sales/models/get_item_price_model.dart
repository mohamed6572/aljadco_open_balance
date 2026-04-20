class GetItemPriceModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  ItemPriceObj? obj;
  dynamic errorMessage;

  GetItemPriceModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  GetItemPriceModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ItemPriceObj.fromJson(json['Obj']) : null;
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

class ItemPriceObj {
  num? price;

  ItemPriceObj({this.price});

  ItemPriceObj.fromJson(Map<String, dynamic> json) {
    price = json['price'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['price'] = this.price;
    return data;
  }
}
class GetItemPriceBody {
  final num? id;
  final num? clientId;
   GetItemPriceBody({
    this.id,
    this.clientId,
  });

  /// Converts the object to a Map and removes null values
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'id': id,
      'clientId': clientId,
    };

    // This line removes any key where the value is null
    data.removeWhere((key, value) => value == null);

    return data;
  }
}