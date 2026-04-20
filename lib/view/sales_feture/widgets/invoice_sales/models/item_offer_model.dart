class ItemOfferModel {
  final bool? isSuccess;
  final num? statusCode;
  final String? message;
  final ItemOfferObj? obj;
  final String? errorMessage;

  ItemOfferModel({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory ItemOfferModel.fromJson(Map<String, dynamic> json) {
    return ItemOfferModel(
      isSuccess: json['IsSuccess'],
      statusCode: json['StatusCode'],
      message: json['Message'],
      obj: json['Obj'] != null ? ItemOfferObj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'StatusCode': statusCode,
      'Message': message,
      'Obj': obj?.toJson(),
      'ErrorMessage': errorMessage,
    };
  }
}

class ItemOfferObj {
  final num? productId;
  final num? price;
  final num? wa;
  final Offers? offers;

  ItemOfferObj({this.productId, this.price, this.wa, this.offers});

  factory ItemOfferObj.fromJson(Map<String, dynamic> json) {
    return ItemOfferObj(
      productId: json['productId'],
      price: (json['price'] as num?)?.toDouble(),
      wa: (json['wa'] as num?)?.toDouble(),
      offers: json['offers'] != null ? Offers.fromJson(json['offers']) : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'price': price,
      'wa': wa,
      'offers': offers?.toJson(),
    };
  }
}

class Offers {
  final ItemUnitInfo? itemUnitInfo;
  final bool? isServiceType;
  final List<dynamic>? buyInvoiceDetails;
  List<Freeitems>? freeitems;
  final num? typeofer;
  final num? itemDiscount;
  final num? itemDiscountVal;
  final List<dynamic>? itemUnites;
  final List<dynamic>? mainItems;
  final num? itemQty;

  Offers({
    this.itemUnitInfo,
    this.isServiceType,
    this.buyInvoiceDetails,
    this.freeitems,
    this.typeofer,
    this.itemDiscount,
    this.itemDiscountVal,
    this.itemUnites,
    this.mainItems,
    this.itemQty,
  });

  factory Offers.fromJson(Map<String, dynamic> json) {
    return Offers(
      itemUnitInfo: json['itemUnitInfo'] != null
          ? ItemUnitInfo.fromJson(json['itemUnitInfo'])
          : null,
      isServiceType: json['IsServiceType'],
      buyInvoiceDetails: json['BuyInvoiceDetails'] ?? [],

      freeitems: (json['freeitems'] as List<dynamic>?)
          ?.map((e) => Freeitems.fromJson(e))
          .toList() ??
          [],
      typeofer: json['typeofer'],
      itemDiscount: (json['ItemDiscount'] as num?)?.toDouble(),
      itemDiscountVal: (json['ItemDiscountVal'] as num?)?.toDouble(),
      itemUnites: json['ItemUnites'] ?? [],
      mainItems: json['MainItems'] ?? [],
      itemQty: (json['ItemQty'] as num?)?.toDouble(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'itemUnitInfo': itemUnitInfo?.toJson(),
      'IsServiceType': isServiceType,
      'BuyInvoiceDetails': buyInvoiceDetails,
      'freeitems': freeitems,
      'typeofer': typeofer,
      'ItemDiscount': itemDiscount,
      'ItemDiscountVal': itemDiscountVal,
      'ItemUnites': itemUnites,
      'MainItems': mainItems,
      'ItemQty': itemQty,
    };
  }
}

class ItemUnitInfo {
  final String? code;
  final num? unitId;
  final String? unitName;
  final String? unitCode;
  final String? manualCode;
  final String? barcode;
  final String? gtin;
  final num? weight;
  final num? value;
  final num? factor;
  final num? taxRatio;
  final num? maxLimit;
  final num? minLimit;
  final num? price;
  final num? defaultCost;
  final num? vat;
  final num? priceTax;
  final num? standerCost;
  final num? standerCostTax;
  final num? supplierId;
  final num? colorId;
  final String? color;
  final num? itemId;
  final String? itemCode;
  final num? itemGroupId;
  final String? itemGroupGuid;
  final num? qty;
  final num? wa;
  final num? itemPlace;
  final String? description;
  final String? howToUse;
  final String? specifications;
  final String? opinions;
  final String? modelType;
  final String? model;
  final dynamic itemImages;
  final dynamic itemInStorageDetails;
  final List<dynamic>? itemsSpare;
  final bool? dealingExpiryDate;
  final bool? isTobago;
  final num? tobagoVat;
  final num? tobagoVatAmount;
  final num? id;
  final num? no;
  final String? guid;
  final String? nameAr;
  final String? nameEn;
  final num? branchId;
  final String? branchName;
  final num? companyId;
  final String? companyName;
  final String? docRefGuid;
  final bool? isActive;
  final String? createdDate;
  final String? createdBy;
  final bool? isUpdated;
  final String? lastUpdatedBy;
  final String? lastUpdatedDate;
  final num? updatedCount;
  final bool? isCanceled;
  final num? cancelById;
  final String? cancelBy;
  final String? notes;
  final String? cancelDate;
  final String? modifyById;
  final String? modifyByName;
  final String? lastModifiedDate;
  final num? modifyCount;
  final dynamic updateFlag;

  ItemUnitInfo({
    this.code,
    this.unitId,
    this.unitName,
    this.unitCode,
    this.manualCode,
    this.barcode,
    this.gtin,
    this.weight,
    this.value,
    this.factor,
    this.taxRatio,
    this.maxLimit,
    this.minLimit,
    this.price,
    this.defaultCost,
    this.vat,
    this.priceTax,
    this.standerCost,
    this.standerCostTax,
    this.supplierId,
    this.colorId,
    this.color,
    this.itemId,
    this.itemCode,
    this.itemGroupId,
    this.itemGroupGuid,
    this.qty,
    this.wa,
    this.itemPlace,
    this.description,
    this.howToUse,
    this.specifications,
    this.opinions,
    this.modelType,
    this.model,
    this.itemImages,
    this.itemInStorageDetails,
    this.itemsSpare,
    this.dealingExpiryDate,
    this.isTobago,
    this.tobagoVat,
    this.tobagoVatAmount,
    this.id,
    this.no,
    this.guid,
    this.nameAr,
    this.nameEn,
    this.branchId,
    this.branchName,
    this.companyId,
    this.companyName,
    this.docRefGuid,
    this.isActive,
    this.createdDate,
    this.createdBy,
    this.isUpdated,
    this.lastUpdatedBy,
    this.lastUpdatedDate,
    this.updatedCount,
    this.isCanceled,
    this.cancelById,
    this.cancelBy,
    this.notes,
    this.cancelDate,
    this.modifyById,
    this.modifyByName,
    this.lastModifiedDate,
    this.modifyCount,
    this.updateFlag,
  });

  factory ItemUnitInfo.fromJson(Map<String, dynamic> json) {
    return ItemUnitInfo(
      code: json['Code'],
      unitId: json['UnitId'],
      unitName: json['UnitName'],
      unitCode: json['UnitCode'],
      manualCode: json['ManualCode'],
      barcode: json['Barcode'],
      gtin: json['Gtin'],
      weight: json['Weight'],
      value: json['Value'],
      factor: json['Factor'],
      taxRatio: json['TaxRatio'],
      maxLimit: json['MaxLimit'],
      minLimit: json['MinLimit'],
      price: (json['Price'] as num?)?.toDouble(),
      defaultCost: (json['DefaultCost'] as num?)?.toDouble(),
      vat: (json['Vat'] as num?)?.toDouble(),
      priceTax: json['PriceTax'],
      standerCost: json['StanderCost'],
      standerCostTax: json['StanderCostTax'],
      supplierId: json['SupplierId'],
      colorId: json['ColorId'],
      color: json['Color'],
      itemId: json['ItemId'],
      itemCode: json['ItemCode'],
      itemGroupId: json['ItemGroupId'],
      itemGroupGuid: json['ItemGroupGuid'],
      qty: (json['Qty'] as num?)?.toDouble(),
      wa: (json['WA'] as num?)?.toDouble(),
      itemPlace: json['ItemPlace'],
      description: json['Description'],
      howToUse: json['HowToUse'],
      specifications: json['Specifications'],
      opinions: json['Opinions'],
      modelType: json['ModelType'],
      model: json['Model'],
      itemImages: json['ItemImages'],
      itemInStorageDetails: json['ItemInStorageDetails'],
      itemsSpare: json['ItemsSpare'],
      dealingExpiryDate: json['DealingExpiryDate'],
      isTobago: json['IsTobago'],
      tobagoVat: json['TobagoVat'],
      tobagoVatAmount: json['TobagoVatAmount'],
      id: json['Id'],
      no: json['No'],
      guid: json['Guid'],
      nameAr: json['NameAr'],
      nameEn: json['NameEn'],
      branchId: json['BranchId'],
      branchName: json['BranchName'],
      companyId: json['CompanyId'],
      companyName: json['CompanyName'],
      docRefGuid: json['DocRefGuid'],
      isActive: json['IsActive'],
      createdDate: json['CreatedDate'],
      createdBy: json['CreatedBy'],
      isUpdated: json['IsUpdated'],
      lastUpdatedBy: json['LastUpdatedBy'],
      lastUpdatedDate: json['LastUpdatedDate'],
      updatedCount: json['UpdatedCount'],
      isCanceled: json['IsCanceled'],
      cancelById: json['CancelById'],
      cancelBy: json['CancelBy'],
      notes: json['Notes'],
      cancelDate: json['CancelDate'],
      modifyById: json['ModifyById'],
      modifyByName: json['ModifyByName'],
      lastModifiedDate: json['LastModifiedDate'],
      modifyCount: json['ModifyCount'],
      updateFlag: json['updateFlag'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Code': code,
      'UnitId': unitId,
      'UnitName': unitName,
      'UnitCode': unitCode,
      'ManualCode': manualCode,
      'Barcode': barcode,
      'Gtin': gtin,
      'Weight': weight,
      'Value': value,
      'Factor': factor,
      'TaxRatio': taxRatio,
      'MaxLimit': maxLimit,
      'MinLimit': minLimit,
      'Price': price,
      'DefaultCost': defaultCost,
      'Vat': vat,
      'PriceTax': priceTax,
      'StanderCost': standerCost,
      'StanderCostTax': standerCostTax,
      'SupplierId': supplierId,
      'ColorId': colorId,
      'Color': color,
      'ItemId': itemId,
      'ItemCode': itemCode,
      'ItemGroupId': itemGroupId,
      'ItemGroupGuid': itemGroupGuid,
      'Qty': qty,
      'WA': wa,
      'ItemPlace': itemPlace,
      'Description': description,
      'HowToUse': howToUse,
      'Specifications': specifications,
      'Opinions': opinions,
      'ModelType': modelType,
      'Model': model,
      'ItemImages': itemImages,
      'ItemInStorageDetails': itemInStorageDetails,
      'ItemsSpare': itemsSpare,
      'DealingExpiryDate': dealingExpiryDate,
      'IsTobago': isTobago,
      'TobagoVat': tobagoVat,
      'TobagoVatAmount': tobagoVatAmount,
      'Id': id,
      'No': no,
      'Guid': guid,
      'NameAr': nameAr,
      'NameEn': nameEn,
      'BranchId': branchId,
      'BranchName': branchName,
      'CompanyId': companyId,
      'CompanyName': companyName,
      'DocRefGuid': docRefGuid,
      'IsActive': isActive,
      'CreatedDate': createdDate,
      'CreatedBy': createdBy,
      'IsUpdated': isUpdated,
      'LastUpdatedBy': lastUpdatedBy,
      'LastUpdatedDate': lastUpdatedDate,
      'UpdatedCount': updatedCount,
      'IsCanceled': isCanceled,
      'CancelById': cancelById,
      'CancelBy': cancelBy,
      'Notes': notes,
      'CancelDate': cancelDate,
      'ModifyById': modifyById,
      'ModifyByName': modifyByName,
      'LastModifiedDate': lastModifiedDate,
      'ModifyCount': modifyCount,
      'updateFlag': updateFlag,
    };
  }
}

class Freeitems {
  num? freeItemId;
  num? itemId;
  num? uniteId;
  num? productId;
  num? itemUniteId;
  String? barcode;
  String? itemUniteName;
  String? unitName;
  num? freeItemQuantity;
  num? itemOfferDetailsId;
  dynamic patchCode;
  String? expirationDate;
  num? id;
  num? no;
  String? guid;
  dynamic nameAr;
  dynamic nameEn;
  num? branchId;
  dynamic branchName;
  num? companyId;
  dynamic companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic createdBy;
  bool? isUpdated;
  dynamic lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic cancelBy;
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic  updateFlag;

  Freeitems(
      {this.freeItemId,
        this.itemId,
        this.uniteId,
        this.productId,
        this.itemUniteId,
        this.barcode,
        this.itemUniteName,
        this.unitName,
        this.freeItemQuantity,
        this.itemOfferDetailsId,
        this.patchCode,
        this.expirationDate,
        this.id,
        this.no,
        this.guid,
        this.nameAr,
        this.nameEn,
        this.branchId,
        this.branchName,
        this.companyId,
        this.companyName,
        this.docRefGuid,
        this.isActive,
        this.createdDate,
        this.createdBy,
        this.isUpdated,
        this.lastUpdatedBy,
        this.lastUpdatedDate,
        this.updatedCount,
        this.isCanceled,
        this.cancelById,
        this.cancelBy,
        this.notes,
        this.cancelDate,
        this.modifyById,
        this.modifyByName,
        this.lastModifiedDate,
        this.modifyCount,
        this.updateFlag});

  Freeitems.fromJson(Map<String, dynamic> json) {
    freeItemId = json['FreeItemId'];
    itemId = json['ItemId'];
    uniteId = json['UniteId'];
    productId = json['ProductId'];
    itemUniteId = json['ItemUniteId'];
    barcode = json['Barcode'];
    itemUniteName = json['ItemUniteName'];
    unitName = json['UnitName'];
    freeItemQuantity = json['FreeItemQuantity'];
    itemOfferDetailsId = json['ItemOfferDetailsId'];
    patchCode = json['PatchCode'];
    expirationDate = json['ExpirationDate'];
    id = json['Id'];
    no = json['No'];
    guid = json['Guid'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    companyId = json['CompanyId'];
    companyName = json['CompanyName'];
    docRefGuid = json['DocRefGuid'];
    isActive = json['IsActive'];
    createdDate = json['CreatedDate'];
    createdBy = json['CreatedBy'];
    isUpdated = json['IsUpdated'];
    lastUpdatedBy = json['LastUpdatedBy'];
    lastUpdatedDate = json['LastUpdatedDate'];
    updatedCount = json['UpdatedCount'];
    isCanceled = json['IsCanceled'];
    cancelById = json['CancelById'];
    cancelBy = json['CancelBy'];
    notes = json['Notes'];
    cancelDate = json['CancelDate'];
    modifyById = json['ModifyById'];
    modifyByName = json['ModifyByName'];
    lastModifiedDate = json['LastModifiedDate'];
    modifyCount = json['ModifyCount'];
    updateFlag = json['updateFlag'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['FreeItemId'] = this.freeItemId;
    data['ItemId'] = this.itemId;
    data['UniteId'] = this.uniteId;
    data['ProductId'] = this.productId;
    data['ItemUniteId'] = this.itemUniteId;
    data['Barcode'] = this.barcode;
    data['ItemUniteName'] = this.itemUniteName;
    data['UnitName'] = this.unitName;
    data['FreeItemQuantity'] = this.freeItemQuantity;
    data['ItemOfferDetailsId'] = this.itemOfferDetailsId;
    data['PatchCode'] = this.patchCode;
    data['ExpirationDate'] = this.expirationDate;
    data['Id'] = this.id;
    data['No'] = this.no;
    data['Guid'] = this.guid;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    data['CompanyId'] = this.companyId;
    data['CompanyName'] = this.companyName;
    data['DocRefGuid'] = this.docRefGuid;
    data['IsActive'] = this.isActive;
    data['CreatedDate'] = this.createdDate;
    data['CreatedBy'] = this.createdBy;
    data['IsUpdated'] = this.isUpdated;
    data['LastUpdatedBy'] = this.lastUpdatedBy;
    data['LastUpdatedDate'] = this.lastUpdatedDate;
    data['UpdatedCount'] = this.updatedCount;
    data['IsCanceled'] = this.isCanceled;
    data['CancelById'] = this.cancelById;
    data['CancelBy'] = this.cancelBy;
    data['Notes'] = this.notes;
    data['CancelDate'] = this.cancelDate;
    data['ModifyById'] = this.modifyById;
    data['ModifyByName'] = this.modifyByName;
    data['LastModifiedDate'] = this.lastModifiedDate;
    data['ModifyCount'] = this.modifyCount;
    data['updateFlag'] = this.updateFlag;
    return data;
  }
}