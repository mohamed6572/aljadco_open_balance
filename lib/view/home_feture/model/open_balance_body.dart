class OpenBalanceBody {
  String? nameAr;
  String? date;
  String? docDate;
  num? docNo;
  num? docType;
  num? storeId;
  String? storeName;
  num? totalInvoice;
  num? totalDisc;
  num? totalInvoiceAfterDisc;
  num? totalInvoiceVatAmount;
  num? totalInvoiceAfterVat;
  List<StoreOpenDetailsDto>? storeOpenDetailsDto;

  OpenBalanceBody(
      {this.nameAr,
        this.date,
        this.docDate,
        this.docNo,
        this.docType,
        this.storeId,
        this.storeName,
        this.totalInvoice,
        this.totalDisc,
        this.totalInvoiceAfterDisc,
        this.totalInvoiceVatAmount,
        this.totalInvoiceAfterVat,
        this.storeOpenDetailsDto});

  OpenBalanceBody.fromJson(Map<String, dynamic> json) {
    nameAr = json['nameAr'];
    date = json['date'];
    docDate = json['docDate'];
    docNo = json['docNo'];
    docType = json['docType'];
    storeId = json['storeId'];
    storeName = json['storeName'];
    totalInvoice = json['totalInvoice'];
    totalDisc = json['totalDisc'];
    totalInvoiceAfterDisc = json['totalInvoiceAfterDisc'];
    totalInvoiceVatAmount = json['totalInvoiceVatAmount'];
    totalInvoiceAfterVat = json['totalInvoiceAfterVat'];
    if (json['storeOpenDetailsDto'] != null) {
      storeOpenDetailsDto = <StoreOpenDetailsDto>[];
      json['storeOpenDetailsDto'].forEach((v) {
        storeOpenDetailsDto!.add(new StoreOpenDetailsDto.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.nameAr != null) data['nameAr'] = this.nameAr;
    if (this.date != null) data['date'] = this.date;
    if (this.docDate != null) data['docDate'] = this.docDate;
    if (this.docNo != null) data['docNo'] = this.docNo;
    if (this.docType != null) data['docType'] = this.docType;
    if (this.storeId != null) data['storeId'] = this.storeId;
    if (this.storeName != null) data['storeName'] = this.storeName;
    if (this.totalInvoice != null) data['totalInvoice'] = this.totalInvoice;
    if (this.totalDisc != null) data['totalDisc'] = this.totalDisc;
    if (this.totalInvoiceAfterDisc != null) data['totalInvoiceAfterDisc'] = this.totalInvoiceAfterDisc;
    if (this.totalInvoiceVatAmount != null) data['totalInvoiceVatAmount'] = this.totalInvoiceVatAmount;
    if (this.totalInvoiceAfterVat != null) data['totalInvoiceAfterVat'] = this.totalInvoiceAfterVat;
    if (this.storeOpenDetailsDto != null) {
      data['storeOpenDetailsDto'] =
          this.storeOpenDetailsDto!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class StoreOpenDetailsDto {
  String? nameAr;
  String? unitName;
  num? unitId;
  num? excelflag;
  bool? patchCodeIsGenerate;
  num? productId;
  String? productBarcode;
  String? productGtin;
  num? price;
  num? quantity;
  num? totalPrice;
  num? totalPriceAfterVat;
  num? totalPriceAfterDiscount;
  num? discount;
  num? vat;
  num? vatAmount;
  num? totalDisc;
  num? correctWA;
  num? correctQty;
  num? itemID;
  String? patchCode;
  num? count;
  String? productCode;
  String? itemCode;

  StoreOpenDetailsDto(
      {this.nameAr,
        this.unitName,
        this.unitId,
        this.excelflag,
        this.patchCodeIsGenerate,
        this.productId,
        this.productBarcode,
        this.productGtin,
        this.price,
        this.quantity,
        this.totalPrice,
        this.totalPriceAfterVat,
        this.totalPriceAfterDiscount,
        this.discount,
        this.vat,
        this.vatAmount,
        this.totalDisc,
        this.correctWA,
        this.correctQty,
        this.itemID,
        this.patchCode,
        this.count,
        this.productCode,
        this.itemCode});

  StoreOpenDetailsDto.fromJson(Map<String, dynamic> json) {
    nameAr = json['nameAr'];
    unitName = json['unitName'];
    unitId = json['unitId'];
    excelflag = json['excelflag'];
    patchCodeIsGenerate = json['patchCodeIsGenerate'];
    productId = json['productId'];
    productBarcode = json['productBarcode'];
    productGtin = json['productGtin'];
    price = json['price'];
    quantity = json['quantity'];
    totalPrice = json['totalPrice'];
    totalPriceAfterVat = json['totalPriceAfterVat'];
    totalPriceAfterDiscount = json['totalPriceAfterDiscount'];
    discount = json['discount'];
    vat = json['vat'];
    vatAmount = json['vatAmount'];
    totalDisc = json['totalDisc'];
    correctWA = json['correctWA'];
    correctQty = json['correctQty'];
    itemID = json['itemID'];
    patchCode = json['patchCode'];
    count = json['count'];
    productCode = json['productCode'];
    itemCode = json['itemCode'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.nameAr != null) data['nameAr'] = this.nameAr;
    if (this.unitName != null) data['unitName'] = this.unitName;
    if (this.unitId != null) data['unitId'] = this.unitId;
    if (this.excelflag != null) data['excelflag'] = this.excelflag;
    if (this.patchCodeIsGenerate != null) data['patchCodeIsGenerate'] = this.patchCodeIsGenerate;
    if (this.productId != null) data['productId'] = this.productId;
    if (this.productBarcode != null) data['productBarcode'] = this.productBarcode;
    if (this.productGtin != null) data['productGtin'] = this.productGtin;
    if (this.price != null) data['price'] = this.price;
    if (this.quantity != null) data['quantity'] = this.quantity;
    if (this.totalPrice != null) data['totalPrice'] = this.totalPrice;
    if (this.totalPriceAfterVat != null) data['totalPriceAfterVat'] = this.totalPriceAfterVat;
    if (this.totalPriceAfterDiscount != null) data['totalPriceAfterDiscount'] = this.totalPriceAfterDiscount;
    if (this.discount != null) data['discount'] = this.discount;
    if (this.vat != null) data['vat'] = this.vat;
    if (this.vatAmount != null) data['vatAmount'] = this.vatAmount;
    if (this.totalDisc != null) data['totalDisc'] = this.totalDisc;
    if (this.correctWA != null) data['correctWA'] = this.correctWA;
    if (this.correctQty != null) data['correctQty'] = this.correctQty;
    if (this.itemID != null) data['itemID'] = this.itemID;
    if (this.patchCode != null) data['patchCode'] = this.patchCode;
    if (this.count != null) data['count'] = this.count;
    if (this.productCode != null) data['productCode'] = this.productCode;
    if (this.itemCode != null) data['itemCode'] = this.itemCode;
    return data;
  }
}
