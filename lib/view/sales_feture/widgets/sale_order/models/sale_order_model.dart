class SaleOrderModel {
  bool? isSuccess;
  int? statusCode;
  String? message;
  SaleOrderObj? obj;
  String? errorMessage;

  SaleOrderModel({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  SaleOrderModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? SaleOrderObj.fromJson(json['Obj']) : null;
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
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

class SaleOrderObj {
  List<SaleOrderList>? list;
  int? totalCount;

  SaleOrderObj({this.list, this.totalCount});

  SaleOrderObj.fromJson(Map<String, dynamic> json) {
    if (json['list'] != null) {
      list = <SaleOrderList>[];
      json['list'].forEach((v) {
        list!.add(SaleOrderList.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (list != null) {
      data['list'] = list!.map((v) => v.toJson()).toList();
    }
    data['totalCount'] = totalCount;
    return data;
  }
}

class SaleOrderList {
  int? saleOfferPriceId;
  String? saleOrderName;
  List<SaleOrderDetails>? saleOrderDetails;
  String? docDate;
  String? billDatereturn;
  int? docNo;
  String? serial;
  int? screenSetingId;
  int? docType;
  String? docGuid;
  int? docProjectId;
  String? docProjectName;
  int? clientType;
  String? clientName;
  int? clientId;
  String? clientGuid;
  int? pricePolicyId;
  String? pricePolicyName;
  bool? isMobile;
  int? storeId;
  String? storeName;
  String? storeGuid;
  double? totalInvoice;
  double? totalDisc;
  double? extraDisc;
  double? totalInvoiceAfterDisc;
  double? totalInvoiceVatAmount;
  double? totalInvoiceAfterVat;
  double? totalInvoiceGross;
  double? totalDiscRate;
  double? totalVatRate;
  double? cash;
  double? visa;
  double? debt;
  double? cashSecondCurrency;
  double? visaSecondCurrency;
  double? debtSecondCurrency;
  int? paymentType;
  int? bankId;
  String? bankName;
  String? bankGuid;
  String? userId;
  int? shiftId;
  int? treasuryId;
  String? treasuryName;
  int? costCenterId;
  String? costCenterGuid;
  String? costCenterName;
  String? qRCode;
  double? totalInvoiceDu;
  double? totalDiscafterVat;
  double? exchangePrice;
  double? equalvment;
  bool? isStoreRow;
  bool? isIntegratedWithRsd;
  String? rsdNotificationId;
  String? superVisorId;
  String? superVisorName;
  int? id;
  int? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  int? branchId;
  String? branchName;
  int? companyId;
  String? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  String? lastUpdatedBy;
  String? lastUpdatedDate;
  int? updatedCount;
  bool? isCanceled;
  int? cancelById;
  String? cancelBy;
  String? notes;
  String? cancelDate;
  String? modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  int? modifyCount;
  String? updateFlag;

  SaleOrderList({
    this.saleOfferPriceId,
    this.saleOrderName,
    this.saleOrderDetails,
    this.docDate,
    this.billDatereturn,
    this.docNo,
    this.serial,
    this.screenSetingId,
    this.docType,
    this.docGuid,
    this.docProjectId,
    this.docProjectName,
    this.clientType,
    this.clientName,
    this.clientId,
    this.clientGuid,
    this.pricePolicyId,
    this.pricePolicyName,
    this.isMobile,
    this.storeId,
    this.storeName,
    this.storeGuid,
    this.totalInvoice,
    this.totalDisc,
    this.extraDisc,
    this.totalInvoiceAfterDisc,
    this.totalInvoiceVatAmount,
    this.totalInvoiceAfterVat,
    this.totalInvoiceGross,
    this.totalDiscRate,
    this.totalVatRate,
    this.cash,
    this.visa,
    this.debt,
    this.cashSecondCurrency,
    this.visaSecondCurrency,
    this.debtSecondCurrency,
    this.paymentType,
    this.bankId,
    this.bankName,
    this.bankGuid,
    this.userId,
    this.shiftId,
    this.treasuryId,
    this.treasuryName,
    this.costCenterId,
    this.costCenterGuid,
    this.costCenterName,
    this.qRCode,
    this.totalInvoiceDu,
    this.totalDiscafterVat,
    this.exchangePrice,
    this.equalvment,
    this.isStoreRow,
    this.isIntegratedWithRsd,
    this.rsdNotificationId,
    this.superVisorId,
    this.superVisorName,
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

  SaleOrderList.fromJson(Map<String, dynamic> json) {
    saleOfferPriceId = json['SaleOfferPriceId'];
    saleOrderName = json['SaleOrderName'];
    if (json['SaleOrderDetails'] != null) {
      saleOrderDetails = <SaleOrderDetails>[];
      json['SaleOrderDetails'].forEach((v) {
        saleOrderDetails!.add(SaleOrderDetails.fromJson(v));
      });
    }
    docDate = json['DocDate'];
    billDatereturn = json['BillDatereturn'];
    docNo = json['DocNo'];
    serial = json['serial'];
    screenSetingId = json['ScreenSetingId'];
    docType = json['DocType'];
    docGuid = json['DocGuid'];
    docProjectId = json['DocProjectId'];
    docProjectName = json['DocProjectName'];
    clientType = json['ClientType'];
    clientName = json['ClientName'];
    clientId = json['ClientId'];
    clientGuid = json['ClientGuid'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
    isMobile = json['IsMobile'];
    storeId = json['StoreId'];
    storeName = json['StoreName'];
    storeGuid = json['StoreGuid'];
    totalInvoice = (json['TotalInvoice'] as num?)?.toDouble();
    totalDisc = (json['TotalDisc'] as num?)?.toDouble();
    extraDisc = (json['ExtraDisc'] as num?)?.toDouble();
    totalInvoiceAfterDisc = (json['TotalInvoiceAfterDisc'] as num?)?.toDouble();
    totalInvoiceVatAmount = (json['TotalInvoiceVatAmount'] as num?)?.toDouble();
    totalInvoiceAfterVat = (json['TotalInvoiceAfterVat'] as num?)?.toDouble();
    totalInvoiceGross = (json['TotalInvoiceGross'] as num?)?.toDouble();
    totalDiscRate = (json['TotalDiscRate'] as num?)?.toDouble();
    totalVatRate = (json['TotalVatRate'] as num?)?.toDouble();
    cash = (json['Cash'] as num?)?.toDouble();
    visa = (json['Visa'] as num?)?.toDouble();
    debt = (json['Debt'] as num?)?.toDouble();
    cashSecondCurrency = (json['CashSecondCurrency'] as num?)?.toDouble();
    visaSecondCurrency = (json['VisaSecondCurrency'] as num?)?.toDouble();
    debtSecondCurrency = (json['DebtSecondCurrency'] as num?)?.toDouble();
    paymentType = json['PaymentType'];
    bankId = json['BankId'];
    bankName = json['BankName'];
    bankGuid = json['BankGuid'];
    userId = json['UserId'];
    shiftId = json['ShiftId'];
    treasuryId = json['TreasuryId'];
    treasuryName = json['TreasuryName'];
    costCenterId = json['CostCenterId'];
    costCenterGuid = json['CostCenterGuid'];
    costCenterName = json['CostCenterName'];
    qRCode = json['QRCode'];
    totalInvoiceDu = (json['TotalInvoiceDu'] as num?)?.toDouble();
    totalDiscafterVat = (json['TotalDiscafterVat'] as num?)?.toDouble();
    exchangePrice = (json['ExchangePrice'] as num?)?.toDouble();
    equalvment = (json['equalvment'] as num?)?.toDouble();
    isStoreRow = json['IsStoreRow'];
    isIntegratedWithRsd = json['IsIntegratedWithRsd'];
    rsdNotificationId = json['RsdNotificationId'];
    superVisorId = json['SuperVisorId'];
    superVisorName = json['SuperVisorName'];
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
    final Map<String, dynamic> data = {};
    data['SaleOfferPriceId'] = saleOfferPriceId;
    data['SaleOrderName'] = saleOrderName;
    if (saleOrderDetails != null) {
      data['SaleOrderDetails'] =
          saleOrderDetails!.map((v) => v.toJson()).toList();
    }
    data['DocDate'] = docDate;
    data['BillDatereturn'] = billDatereturn;
    data['DocNo'] = docNo;
    data['serial'] = serial;
    data['ScreenSetingId'] = screenSetingId;
    data['DocType'] = docType;
    data['DocGuid'] = docGuid;
    data['DocProjectId'] = docProjectId;
    data['DocProjectName'] = docProjectName;
    data['ClientType'] = clientType;
    data['ClientName'] = clientName;
    data['ClientId'] = clientId;
    data['ClientGuid'] = clientGuid;
    data['PricePolicyId'] = pricePolicyId;
    data['PricePolicyName'] = pricePolicyName;
    data['IsMobile'] = isMobile;
    data['StoreId'] = storeId;
    data['StoreName'] = storeName;
    data['StoreGuid'] = storeGuid;
    data['TotalInvoice'] = totalInvoice;
    data['TotalDisc'] = totalDisc;
    data['ExtraDisc'] = extraDisc;
    data['TotalInvoiceAfterDisc'] = totalInvoiceAfterDisc;
    data['TotalInvoiceVatAmount'] = totalInvoiceVatAmount;
    data['TotalInvoiceAfterVat'] = totalInvoiceAfterVat;
    data['TotalInvoiceGross'] = totalInvoiceGross;
    data['TotalDiscRate'] = totalDiscRate;
    data['TotalVatRate'] = totalVatRate;
    data['Cash'] = cash;
    data['Visa'] = visa;
    data['Debt'] = debt;
    data['CashSecondCurrency'] = cashSecondCurrency;
    data['VisaSecondCurrency'] = visaSecondCurrency;
    data['DebtSecondCurrency'] = debtSecondCurrency;
    data['PaymentType'] = paymentType;
    data['BankId'] = bankId;
    data['BankName'] = bankName;
    data['BankGuid'] = bankGuid;
    data['UserId'] = userId;
    data['ShiftId'] = shiftId;
    data['TreasuryId'] = treasuryId;
    data['TreasuryName'] = treasuryName;
    data['CostCenterId'] = costCenterId;
    data['CostCenterGuid'] = costCenterGuid;
    data['CostCenterName'] = costCenterName;
    data['QRCode'] = qRCode;
    data['TotalInvoiceDu'] = totalInvoiceDu;
    data['TotalDiscafterVat'] = totalDiscafterVat;
    data['ExchangePrice'] = exchangePrice;
    data['equalvment'] = equalvment;
    data['IsStoreRow'] = isStoreRow;
    data['IsIntegratedWithRsd'] = isIntegratedWithRsd;
    data['RsdNotificationId'] = rsdNotificationId;
    data['SuperVisorId'] = superVisorId;
    data['SuperVisorName'] = superVisorName;
    data['Id'] = id;
    data['No'] = no;
    data['Guid'] = guid;
    data['NameAr'] = nameAr;
    data['NameEn'] = nameEn;
    data['BranchId'] = branchId;
    data['BranchName'] = branchName;
    data['CompanyId'] = companyId;
    data['CompanyName'] = companyName;
    data['DocRefGuid'] = docRefGuid;
    data['IsActive'] = isActive;
    data['CreatedDate'] = createdDate;
    data['CreatedBy'] = createdBy;
    data['IsUpdated'] = isUpdated;
    data['LastUpdatedBy'] = lastUpdatedBy;
    data['LastUpdatedDate'] = lastUpdatedDate;
    data['UpdatedCount'] = updatedCount;
    data['IsCanceled'] = isCanceled;
    data['CancelById'] = cancelById;
    data['CancelBy'] = cancelBy;
    data['Notes'] = notes;
    data['CancelDate'] = cancelDate;
    data['ModifyById'] = modifyById;
    data['ModifyByName'] = modifyByName;
    data['LastModifiedDate'] = lastModifiedDate;
    data['ModifyCount'] = modifyCount;
    data['updateFlag'] = updateFlag;
    return data;
  }
}

class SaleOrderDetails {
  String? docDate;
  int? productId;
  String? productGroupGuid;
  String? productGuide;
  String? productCode;
  String? itemCode;
  String? productBarcode;
  String? productGtin;
  bool? bonus;
  double? offerDiscount;
  String? strofferDiscount;
  double? price;
  double? quantity;
  double? totalPrice;
  double? totalPriceAfterVat;
  double? totalPriceAfterDiscount;
  double? unitDiscount;
  double? extraDiscountAmount;
  double? extraDiscountPer;
  double? discount;
  double? discountPercent;
  double? supplierDiscount;
  double? vat;
  double? vatAmount;
  double? totalDisc;
  double? returnedQty;
  double? clientDesc;
  double? correctWA;
  double? correctQty;
  int? itemID;
  int? uniteId;
  String? uniteName;
  int? storeRowId;
  String? storeRowName;
  String? patchCode;
  String? expirationDate;
  double? count;
  int? id;
  int? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  int? branchId;
  String? branchName;
  int? companyId;
  String? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  String? lastUpdatedBy;
  String? lastUpdatedDate;
  int? updatedCount;
  bool? isCanceled;
  int? cancelById;
  String? cancelBy;
  String? notes;
  String? cancelDate;
  String? modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  int? modifyCount;
  String? updateFlag;

  SaleOrderDetails.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
    productId = json['ProductId'];
    productGroupGuid = json['ProductGroupGuid'];
    productGuide = json['ProductGuide'];
    productCode = json['ProductCode'];
    itemCode = json['ItemCode'];
    productBarcode = json['ProductBarcode'];
    productGtin = json['ProductGtin'];
    bonus = json['Bonus'];
    offerDiscount = (json['offerDiscount'] as num?)?.toDouble();
    strofferDiscount = json['strofferDiscount'];
    price = (json['Price'] as num?)?.toDouble();
    quantity = (json['Quantity'] as num?)?.toDouble();
    totalPrice = (json['TotalPrice'] as num?)?.toDouble();
    totalPriceAfterVat = (json['TotalPriceAfterVat'] as num?)?.toDouble();
    totalPriceAfterDiscount =
        (json['TotalPriceAfterDiscount'] as num?)?.toDouble();
    unitDiscount = (json['UnitDiscount'] as num?)?.toDouble();
    extraDiscountAmount = (json['ExtraDiscountAmount'] as num?)?.toDouble();
    extraDiscountPer = (json['ExtraDiscountPer'] as num?)?.toDouble();
    discount = (json['Discount'] as num?)?.toDouble();
    discountPercent = (json['DiscountPercent'] as num?)?.toDouble();
    supplierDiscount = (json['SupplierDiscount'] as num?)?.toDouble();
    vat = (json['Vat'] as num?)?.toDouble();
    vatAmount = (json['VatAmount'] as num?)?.toDouble();
    totalDisc = (json['TotalDisc'] as num?)?.toDouble();
    returnedQty = (json['ReturnedQty'] as num?)?.toDouble();
    clientDesc = (json['ClientDesc'] as num?)?.toDouble();
    correctWA = (json['CorrectWA'] as num?)?.toDouble();
    correctQty = (json['CorrectQty'] as num?)?.toDouble();
    itemID = json['ItemID'];
    uniteId = json['UniteId'];
    uniteName = json['UniteName'];
    storeRowId = json['StoreRowId'];
    storeRowName = json['StoreRowName'];
    patchCode = json['PatchCode'];
    expirationDate = json['ExpirationDate'];
    count = (json['Count'] as num?)?.toDouble();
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
    final Map<String, dynamic> data = {};
    data['DocDate'] = docDate;
    data['ProductId'] = productId;
    data['ProductGroupGuid'] = productGroupGuid;
    data['ProductGuide'] = productGuide;
    data['ProductCode'] = productCode;
    data['ItemCode'] = itemCode;
    data['ProductBarcode'] = productBarcode;
    data['ProductGtin'] = productGtin;
    data['Bonus'] = bonus;
    data['offerDiscount'] = offerDiscount;
    data['strofferDiscount'] = strofferDiscount;
    data['Price'] = price;
    data['Quantity'] = quantity;
    data['TotalPrice'] = totalPrice;
    data['TotalPriceAfterVat'] = totalPriceAfterVat;
    data['TotalPriceAfterDiscount'] = totalPriceAfterDiscount;
    data['UnitDiscount'] = unitDiscount;
    data['ExtraDiscountAmount'] = extraDiscountAmount;
    data['ExtraDiscountPer'] = extraDiscountPer;
    data['Discount'] = discount;
    data['DiscountPercent'] = discountPercent;
    data['SupplierDiscount'] = supplierDiscount;
    data['Vat'] = vat;
    data['VatAmount'] = vatAmount;
    data['TotalDisc'] = totalDisc;
    data['ReturnedQty'] = returnedQty;
    data['ClientDesc'] = clientDesc;
    data['CorrectWA'] = correctWA;
    data['CorrectQty'] = correctQty;
    data['ItemID'] = itemID;
    data['UniteId'] = uniteId;
    data['UniteName'] = uniteName;
    data['StoreRowId'] = storeRowId;
    data['StoreRowName'] = storeRowName;
    data['PatchCode'] = patchCode;
    data['ExpirationDate'] = expirationDate;
    data['Count'] = count;
    data['Id'] = id;
    data['No'] = no;
    data['Guid'] = guid;
    data['NameAr'] = nameAr;
    data['NameEn'] = nameEn;
    data['BranchId'] = branchId;
    data['BranchName'] = branchName;
    data['CompanyId'] = companyId;
    data['CompanyName'] = companyName;
    data['DocRefGuid'] = docRefGuid;
    data['IsActive'] = isActive;
    data['CreatedDate'] = createdDate;
    data['CreatedBy'] = createdBy;
    data['IsUpdated'] = isUpdated;
    data['LastUpdatedBy'] = lastUpdatedBy;
    data['LastUpdatedDate'] = lastUpdatedDate;
    data['UpdatedCount'] = updatedCount;
    data['IsCanceled'] = isCanceled;
    data['CancelById'] = cancelById;
    data['CancelBy'] = cancelBy;
    data['Notes'] = notes;
    data['CancelDate'] = cancelDate;
    data['ModifyById'] = modifyById;
    data['ModifyByName'] = modifyByName;
    data['LastModifiedDate'] = lastModifiedDate;
    data['ModifyCount'] = modifyCount;
    data['updateFlag'] = updateFlag;
    return data;
  }
}