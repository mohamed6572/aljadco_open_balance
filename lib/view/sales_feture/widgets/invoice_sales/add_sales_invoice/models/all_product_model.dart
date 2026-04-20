class AllProductModel {
  bool? isSuccess;
  num? statusCode;
  dynamic? message;
  Obj? obj;
  dynamic? errorMessage;

  AllProductModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  AllProductModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new Obj.fromJson(json['Obj']) : null;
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

class Obj {
  num? totalCount;
  List<PagedResult>? pagedResult;

  Obj({this.totalCount, this.pagedResult});

  Obj.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'];
    if (json['PagedResult'] != null) {
      pagedResult = <PagedResult>[];
      json['PagedResult'].forEach((v) {
        pagedResult!.add(new PagedResult.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['TotalCount'] = this.totalCount;
    if (this.pagedResult != null) {
      data['PagedResult'] = this.pagedResult!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class PagedResult {
  String? code;
  String? groupGuid;
  String? itemGroupGuid;
  String? itemGroupCode;
  num? itemGroupId;
  num? type;
  bool? notTaxable;
  bool? notDiscountable;
  bool? expiryDateRequired;
  num? maxLimit;
  num? minLimit;
  String? category;
  String? cardImage;
  num? tBL007ID;
  num? smallestUnit;
  num? totalInQty;
  num? totalOutQty;
  num? balance;
  num? vat;
  List<AllProductsItemUnits>? itemUnits;
  dynamic? choseUnite;
  num? lessQuantity;
  num? orderLimit;
  num? greatestQuantity;
  num? discountTax;
  num? serialNo;
  num? typeOfProfit;
  num? profitRate;
  num? valueOfProfit;
  dynamic? productCompany;
  dynamic? productDescription;
  dynamic? descriptionNotes;
  dynamic? modelType;
  dynamic? model;
  bool? isModelRepeated;
  bool? isModelTypeRepeated;
  num? supplierId;
  dynamic? supplierName;
  dynamic? homeCountry;
  dynamic? customsCode;
  dynamic? cartonSize;
  num? colorId;
  dynamic? color;
  bool? dealingExpiryDate;
  dynamic? imeges;
  num? itemPlace;
  String? description;
  String? howToUse;
  String? specifications;
  String? opinions;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  String? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  PagedResult(
      {this.code,
        this.groupGuid,
        this.itemGroupGuid,
        this.itemGroupCode,
        this.itemGroupId,
        this.type,
        this.notTaxable,
        this.notDiscountable,
        this.expiryDateRequired,
        this.maxLimit,
        this.minLimit,
        this.category,
        this.cardImage,
        this.tBL007ID,
        this.smallestUnit,
        this.totalInQty,
        this.totalOutQty,
        this.balance,
        this.vat,
        this.itemUnits,
        this.choseUnite,
        this.lessQuantity,
        this.orderLimit,
        this.greatestQuantity,
        this.discountTax,
        this.serialNo,
        this.typeOfProfit,
        this.profitRate,
        this.valueOfProfit,
        this.productCompany,
        this.productDescription,
        this.descriptionNotes,
        this.modelType,
        this.model,
        this.isModelRepeated,
        this.isModelTypeRepeated,
        this.supplierId,
        this.supplierName,
        this.homeCountry,
        this.customsCode,
        this.cartonSize,
        this.colorId,
        this.color,
        this.dealingExpiryDate,
        this.imeges,
        this.itemPlace,
        this.description,
        this.howToUse,
        this.specifications,
        this.opinions,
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

  PagedResult.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    groupGuid = json['GroupGuid'];
    itemGroupGuid = json['ItemGroupGuid'];
    itemGroupCode = json['ItemGroupCode'];
    itemGroupId = json['ItemGroupId'];
    type = json['Type'];
    notTaxable = json['NotTaxable'];
    notDiscountable = json['NotDiscountable'];
    expiryDateRequired = json['ExpiryDateRequired'];
    maxLimit = json['MaxLimit'];
    minLimit = json['MinLimit'];
    category = json['Category'];
    cardImage = json['CardImage'];
    tBL007ID = json['TBL007ID'];
    smallestUnit = json['SmallestUnit'];
    totalInQty = json['TotalInQty'];
    totalOutQty = json['TotalOutQty'];
    balance = json['Balance'];
    vat = json['Vat'];
    if (json['ItemUnits'] != null) {
      itemUnits = <AllProductsItemUnits>[];
      json['ItemUnits'].forEach((v) {
        itemUnits!.add(new AllProductsItemUnits.fromJson(v));
      });
    }
    choseUnite = json['ChoseUnite'];
    lessQuantity = json['LessQuantity'];
    orderLimit = json['OrderLimit'];
    greatestQuantity = json['greatestQuantity'];
    discountTax = json['DiscountTax'];
    serialNo = json['SerialNo'];
    typeOfProfit = json['TypeOfProfit'];
    profitRate = json['ProfitRate'];
    valueOfProfit = json['valueOfProfit'];
    productCompany = json['ProductCompany'];
    productDescription = json['ProductDescription'];
    descriptionNotes = json['DescriptionNotes'];
    modelType = json['ModelType'];
    model = json['Model'];
    isModelRepeated = json['IsModelRepeated'];
    isModelTypeRepeated = json['IsModelTypeRepeated'];
    supplierId = json['SupplierId'];
    supplierName = json['SupplierName'];
    homeCountry = json['HomeCountry'];
    customsCode = json['CustomsCode'];
    cartonSize = json['CartonSize'];
    colorId = json['ColorId'];
    color = json['Color'];
    dealingExpiryDate = json['DealingExpiryDate'];
    imeges = json['Imeges'];
    itemPlace = json['ItemPlace'];
    description = json['Description'];
    howToUse = json['HowToUse'];
    specifications = json['Specifications'];
    opinions = json['Opinions'];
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
    data['Code'] = this.code;
    data['GroupGuid'] = this.groupGuid;
    data['ItemGroupGuid'] = this.itemGroupGuid;
    data['ItemGroupCode'] = this.itemGroupCode;
    data['ItemGroupId'] = this.itemGroupId;
    data['Type'] = this.type;
    data['NotTaxable'] = this.notTaxable;
    data['NotDiscountable'] = this.notDiscountable;
    data['ExpiryDateRequired'] = this.expiryDateRequired;
    data['MaxLimit'] = this.maxLimit;
    data['MinLimit'] = this.minLimit;
    data['Category'] = this.category;
    data['CardImage'] = this.cardImage;
    data['TBL007ID'] = this.tBL007ID;
    data['SmallestUnit'] = this.smallestUnit;
    data['TotalInQty'] = this.totalInQty;
    data['TotalOutQty'] = this.totalOutQty;
    data['Balance'] = this.balance;
    data['Vat'] = this.vat;
    if (this.itemUnits != null) {
      data['ItemUnits'] = this.itemUnits!.map((v) => v.toJson()).toList();
    }
    data['ChoseUnite'] = this.choseUnite;
    data['LessQuantity'] = this.lessQuantity;
    data['OrderLimit'] = this.orderLimit;
    data['greatestQuantity'] = this.greatestQuantity;
    data['DiscountTax'] = this.discountTax;
    data['SerialNo'] = this.serialNo;
    data['TypeOfProfit'] = this.typeOfProfit;
    data['ProfitRate'] = this.profitRate;
    data['valueOfProfit'] = this.valueOfProfit;
    data['ProductCompany'] = this.productCompany;
    data['ProductDescription'] = this.productDescription;
    data['DescriptionNotes'] = this.descriptionNotes;
    data['ModelType'] = this.modelType;
    data['Model'] = this.model;
    data['IsModelRepeated'] = this.isModelRepeated;
    data['IsModelTypeRepeated'] = this.isModelTypeRepeated;
    data['SupplierId'] = this.supplierId;
    data['SupplierName'] = this.supplierName;
    data['HomeCountry'] = this.homeCountry;
    data['CustomsCode'] = this.customsCode;
    data['CartonSize'] = this.cartonSize;
    data['ColorId'] = this.colorId;
    data['Color'] = this.color;
    data['DealingExpiryDate'] = this.dealingExpiryDate;
    data['Imeges'] = this.imeges;
    data['ItemPlace'] = this.itemPlace;
    data['Description'] = this.description;
    data['HowToUse'] = this.howToUse;
    data['Specifications'] = this.specifications;
    data['Opinions'] = this.opinions;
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

class AllProductsItemUnits {
  String? code;
  num? unitId;
  num? invoiceId;
  num? productId;
  String? unitName;
  dynamic? unitCode;
  String? manualCode;
  String? barcode;
  String? gtin;
  num? weight;
  num? value;
  num? factor;
  num? taxRatio;
  num? maxLimit;
  num? minLimit;
  num? price;
  num? defaultCost;
  num? vat;
  num? priceTax;
  num? standerCost;
  num? standerCostTax;
  num? supplierId;
  num? colorId;
  dynamic? color;
  num? itemId;
  dynamic? itemCode;
  num? itemGroupId;
  String? itemGroupGuid;
  num? qty;
  num? wA;
  num? itemPlace;
  dynamic? description;
  dynamic? howToUse;
  dynamic? specifications;
  dynamic? opinions;
  dynamic? modelType;
  dynamic? model;
  dynamic? itemImages;
  dynamic? itemInStorageDetails;
  dynamic? itemsSpare;
  bool? dealingExpiryDate;

   String? productCode;
   String? productBarcode;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;
  bool? ifCoupon;
  num? quantity;
  num? totalPrice;
  num? totalPriceAfterVat;
  num? totalPriceAfterDiscount;
  num? discount;
  num? vatAmount;
  num? totalDisc;
  String? patchCode;
  String? expirationDate;
  num? count;
  num? originalQuantity;
  num? spentQuantity;
  num? remainingQuantity;
  num? couponItemId;
  num? spendStoreType;

  AllProductsItemUnits(
      {this.code,
        this.unitId,
        this.unitName,
        this.productBarcode,
        this.unitCode,
        this.invoiceId,
        this.manualCode,
        this.barcode,
        this.gtin,
        this.weight,
        this.value,
        this.factor,
        this.taxRatio,
        this.spendStoreType,
        this.maxLimit,
        this.ifCoupon=false,
        this.minLimit,
        this.price,
        this.defaultCost,
        this.vat,
        this.productId,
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
        this.wA,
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
      this.productCode,
        this.originalQuantity,
        this.spentQuantity,
        this.discount,
        this.totalPrice,
        this.totalPriceAfterVat,
        this.quantity,
        this.vatAmount,
        this.totalDisc,
        this.remainingQuantity,
        this.count,
        this.couponItemId,
        this.expirationDate,
        this.patchCode,
        this.totalPriceAfterDiscount


      });

  AllProductsItemUnits.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    unitId = json['UnitId'];
    invoiceId = json['InvoiceId'];
    unitName = json['UnitName'];
    spendStoreType = json['SpendStoreType'];

    productCode= json['ProductCode'] ;

    productBarcode= json['ProductBarcode'] ;
    unitCode = json['UnitCode'];
    manualCode = json['ManualCode'];
    barcode = json['Barcode'];
    gtin = json['Gtin'];
    weight = json['Weight'];
    value = json['Value'];
    productId = json['ProductId'];
    factor = json['Factor'];
    taxRatio = json['TaxRatio'];
    maxLimit = json['MaxLimit'];
    minLimit = json['MinLimit'];
    price = json['Price'];
    defaultCost = json['DefaultCost'];
    vat = json['Vat'];
    priceTax = json['PriceTax'];
    standerCost = json['StanderCost'];
    standerCostTax = json['StanderCostTax'];
    supplierId = json['SupplierId'];
    colorId = json['ColorId'];
    color = json['Color'];
    itemId = json['ItemId'];
    itemCode = json['ItemCode'];
    itemGroupId = json['ItemGroupId'];
    itemGroupGuid = json['ItemGroupGuid'];
    qty = json['Qty'];
    wA = json['WA'];
    itemPlace = json['ItemPlace'];
    description = json['Description'];
    howToUse = json['HowToUse'];
    specifications = json['Specifications'];
    opinions = json['Opinions'];
    modelType = json['ModelType'];
    model = json['Model'];
    itemImages = json['ItemImages'];
    itemInStorageDetails = json['ItemInStorageDetails'];
    itemsSpare = json['ItemsSpare'];
    dealingExpiryDate = json['DealingExpiryDate'];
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
    quantity = json['Quantity'] ;
    totalPrice = json['TotalPrice'] ;
    totalPriceAfterVat = json['TotalPriceAfterVat'] ;
    totalPriceAfterDiscount = json['TotalPriceAfterDiscount'] ;
    discount = json['Discount'] ;
    vatAmount = json['VatAmount'] ;
    totalDisc = json['TotalDisc'] ;
    patchCode = json['PatchCode'];
    expirationDate = json['ExpirationDate'];
    count = json['Count'] ;
    originalQuantity = json['OriginalQuantity'] ;
    spentQuantity = json['SpentQuantity'] ;
    remainingQuantity = json['RemainingQuantity'] ;
    couponItemId = json['CouponItemId'];
  }

  Map<String, dynamic> toJson() {
    return {
      if (code != null) 'Code': code,
      if (spendStoreType != null) 'SpendStoreType': spendStoreType,
      if (unitId != null) 'UnitId': unitId,
      if (unitName != null) 'UnitName': unitName,
      if (unitCode != null) 'UnitCode': unitCode,
      if (manualCode != null) 'ManualCode': manualCode,
      if (barcode != null) 'Barcode': barcode,
      if (gtin != null) 'Gtin': gtin,
      if (invoiceId != null) 'InvoiceId': invoiceId,
      if (productId != null) 'ProductId': productId,
      if (weight != null) 'Weight': weight,
      if (value != null) 'Value': value,
      if (factor != null) 'Factor': factor,
      if (taxRatio != null) 'TaxRatio': taxRatio,
      if (maxLimit != null) 'MaxLimit': maxLimit,
      if (minLimit != null) 'MinLimit': minLimit,
      if (price != null) 'Price': price,
      if (defaultCost != null) 'DefaultCost': defaultCost,
      if (vat != null) 'Vat': vat,
      if (priceTax != null) 'PriceTax': priceTax,
      if (standerCost != null) 'StanderCost': standerCost,
      if (standerCostTax != null) 'StanderCostTax': standerCostTax,
      if (supplierId != null) 'SupplierId': supplierId,
      if (colorId != null) 'ColorId': colorId,
      if (color != null) 'Color': color,
      if (itemId != null) 'ItemId': itemId,
      if (itemCode != null) 'ItemCode': itemCode,
      if (itemGroupId != null) 'ItemGroupId': itemGroupId,
      if (itemGroupGuid != null) 'ItemGroupGuid': itemGroupGuid,
      if (qty != null) 'Qty': qty,
      if (wA != null) 'WA': wA,
      if (itemPlace != null) 'ItemPlace': itemPlace,
      if (description != null) 'Description': description,
      if (howToUse != null) 'HowToUse': howToUse,
      if (specifications != null) 'Specifications': specifications,
      if (opinions != null) 'Opinions': opinions,
      if (modelType != null) 'ModelType': modelType,
      if (model != null) 'Model': model,
      if (itemImages != null) 'ItemImages': itemImages,
      if (itemInStorageDetails != null) 'ItemInStorageDetails': itemInStorageDetails,
      if (itemsSpare != null) 'ItemsSpare': itemsSpare,
      if (dealingExpiryDate != null) 'DealingExpiryDate': dealingExpiryDate,
      if (id != null) 'Id': id,
      if (no != null) 'No': no,
      if (guid != null) 'Guid': guid,
      if (nameAr != null) 'NameAr': nameAr,
      if (nameEn != null) 'NameEn': nameEn,
      if (branchId != null) 'BranchId': branchId,
      if (branchName != null) 'BranchName': branchName,
      if (companyId != null) 'CompanyId': companyId,
      if (companyName != null) 'CompanyName': companyName,
      if (docRefGuid != null) 'DocRefGuid': docRefGuid,
      if (isActive != null) 'IsActive': isActive,
      if (createdDate != null) 'CreatedDate': createdDate,
      if (createdBy != null) 'CreatedBy': createdBy,
      if (isUpdated != null) 'IsUpdated': isUpdated,
      if (lastUpdatedBy != null) 'LastUpdatedBy': lastUpdatedBy,
      if (lastUpdatedDate != null) 'LastUpdatedDate': lastUpdatedDate,
      if (updatedCount != null) 'UpdatedCount': updatedCount,
      if (isCanceled != null) 'IsCanceled': isCanceled,
      if (cancelById != null) 'CancelById': cancelById,
      if (cancelBy != null) 'CancelBy': cancelBy,
      if (notes != null) 'Notes': notes,
      if (cancelDate != null) 'CancelDate': cancelDate,
      if (modifyById != null) 'ModifyById': modifyById,
      if (modifyByName != null) 'ModifyByName': modifyByName,
      if (lastModifiedDate != null) 'LastModifiedDate': lastModifiedDate,
      if (productCode != null) 'ProductCode': productCode,
      if (productBarcode != null) 'ProductBarcode': productBarcode,
      if (modifyCount != null) 'ModifyCount': modifyCount,
      if (updateFlag != null) 'updateFlag': updateFlag,
      if (quantity != null) 'Quantity': quantity,
      if (totalPrice != null) 'TotalPrice': totalPrice,
      if (totalPriceAfterVat != null) 'TotalPriceAfterVat': totalPriceAfterVat,
      if (totalPriceAfterDiscount != null) 'TotalPriceAfterDiscount': totalPriceAfterDiscount,
      if (discount != null) 'Discount': discount,
      if (vatAmount != null) 'VatAmount': vatAmount,
      if (totalDisc != null) 'TotalDisc': totalDisc,
      if (patchCode != null) 'PatchCode': patchCode,
      if (expirationDate != null) 'ExpirationDate': expirationDate,
      if (count != null) 'Count': count,
      if (originalQuantity != null) 'OriginalQuantity': originalQuantity,
      if (spentQuantity != null) 'SpentQuantity': spentQuantity,
      if (remainingQuantity != null) 'RemainingQuantity': remainingQuantity,
      if (couponItemId != null) 'CouponItemId': couponItemId,

    };
  }
}
class AllProductStatmentModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  List<ObjStateMentModel>? obj;
  dynamic errorMessage;

  AllProductStatmentModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  AllProductStatmentModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      obj = <ObjStateMentModel>[];
      json['Obj'].forEach((v) {
        obj!.add(new ObjStateMentModel.fromJson(v));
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

class ObjStateMentModel {
  String? code;
  num? unitId;
  String? unitName;
  dynamic unitCode;
  String? manualCode;
  String? barcode;
  String? gtin;
  num? weight;
  num? value;
  num? factor;
  num? taxRatio;
  num? maxLimit;
  num? minLimit;
  num? price;
  num? defaultCost;
  num? vat;
  num? priceTax;
  num? standerCost;
  num? standerCostTax;
  num? supplierId;
  num? colorId;
  dynamic color;
  num? itemId;
  String? itemCode;
  num? itemGroupId;
  String? itemGroupGuid;
  num? qty;
  num? wA;
  num? itemPlace;
  String? description;
  String? howToUse;
  String? specifications;
  String? opinions;
  String? modelType;
  String? model;
  dynamic itemImages;
  dynamic itemInStorageDetails;
  dynamic itemsSpare;
  bool? dealingExpiryDate;
  bool? isTobago;
  num? tobagoVat;
  num? tobagoVatAmount;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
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
  dynamic updateFlag;

  ObjStateMentModel(
      {this.code,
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
        this.wA,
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
        this.updateFlag});

  ObjStateMentModel.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    unitId = json['UnitId'];
    unitName = json['UnitName'];
    unitCode = json['UnitCode'];
    manualCode = json['ManualCode'];
    barcode = json['Barcode'];
    gtin = json['Gtin'];
    weight = json['Weight'];
    value = json['Value'];
    factor = json['Factor'];
    taxRatio = json['TaxRatio'];
    maxLimit = json['MaxLimit'];
    minLimit = json['MinLimit'];
    price = json['Price'];
    defaultCost = json['DefaultCost'];
    vat = json['Vat'];
    priceTax = json['PriceTax'];
    standerCost = json['StanderCost'];
    standerCostTax = json['StanderCostTax'];
    supplierId = json['SupplierId'];
    colorId = json['ColorId'];
    color = json['Color'];
    itemId = json['ItemId'];
    itemCode = json['ItemCode'];
    itemGroupId = json['ItemGroupId'];
    itemGroupGuid = json['ItemGroupGuid'];
    qty = json['Qty'];
    wA = json['WA'];
    itemPlace = json['ItemPlace'];
    description = json['Description'];
    howToUse = json['HowToUse'];
    specifications = json['Specifications'];
    opinions = json['Opinions'];
    modelType = json['ModelType'];
    model = json['Model'];
    itemImages = json['ItemImages'];
    itemInStorageDetails = json['ItemInStorageDetails'];
    itemsSpare = json['ItemsSpare'];
    dealingExpiryDate = json['DealingExpiryDate'];
    isTobago = json['IsTobago'];
    tobagoVat = json['TobagoVat'];
    tobagoVatAmount = json['TobagoVatAmount'];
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
    data['Code'] = this.code;
    data['UnitId'] = this.unitId;
    data['UnitName'] = this.unitName;
    data['UnitCode'] = this.unitCode;
    data['ManualCode'] = this.manualCode;
    data['Barcode'] = this.barcode;
    data['Gtin'] = this.gtin;
    data['Weight'] = this.weight;
    data['Value'] = this.value;
    data['Factor'] = this.factor;
    data['TaxRatio'] = this.taxRatio;
    data['MaxLimit'] = this.maxLimit;
    data['MinLimit'] = this.minLimit;
    data['Price'] = this.price;
    data['DefaultCost'] = this.defaultCost;
    data['Vat'] = this.vat;
    data['PriceTax'] = this.priceTax;
    data['StanderCost'] = this.standerCost;
    data['StanderCostTax'] = this.standerCostTax;
    data['SupplierId'] = this.supplierId;
    data['ColorId'] = this.colorId;
    data['Color'] = this.color;
    data['ItemId'] = this.itemId;
    data['ItemCode'] = this.itemCode;
    data['ItemGroupId'] = this.itemGroupId;
    data['ItemGroupGuid'] = this.itemGroupGuid;
    data['Qty'] = this.qty;
    data['WA'] = this.wA;
    data['ItemPlace'] = this.itemPlace;
    data['Description'] = this.description;
    data['HowToUse'] = this.howToUse;
    data['Specifications'] = this.specifications;
    data['Opinions'] = this.opinions;
    data['ModelType'] = this.modelType;
    data['Model'] = this.model;
    data['ItemImages'] = this.itemImages;
    data['ItemInStorageDetails'] = this.itemInStorageDetails;
    data['ItemsSpare'] = this.itemsSpare;
    data['DealingExpiryDate'] = this.dealingExpiryDate;
    data['IsTobago'] = this.isTobago;
    data['TobagoVat'] = this.tobagoVat;
    data['TobagoVatAmount'] = this.tobagoVatAmount;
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
