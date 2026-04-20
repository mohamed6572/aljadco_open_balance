class ItemFromBarcodeModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  List<ItemFromBarcodeObj>? obj;
  dynamic errorMessage;

  ItemFromBarcodeModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ItemFromBarcodeModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      obj = <ItemFromBarcodeObj>[];
      json['Obj'].forEach((v) {
        obj!.add(new ItemFromBarcodeObj.fromJson(v));
      });
    }
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    if (this.obj != null) {
      data['Obj'] = this.obj!.map((v) => v.toJson()).toList();
    }
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class ItemFromBarcodeObj {
  String? barcode;
  num? price;
  num? qty =1;
  num? id;
  num? itemId;
  num? unitId;
  String? unitName;
  num? vat;
  dynamic gtin;
  String? patchcode;
  String? expirydate;
  bool? isTobago;
  num? tobagoVat;
  num? tobagoVatAmount;
  String? itemCode;
  num? wA;
  num? itemGroupId;
  num? discountPercent;
  Item? item;

  ItemFromBarcodeObj(
      {this.barcode,
        this.price,
        this.qty,
        this.id,
        this.itemId,
        this.unitId,
        this.unitName,
        this.vat,
        this.gtin,
        this.patchcode,
        this.expirydate,
        this.isTobago,
        this.tobagoVat,
        this.tobagoVatAmount,
        this.itemCode,
        this.wA,
        this.itemGroupId,
        this.discountPercent,
        this.item});

  ItemFromBarcodeObj.fromJson(Map<String, dynamic> json) {
    barcode = json['Barcode'];
    price = json['Price'];
    qty = json['Qty'];
    id = json['Id'];
    itemId = json['ItemId'];
    unitId = json['UnitId'];
    unitName = json['UnitName'];
    vat = json['Vat'];
    gtin = json['Gtin'];
    patchcode = json['patchcode'];
    expirydate = json['expirydate'];
    isTobago = json['IsTobago'];
    tobagoVat = json['TobagoVat'];
    tobagoVatAmount = json['TobagoVatAmount'];
    itemCode = json['ItemCode'];
    wA = json['WA'];
    itemGroupId = json['ItemGroupId'];
    discountPercent = json['discountPercent'];

    item = json['Item'] != null ? new Item.fromJson(json['Item']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Barcode'] = this.barcode;
    data['Price'] = this.price;
    data['Qty'] = this.qty;
    data['Id'] = this.id;
    data['ItemId'] = this.itemId;
    data['UnitId'] = this.unitId;
    data['UnitName'] = this.unitName;
    data['Vat'] = this.vat;
    data['Gtin'] = this.gtin;
    data['patchcode'] = this.patchcode;
    data['expirydate'] = this.expirydate;
    data['IsTobago'] = this.isTobago;
    data['TobagoVat'] = this.tobagoVat;
    data['TobagoVatAmount'] = this.tobagoVatAmount;
    data['ItemCode'] = this.itemCode;
    data['WA'] = this.wA;
    data['ItemGroupId'] = this.itemGroupId;
    data['discountPercent'] = this.discountPercent;

    if (this.item != null) {
      data['Item'] = this.item!.toJson();
    }
    return data;
  }
}

class Item {
  num? id;
  String? nameAr;
  String? nameEn;
  num? itemType;
  bool? hasBonus;
  bool? isTobago;
  num? itemGroupId;

  Item(
      {this.id,
        this.nameAr,
        this.nameEn,
        this.itemType,
        this.hasBonus,
        this.isTobago,
        this.itemGroupId});

  Item.fromJson(Map<String, dynamic> json) {
    id = json['Id'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    itemType = json['ItemType'];
    hasBonus = json['HasBonus'];
    isTobago = json['IsTobago'];
    itemGroupId = json['ItemGroupId'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Id'] = this.id;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
    data['ItemType'] = this.itemType;
    data['HasBonus'] = this.hasBonus;
    data['IsTobago'] = this.isTobago;
    data['ItemGroupId'] = this.itemGroupId;
    return data;
  }
}
