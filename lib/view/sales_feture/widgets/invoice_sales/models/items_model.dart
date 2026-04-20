class ItemsModel {
  bool? isSuccess;
  num? statusCode;
  dynamic? message;
  ItemsObj? obj;
  dynamic? errorMessage;

  ItemsModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ItemsModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ItemsObj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;
    if (this.obj != dynamic) {
      data['Obj'] = this.obj!.toJson();
    }
    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}

class ItemsObj {

  //List<ItemsUnitsModel>? itemUnits;
  List<ItemGroups>? itemGroups;




  ItemsObj({
    //this.itemUnits
   // ,
  this.itemGroups});

  ItemsObj.fromJson(Map<String, dynamic> json) {
    if (json['ItemGroups'] != null) {
      print('item groups not null');
      itemGroups = <ItemGroups>[];
      json['ItemGroups'].forEach((v) {
        print('item groups ');
        itemGroups!.add(new ItemGroups.fromJson(v));
      });
    }
    // if (json['ItemUnits'] != dynamic) {
    //   itemUnits = <ItemsUnitsModel>[];
    //   json['ItemUnits'].forEach((v) {
    //     itemUnits!.add(new ItemsUnitsModel.fromJson(v));
    //   });
    // }


  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.itemGroups != dynamic) {
      data['ItemGroups'] = this.itemGroups!.map((v) => v.toJson()).toList();
    }
    // if (this.itemUnits != dynamic) {
    //   data['ItemUnits'] = this.itemUnits!.map((v) => v.toJson()).toList();
    // }

    return data;
  }
}

class ItemsUnits {
  String? code;
  num? unitId;
  String? unitName;
  String? unitCode;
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
  List<ItemImagesModel>? itemImages;

  dynamic? itemInStorageDetails;
  dynamic? itemsSpare;
  bool? dealingExpiryDate;
  bool? HasBonus;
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

  ItemsUnits(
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
        this.HasBonus,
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
        this.updateFlag});

  ItemsUnits.fromJson(Map<String, dynamic> json) {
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
    HasBonus = json['HasBonus'];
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
    if (json['ItemImages'] != null) {
      itemImages = <ItemImagesModel>[];
      json['ItemImages'].forEach((v) {
        itemImages!.add(new ItemImagesModel.fromJson(v));
      });
    }    itemInStorageDetails = json['ItemInStorageDetails'];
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
    data['HasBonus'] = this.HasBonus;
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
    if (this.itemImages != null) {
      data['ItemImages'] = this.itemImages!.map((v) => v.toJson()).toList();
    }    data['ItemInStorageDetails'] = this.itemInStorageDetails;
    data['ItemsSpare'] = this.itemsSpare;
    data['DealingExpiryDate'] = this.dealingExpiryDate;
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

class ItemGroups {
  num? level;
  String? code;
  dynamic? parentCode;
  num? parentId;
  dynamic? itemGroupImage;
  bool? isParent;
  num? tbl006ID;
  num? discRate;
  bool? isNegativeSelling;
  num? type;
  List<Item>? item;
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
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  ItemGroups(
      {this.level,
        this.code,
        this.parentCode,
        this.parentId,
        this.itemGroupImage,
        this.isParent,
        this.tbl006ID,
        this.discRate,
        this.isNegativeSelling,
        this.type,
        this.item,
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

  ItemGroups.fromJson(Map<String, dynamic> json) {
    level = json['Level'];
    code = json['Code'];
    parentCode = json['ParentCode'];
    parentId = json['ParentId'];
    itemGroupImage = json['ItemGroupImage'];
    isParent = json['IsParent'];
    tbl006ID = json['Tbl006ID'];
    discRate = json['DiscRate'];
    isNegativeSelling = json['IsNegativeSelling'];
    type = json['Type'];
    if (json['Item'] != null) {
      print('item not null');
      item = <Item>[];
      json['Item'].forEach((v) {
        print('item');
        item!.add(new Item.fromJson(v));
      });
    }else {
      item = []; // Initialize as an empty list if 'Item' is null
    }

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
    data['Level'] = this.level;
    data['Code'] = this.code;
    data['ParentCode'] = this.parentCode;
    data['ParentId'] = this.parentId;
    data['ItemGroupImage'] = this.itemGroupImage;
    data['IsParent'] = this.isParent;
    data['Tbl006ID'] = this.tbl006ID;
    data['DiscRate'] = this.discRate;
    data['IsNegativeSelling'] = this.isNegativeSelling;
    data['Type'] = this.type;
    if (this.item != dynamic) {
      data['Item'] = this.item!.map((v) => v.toJson()).toList();
    }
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

class Item {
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
  bool? HasBonus;
  List<ItemsUnits>? itemUnits;
  String? choseUnite;
  num? lessQuantity;
  num? orderLimit;
  num? greatestQuantity;
  num? discountTax;
  num? serialNo;
  num? typeOfProfit;
  num? profitRate;
  num? valueOfProfit;
  String? productCompany;
  String? productDescription;
  String? descriptionNotes;
  String? modelType;
  String? model;
  bool? isModelRepeated;
  bool? isModelTypeRepeated;
  num? supplierId;
  String? supplierName;
  String? homeCountry;
  String? customsCode;
  String? cartonSize;
  num? colorId;
  String? color;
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

  Item(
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
        this.HasBonus,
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

  Item.fromJson(Map<String, dynamic> json) {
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
    if(json['HasBonus'] != null){
      HasBonus = json['HasBonus'];}
    category = json['Category'];
    cardImage = json['CardImage'];
    tBL007ID = json['TBL007ID'];
    smallestUnit = json['SmallestUnit'];
    totalInQty = json['TotalInQty'];
    totalOutQty = json['TotalOutQty'];
    balance = json['Balance'];
    vat = json['Vat'];
    // if (json['ItemUnits'] != dynamic) {
    //   itemUnits = <ItemsUnits>[];
    //   json['ItemUnits'].forEach((v) {
    //     itemUnits!.add(new ItemsUnits.fromJson(v));
    //   });
    // }
    if (json['ItemUnits'] != null) {
      print('item units not null');
      itemUnits = <ItemsUnits>[];
      json['ItemUnits'].forEach((v) {
        print('item units');
        itemUnits!.add(ItemsUnits.fromJson(v));
      });
    }else{
      itemUnits = []; // Initialize as an empty list if 'ItemUnits' is null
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
    data['HasBonus'] = this.HasBonus;
    data['TBL007ID'] = this.tBL007ID;
    data['SmallestUnit'] = this.smallestUnit;
    data['TotalInQty'] = this.totalInQty;
    data['TotalOutQty'] = this.totalOutQty;
    data['Balance'] = this.balance;
    data['Vat'] = this.vat;
    if (this.itemUnits != dynamic) {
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
class ItemImagesModel {
  num? itemUnitId;
  String? imagePath;
  dynamic image;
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
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  ItemImagesModel(
      {this.itemUnitId,
        this.imagePath,
        this.image,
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

  ItemImagesModel.fromJson(Map<String, dynamic> json) {
    itemUnitId = json['ItemUnitId'];
    imagePath = json['ImagePath'];
    image = json['Image'];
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
    data['ItemUnitId'] = this.itemUnitId;
    data['ImagePath'] = this.imagePath;
    data['Image'] = this.image;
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
// class ItemsUnitsModel {
//   String? code;
//   String? groupGuid;
//   String? itemGroupGuid;
//   String? itemGroupCode;
//   num? itemGroupId;
//   num? type;
//   bool? notTaxable;
//   bool? notDiscountable;
//   bool? expiryDateRequired;
//   num? maxLimit;
//   num? minLimit;
//   String? category;
//   String? cardImage;
//   num? tBL007ID;
//   num? smallestUnit;
//   num? totalInQty;
//   num? totalOutQty;
//   num? balance;
//   num? vat;
//   List<ItemsUnits>? itemUnits;
//   dynamic? choseUnite;
//   num? lessQuantity;
//   num? orderLimit;
//   num? greatestQuantity;
//   num? discountTax;
//   num? serialNo;
//   num? typeOfProfit;
//   num? profitRate;
//   num? valueOfProfit;
//   String? productCompany;
//   String? productDescription;
//   String? descriptionNotes;
//   String? modelType;
//   String? model;
//   bool? isModelRepeated;
//   bool? isModelTypeRepeated;
//   num? supplierId;
//   String? supplierName;
//   String? homeCountry;
//   String? customsCode;
//   String? cartonSize;
//   num? colorId;
//   dynamic? color;
//   bool? dealingExpiryDate;
//   dynamic? imeges;
//   num? itemPlace;
//   String? description;
//   String? howToUse;
//   String? specifications;
//   String? opinions;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   String? nameEn;
//   num? branchId;
//   String? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   String? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   String? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   ItemsUnitsModel(
//       {this.code,
//         this.groupGuid,
//         this.itemGroupGuid,
//         this.itemGroupCode,
//         this.itemGroupId,
//         this.type,
//         this.notTaxable,
//         this.notDiscountable,
//         this.expiryDateRequired,
//         this.maxLimit,
//         this.minLimit,
//         this.category,
//         this.cardImage,
//         this.tBL007ID,
//         this.smallestUnit,
//         this.totalInQty,
//         this.totalOutQty,
//         this.balance,
//         this.vat,
//         this.itemUnits,
//         this.choseUnite,
//         this.lessQuantity,
//         this.orderLimit,
//         this.greatestQuantity,
//         this.discountTax,
//         this.serialNo,
//         this.typeOfProfit,
//         this.profitRate,
//         this.valueOfProfit,
//         this.productCompany,
//         this.productDescription,
//         this.descriptionNotes,
//         this.modelType,
//         this.model,
//         this.isModelRepeated,
//         this.isModelTypeRepeated,
//         this.supplierId,
//         this.supplierName,
//         this.homeCountry,
//         this.customsCode,
//         this.cartonSize,
//         this.colorId,
//         this.color,
//         this.dealingExpiryDate,
//         this.imeges,
//         this.itemPlace,
//         this.description,
//         this.howToUse,
//         this.specifications,
//         this.opinions,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   ItemsUnitsModel.fromJson(Map<String, dynamic> json) {
//     code = json['Code'];
//     groupGuid = json['GroupGuid'];
//     itemGroupGuid = json['ItemGroupGuid'];
//     itemGroupCode = json['ItemGroupCode'];
//     itemGroupId = json['ItemGroupId'];
//     type = json['Type'];
//     notTaxable = json['NotTaxable'];
//     notDiscountable = json['NotDiscountable'];
//     expiryDateRequired = json['ExpiryDateRequired'];
//     maxLimit = json['MaxLimit'];
//     minLimit = json['MinLimit'];
//     category = json['Category'];
//     cardImage = json['CardImage'];
//     tBL007ID = json['TBL007ID'];
//     smallestUnit = json['SmallestUnit'];
//     totalInQty = json['TotalInQty'];
//     totalOutQty = json['TotalOutQty'];
//     balance = json['Balance'];
//     vat = json['Vat'];
//     if (json['ItemUnits'] != dynamic) {
//       itemUnits = <ItemsUnits>[];
//       json['ItemUnits'].forEach((v) {
//         itemUnits!.add(new ItemsUnits.fromJson(v));
//       });
//     }
//     choseUnite = json['ChoseUnite'];
//     lessQuantity = json['LessQuantity'];
//     orderLimit = json['OrderLimit'];
//     greatestQuantity = json['greatestQuantity'];
//     discountTax = json['DiscountTax'];
//     serialNo = json['SerialNo'];
//     typeOfProfit = json['TypeOfProfit'];
//     profitRate = json['ProfitRate'];
//     valueOfProfit = json['valueOfProfit'];
//     productCompany = json['ProductCompany'];
//     productDescription = json['ProductDescription'];
//     descriptionNotes = json['DescriptionNotes'];
//     modelType = json['ModelType'];
//     model = json['Model'];
//     isModelRepeated = json['IsModelRepeated'];
//     isModelTypeRepeated = json['IsModelTypeRepeated'];
//     supplierId = json['SupplierId'];
//     supplierName = json['SupplierName'];
//     homeCountry = json['HomeCountry'];
//     customsCode = json['CustomsCode'];
//     cartonSize = json['CartonSize'];
//     colorId = json['ColorId'];
//     color = json['Color'];
//     dealingExpiryDate = json['DealingExpiryDate'];
//     imeges = json['Imeges'];
//     itemPlace = json['ItemPlace'];
//     description = json['Description'];
//     howToUse = json['HowToUse'];
//     specifications = json['Specifications'];
//     opinions = json['Opinions'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Code'] = this.code;
//     data['GroupGuid'] = this.groupGuid;
//     data['ItemGroupGuid'] = this.itemGroupGuid;
//     data['ItemGroupCode'] = this.itemGroupCode;
//     data['ItemGroupId'] = this.itemGroupId;
//     data['Type'] = this.type;
//     data['NotTaxable'] = this.notTaxable;
//     data['NotDiscountable'] = this.notDiscountable;
//     data['ExpiryDateRequired'] = this.expiryDateRequired;
//     data['MaxLimit'] = this.maxLimit;
//     data['MinLimit'] = this.minLimit;
//     data['Category'] = this.category;
//     data['CardImage'] = this.cardImage;
//     data['TBL007ID'] = this.tBL007ID;
//     data['SmallestUnit'] = this.smallestUnit;
//     data['TotalInQty'] = this.totalInQty;
//     data['TotalOutQty'] = this.totalOutQty;
//     data['Balance'] = this.balance;
//     data['Vat'] = this.vat;
//     if (this.itemUnits != dynamic) {
//       data['ItemUnits'] = this.itemUnits!.map((v) => v.toJson()).toList();
//     }
//     data['ChoseUnite'] = this.choseUnite;
//     data['LessQuantity'] = this.lessQuantity;
//     data['OrderLimit'] = this.orderLimit;
//     data['greatestQuantity'] = this.greatestQuantity;
//     data['DiscountTax'] = this.discountTax;
//     data['SerialNo'] = this.serialNo;
//     data['TypeOfProfit'] = this.typeOfProfit;
//     data['ProfitRate'] = this.profitRate;
//     data['valueOfProfit'] = this.valueOfProfit;
//     data['ProductCompany'] = this.productCompany;
//     data['ProductDescription'] = this.productDescription;
//     data['DescriptionNotes'] = this.descriptionNotes;
//     data['ModelType'] = this.modelType;
//     data['Model'] = this.model;
//     data['IsModelRepeated'] = this.isModelRepeated;
//     data['IsModelTypeRepeated'] = this.isModelTypeRepeated;
//     data['SupplierId'] = this.supplierId;
//     data['SupplierName'] = this.supplierName;
//     data['HomeCountry'] = this.homeCountry;
//     data['CustomsCode'] = this.customsCode;
//     data['CartonSize'] = this.cartonSize;
//     data['ColorId'] = this.colorId;
//     data['Color'] = this.color;
//     data['DealingExpiryDate'] = this.dealingExpiryDate;
//     data['Imeges'] = this.imeges;
//     data['ItemPlace'] = this.itemPlace;
//     data['Description'] = this.description;
//     data['HowToUse'] = this.howToUse;
//     data['Specifications'] = this.specifications;
//     data['Opinions'] = this.opinions;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }

// class ItemUnits {
//   String? code;
//   num? unitId;
//   String? unitName;
//   String? unitCode;
//   String? manualCode;
//   String? barcode;
//   String? gtin;
//   num? weight;
//   num? value;
//   num? factor;
//   num? taxRatio;
//   num? maxLimit;
//   num? minLimit;
//   num? price;
//   num? defaultCost;
//   num? vat;
//   num? priceTax;
//   num? standerCost;
//   num? standerCostTax;
//   num? supplierId;
//   num? colorId;
//   String? color;
//   num? itemId;
//   String? itemCode;
//   num? itemGroupId;
//   String? itemGroupGuid;
//   num? qty;
//   num? wA;
//   num? itemPlace;
//   String? description;
//   String? howToUse;
//   String? specifications;
//   String? opinions;
//   String? modelType;
//   String? model;
//   List<ItemImages>? itemImages;
//   dynamic? itemInStorageDetails;
//   dynamic? itemsSpare;
//   bool? dealingExpiryDate;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   String? nameEn;
//   num? branchId;
//   dynamic? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   dynamic? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   dynamic? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   ItemUnits(
//       {this.code,
//         this.unitId,
//         this.unitName,
//         this.unitCode,
//         this.manualCode,
//         this.barcode,
//         this.gtin,
//         this.weight,
//         this.value,
//         this.factor,
//         this.taxRatio,
//         this.maxLimit,
//         this.minLimit,
//         this.price,
//         this.defaultCost,
//         this.vat,
//         this.priceTax,
//         this.standerCost,
//         this.standerCostTax,
//         this.supplierId,
//         this.colorId,
//         this.color,
//         this.itemId,
//         this.itemCode,
//         this.itemGroupId,
//         this.itemGroupGuid,
//         this.qty,
//         this.wA,
//         this.itemPlace,
//         this.description,
//         this.howToUse,
//         this.specifications,
//         this.opinions,
//         this.modelType,
//         this.model,
//         this.itemImages,
//         this.itemInStorageDetails,
//         this.itemsSpare,
//         this.dealingExpiryDate,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   ItemUnits.fromJson(Map<String, dynamic> json) {
//     code = json['Code'];
//     unitId = json['UnitId'];
//     unitName = json['UnitName'];
//     unitCode = json['UnitCode'];
//     manualCode = json['ManualCode'];
//     barcode = json['Barcode'];
//     gtin = json['Gtin'];
//     weight = json['Weight'];
//     value = json['Value'];
//     factor = json['Factor'];
//     taxRatio = json['TaxRatio'];
//     maxLimit = json['MaxLimit'];
//     minLimit = json['MinLimit'];
//     price = json['Price'];
//     defaultCost = json['DefaultCost'];
//     vat = json['Vat'];
//     priceTax = json['PriceTax'];
//     standerCost = json['StanderCost'];
//     standerCostTax = json['StanderCostTax'];
//     supplierId = json['SupplierId'];
//     colorId = json['ColorId'];
//     color = json['Color'];
//     itemId = json['ItemId'];
//     itemCode = json['ItemCode'];
//     itemGroupId = json['ItemGroupId'];
//     itemGroupGuid = json['ItemGroupGuid'];
//     qty = json['Qty'];
//     wA = json['WA'];
//     itemPlace = json['ItemPlace'];
//     description = json['Description'];
//     howToUse = json['HowToUse'];
//     specifications = json['Specifications'];
//     opinions = json['Opinions'];
//     modelType = json['ModelType'];
//     model = json['Model'];
//     if (json['ItemImages'] != dynamic) {
//       itemImages = <ItemImages>[];
//       json['ItemImages'].forEach((v) {
//         itemImages!.add(new ItemImages.fromJson(v));
//       });
//     }
//     itemInStorageDetails = json['ItemInStorageDetails'];
//     itemsSpare = json['ItemsSpare'];
//     dealingExpiryDate = json['DealingExpiryDate'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Code'] = this.code;
//     data['UnitId'] = this.unitId;
//     data['UnitName'] = this.unitName;
//     data['UnitCode'] = this.unitCode;
//     data['ManualCode'] = this.manualCode;
//     data['Barcode'] = this.barcode;
//     data['Gtin'] = this.gtin;
//     data['Weight'] = this.weight;
//     data['Value'] = this.value;
//     data['Factor'] = this.factor;
//     data['TaxRatio'] = this.taxRatio;
//     data['MaxLimit'] = this.maxLimit;
//     data['MinLimit'] = this.minLimit;
//     data['Price'] = this.price;
//     data['DefaultCost'] = this.defaultCost;
//     data['Vat'] = this.vat;
//     data['PriceTax'] = this.priceTax;
//     data['StanderCost'] = this.standerCost;
//     data['StanderCostTax'] = this.standerCostTax;
//     data['SupplierId'] = this.supplierId;
//     data['ColorId'] = this.colorId;
//     data['Color'] = this.color;
//     data['ItemId'] = this.itemId;
//     data['ItemCode'] = this.itemCode;
//     data['ItemGroupId'] = this.itemGroupId;
//     data['ItemGroupGuid'] = this.itemGroupGuid;
//     data['Qty'] = this.qty;
//     data['WA'] = this.wA;
//     data['ItemPlace'] = this.itemPlace;
//     data['Description'] = this.description;
//     data['HowToUse'] = this.howToUse;
//     data['Specifications'] = this.specifications;
//     data['Opinions'] = this.opinions;
//     data['ModelType'] = this.modelType;
//     data['Model'] = this.model;
//     if (this.itemImages != dynamic) {
//       data['ItemImages'] = this.itemImages!.map((v) => v.toJson()).toList();
//     }
//     data['ItemInStorageDetails'] = this.itemInStorageDetails;
//     data['ItemsSpare'] = this.itemsSpare;
//     data['DealingExpiryDate'] = this.dealingExpiryDate;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }
//
// class ItemImages {
//   num? itemUnitId;
//   String? imagePath;
//   dynamic? image;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   String? nameEn;
//   num? branchId;
//   dynamic? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   dynamic? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   dynamic? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   ItemImages(
//       {this.itemUnitId,
//         this.imagePath,
//         this.image,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   ItemImages.fromJson(Map<String, dynamic> json) {
//     itemUnitId = json['ItemUnitId'];
//     imagePath = json['ImagePath'];
//     image = json['Image'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['ItemUnitId'] = this.itemUnitId;
//     data['ImagePath'] = this.imagePath;
//     data['Image'] = this.image;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }
