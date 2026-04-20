class InvoiceModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  Obj? obj;
  dynamic errorMessage;

  InvoiceModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  InvoiceModel.fromJson(Map<String, dynamic> json) {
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
  List<Trx>? trx;
  num? totalCount;

  Obj({this.trx, this.totalCount});

  Obj.fromJson(Map<String, dynamic> json) {
    if (json['trx'] != null) {
      trx = <Trx>[];
      json['trx'].forEach((v) {
        trx!.add(new Trx.fromJson(v));
      });
    }
    totalCount = json['totalCount'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.trx != null) {
      data['trx'] = this.trx!.map((v) => v.toJson()).toList();
    }
    data['totalCount'] = this.totalCount;
    return data;
  }
}

class Trx {
  bool? isCollectingInvoice;
  dynamic saleInvoiceURLFile;
  num? salesManId;
  num? curancyId;
  dynamic salesManName;
  bool? isInvoiceAdded;
  num? tBL022ID;
  num? saleOfferId;
  List<SaleInvoiceDetails>? saleInvoiceDetails;
  dynamic saleInvNotes;
  dynamic report;
  dynamic uUID;
  num? totalSaleDepts;
  num? spendGoodsId;
  num? invoiceThem;
  dynamic visaTrxNo;
  dynamic visaTrxType;
  dynamic saleInvoiceDepts;
  dynamic saleRatingNotes;
  dynamic isPendingPayment;
  String? paymentGuid;
  String? serial;
  bool? isMobile;
  String? docDate;
  String? billDatereturn;
  num? docNo;
  num? docType;
  String? docGuid;
  num? docProjectId;
  String? docProjectName;
  num? clientType;
  String? clientName;
  String? ClientPhoneNo;
  String? ClientTaxNo;
  num? clientId;
  String? clientGuid;
  num? pricePolicyId;
  dynamic pricePolicyName;
  num? storeId;
  String? storeName;
  String? storeGuid;
  num? totalInvoice;
  num? totalDisc;
  num? extraDisc;
  num? totalInvoiceAfterDisc;
  num? totalInvoiceVatAmount;
  num? totalInvoiceAfterVat;
  num? totalInvoiceGross;
  num? totalDiscRate;
  num? totalVatRate;
  num? cash;
  num? visa;
  num? debt;
  num? cashSecondCurrency;
  num? visaSecondCurrency;
  num? debtSecondCurrency;
  num? paymentType;
  num? bankId;
  dynamic bankName;
  String? bankGuid;
  String? userId;
  num? shiftId;
  num? treasuryId;
  String? treasuryName;
  num? costCenterId;
  String? costCenterGuid;
  dynamic costCenterName;
  dynamic qRCode;
  num? totalInvoiceDu;
  num? totalDiscafterVat;
  num? exchangePrice;
  num? equalvment;
  bool? isStoreRow;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic nameEn;
  num? branchId;
  String? branchName;
  num? companyId;
  dynamic companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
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
  String? updateFlag;

  Trx(
      {this.isCollectingInvoice,
        this.saleInvoiceURLFile,
        this.salesManId,
        this.curancyId,
        this.salesManName,
        this.isInvoiceAdded,
        this.tBL022ID,
        this.saleOfferId,
        this.saleInvoiceDetails,
        this.saleInvNotes,
        this.ClientTaxNo,
        this.report,
        this.uUID,
        this.totalSaleDepts,
        this.spendGoodsId,
        this.invoiceThem,
        this.visaTrxNo,
        this.visaTrxType,
        this.saleInvoiceDepts,
        this.saleRatingNotes,
        this.isPendingPayment,
        this.paymentGuid,
        this.isMobile,
        this.docDate,
        this.billDatereturn,
        this.serial,
        this.docNo,
        this.docType,
        this.docGuid,
        this.docProjectId,
        this.docProjectName,
        this.ClientPhoneNo,
        this.clientType,
        this.clientName,
        this.clientId,
        this.clientGuid,
        this.pricePolicyId,
        this.pricePolicyName,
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

  Trx.fromJson(Map<String, dynamic> json) {
    isCollectingInvoice = json['IsCollectingInvoice'];
    saleInvoiceURLFile = json['SaleInvoiceURLFile'];
    salesManId = json['SalesManId'];
    ClientTaxNo = json['ClientTaxNo'];
    serial = json['serial'];
    curancyId = json['CurancyId'];
    salesManName = json['SalesManName'];
    isInvoiceAdded = json['IsInvoiceAdded'];
    tBL022ID = json['TBL022ID'];
    saleOfferId = json['SaleOfferId'];
    if (json['SaleInvoiceDetails'] != null) {
      saleInvoiceDetails = <SaleInvoiceDetails>[];
      json['SaleInvoiceDetails'].forEach((v) {
        saleInvoiceDetails!.add(new SaleInvoiceDetails.fromJson(v));
      });
    }
    saleInvNotes = json['SaleInvNotes'];
    report = json['Report'];
    uUID = json['UUID'];
    totalSaleDepts = json['TotalSaleDepts'];
    spendGoodsId = json['SpendGoodsId'];
    invoiceThem = json['InvoiceThem'];
    visaTrxNo = json['VisaTrxNo'];
    visaTrxType = json['VisaTrxType'];
    saleInvoiceDepts = json['SaleInvoiceDepts'];
    saleRatingNotes = json['SaleRatingNotes'];
    isPendingPayment = json['IsPendingPayment'];
    ClientPhoneNo = json['ClientPhoneNo'];
    paymentGuid = json['PaymentGuid'];
    isMobile = json['IsMobile'];
    docDate = json['DocDate'];
    billDatereturn = json['BillDatereturn'];
    docNo = json['DocNo'];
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
    storeId = json['StoreId'];
    storeName = json['StoreName'];
    storeGuid = json['StoreGuid'];
    totalInvoice = json['TotalInvoice'];
    totalDisc = json['TotalDisc'];
    extraDisc = json['ExtraDisc'];
    totalInvoiceAfterDisc = json['TotalInvoiceAfterDisc'];
    totalInvoiceVatAmount = json['TotalInvoiceVatAmount'];
    totalInvoiceAfterVat = json['TotalInvoiceAfterVat'];
    totalInvoiceGross = json['TotalInvoiceGross'];
    totalDiscRate = json['TotalDiscRate'];
    totalVatRate = json['TotalVatRate'];
    cash = json['Cash'];
    visa = json['Visa'];
    debt = json['Debt'];
    cashSecondCurrency = json['CashSecondCurrency'];
    visaSecondCurrency = json['VisaSecondCurrency'];
    debtSecondCurrency = json['DebtSecondCurrency'];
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
    totalInvoiceDu = json['TotalInvoiceDu'];
    totalDiscafterVat = json['TotalDiscafterVat'];
    exchangePrice = json['ExchangePrice'];
    equalvment = json['equalvment'];
    isStoreRow = json['IsStoreRow'];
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
    data['IsCollectingInvoice'] = this.isCollectingInvoice;
    data['SaleInvoiceURLFile'] = this.saleInvoiceURLFile;
    data['SalesManId'] = this.salesManId;
    data['CurancyId'] = this.curancyId;
    data['SalesManName'] = this.salesManName;
    data['IsInvoiceAdded'] = this.isInvoiceAdded;
    data['ClientTaxNo'] = this.ClientTaxNo;
    data['TBL022ID'] = this.tBL022ID;
    data['SaleOfferId'] = this.saleOfferId;
    if (this.saleInvoiceDetails != null) {
      data['SaleInvoiceDetails'] =
          this.saleInvoiceDetails!.map((v) => v.toJson()).toList();
    }
    data['SaleInvNotes'] = this.saleInvNotes;
    data['Report'] = this.report;
    data['serial'] = this.serial;
    data['UUID'] = this.uUID;
    data['TotalSaleDepts'] = this.totalSaleDepts;
    data['SpendGoodsId'] = this.spendGoodsId;
    data['InvoiceThem'] = this.invoiceThem;
    data['VisaTrxNo'] = this.visaTrxNo;
    data['ClientPhoneNo'] = this.ClientPhoneNo;
    data['VisaTrxType'] = this.visaTrxType;
    data['SaleInvoiceDepts'] = this.saleInvoiceDepts;
    data['SaleRatingNotes'] = this.saleRatingNotes;
    data['IsPendingPayment'] = this.isPendingPayment;
    data['PaymentGuid'] = this.paymentGuid;
    data['IsMobile'] = this.isMobile;
    data['DocDate'] = this.docDate;
    data['BillDatereturn'] = this.billDatereturn;
    data['DocNo'] = this.docNo;
    data['DocType'] = this.docType;
    data['DocGuid'] = this.docGuid;
    data['DocProjectId'] = this.docProjectId;
    data['DocProjectName'] = this.docProjectName;
    data['ClientType'] = this.clientType;
    data['ClientName'] = this.clientName;
    data['ClientId'] = this.clientId;
    data['ClientGuid'] = this.clientGuid;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
    data['StoreId'] = this.storeId;
    data['StoreName'] = this.storeName;
    data['StoreGuid'] = this.storeGuid;
    data['TotalInvoice'] = this.totalInvoice;
    data['TotalDisc'] = this.totalDisc;
    data['ExtraDisc'] = this.extraDisc;
    data['TotalInvoiceAfterDisc'] = this.totalInvoiceAfterDisc;
    data['TotalInvoiceVatAmount'] = this.totalInvoiceVatAmount;
    data['TotalInvoiceAfterVat'] = this.totalInvoiceAfterVat;
    data['TotalInvoiceGross'] = this.totalInvoiceGross;
    data['TotalDiscRate'] = this.totalDiscRate;
    data['TotalVatRate'] = this.totalVatRate;
    data['Cash'] = this.cash;
    data['Visa'] = this.visa;
    data['Debt'] = this.debt;
    data['CashSecondCurrency'] = this.cashSecondCurrency;
    data['VisaSecondCurrency'] = this.visaSecondCurrency;
    data['DebtSecondCurrency'] = this.debtSecondCurrency;
    data['PaymentType'] = this.paymentType;
    data['BankId'] = this.bankId;
    data['BankName'] = this.bankName;
    data['BankGuid'] = this.bankGuid;
    data['UserId'] = this.userId;
    data['ShiftId'] = this.shiftId;
    data['TreasuryId'] = this.treasuryId;
    data['TreasuryName'] = this.treasuryName;
    data['CostCenterId'] = this.costCenterId;
    data['CostCenterGuid'] = this.costCenterGuid;
    data['CostCenterName'] = this.costCenterName;
    data['QRCode'] = this.qRCode;
    data['TotalInvoiceDu'] = this.totalInvoiceDu;
    data['TotalDiscafterVat'] = this.totalDiscafterVat;
    data['ExchangePrice'] = this.exchangePrice;
    data['equalvment'] = this.equalvment;
    data['IsStoreRow'] = this.isStoreRow;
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

class SaleInvoiceDetails {
  String? docDate;
  num? saleInvoiceId;
  num? docProjectsId;
  num? offerItemchek;
  dynamic docProjectsName;
  num? docClassificationId;
  num? itemTypeSale;
  dynamic docClassificationName;
  bool? patchCodeIsGenerate;
  dynamic sQCode;
  bool? isProductFree;
  num? productId;
  String? productGroupGuid;
  String? productGuide;
  String? productCode;
  String? itemCode;
  String? productBarcode;
  bool? bonus;
  num? offerDiscount;
  dynamic strofferDiscount;
  num? price;
  num? quantity;
  num? totalPrice;
  num? totalPriceAfterVat;
  num? totalPriceAfterDiscount;
  num? unitDiscount;
  num? extraDiscountAmount;
  num? extraDiscountPer;
  num? discount;
  num? discountPercent;
  num? supplierDiscount;
  num? vat;
  num? vatAmount;
  num? totalDisc;
  num? returnedQty;
  num? clientDesc;
  num? correctWA;
  num? correctQty;
  num? itemID;
  num? uniteId;
  dynamic uniteName;
  num? storeRowId;
  dynamic storeRowName;
  String? patchCode;
  String? expirationDate;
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
  String? notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  SaleInvoiceDetails(
      {this.docDate,
        this.saleInvoiceId,
        this.docProjectsId,
        this.offerItemchek,
        this.docProjectsName,
        this.docClassificationId,
        this.itemTypeSale,
        this.docClassificationName,
        this.patchCodeIsGenerate,
        this.sQCode,
        this.isProductFree,
        this.productId,
        this.productGroupGuid,
        this.productGuide,
        this.productCode,
        this.itemCode,
        this.productBarcode,
        this.bonus,
        this.offerDiscount,
        this.strofferDiscount,
        this.price,
        this.quantity,
        this.totalPrice,
        this.totalPriceAfterVat,
        this.totalPriceAfterDiscount,
        this.unitDiscount,
        this.extraDiscountAmount,
        this.extraDiscountPer,
        this.discount,
        this.discountPercent,
        this.supplierDiscount,
        this.vat,
        this.vatAmount,
        this.totalDisc,
        this.returnedQty,
        this.clientDesc,
        this.correctWA,
        this.correctQty,
        this.itemID,
        this.uniteId,
        this.uniteName,
        this.storeRowId,
        this.storeRowName,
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

  SaleInvoiceDetails.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
    saleInvoiceId = json['SaleInvoiceId'];
    docProjectsId = json['DocProjectsId'];
    offerItemchek = json['offerItemchek'];
    docProjectsName = json['DocProjectsName'];
    docClassificationId = json['DocClassificationId'];
    itemTypeSale = json['ItemType_sale'];
    docClassificationName = json['DocClassificationName'];
    patchCodeIsGenerate = json['PatchCodeIsGenerate'];
    sQCode = json['SQCode'];
    isProductFree = json['IsProductFree'];
    productId = json['ProductId'];
    productGroupGuid = json['ProductGroupGuid'];
    productGuide = json['ProductGuide'];
    productCode = json['ProductCode'];
    itemCode = json['ItemCode'];
    productBarcode = json['ProductBarcode'];
    bonus = json['Bonus'];
    offerDiscount = json['offerDiscount'];
    strofferDiscount = json['strofferDiscount'];
    price = json['Price'];
    quantity = json['Quantity'];
    totalPrice = json['TotalPrice'];
    totalPriceAfterVat = json['TotalPriceAfterVat'];
    totalPriceAfterDiscount = json['TotalPriceAfterDiscount'];
    unitDiscount = json['UnitDiscount'];
    extraDiscountAmount = json['ExtraDiscountAmount'];
    extraDiscountPer = json['ExtraDiscountPer'];
    discount = json['Discount'];
    discountPercent = json['DiscountPercent'];
    supplierDiscount = json['SupplierDiscount'];
    vat = json['Vat'];
    vatAmount = json['VatAmount'];
    totalDisc = json['TotalDisc'];
    returnedQty = json['ReturnedQty'];
    clientDesc = json['ClientDesc'];
    correctWA = json['CorrectWA'];
    correctQty = json['CorrectQty'];
    itemID = json['ItemID'];
    uniteId = json['UniteId'];
    uniteName = json['UniteName'];
    storeRowId = json['StoreRowId'];
    storeRowName = json['StoreRowName'];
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
    data['DocDate'] = this.docDate;
    data['SaleInvoiceId'] = this.saleInvoiceId;
    data['DocProjectsId'] = this.docProjectsId;
    data['offerItemchek'] = this.offerItemchek;
    data['DocProjectsName'] = this.docProjectsName;
    data['DocClassificationId'] = this.docClassificationId;
    data['ItemType_sale'] = this.itemTypeSale;
    data['DocClassificationName'] = this.docClassificationName;
    data['PatchCodeIsGenerate'] = this.patchCodeIsGenerate;
    data['SQCode'] = this.sQCode;
    data['IsProductFree'] = this.isProductFree;
    data['ProductId'] = this.productId;
    data['ProductGroupGuid'] = this.productGroupGuid;
    data['ProductGuide'] = this.productGuide;
    data['ProductCode'] = this.productCode;
    data['ItemCode'] = this.itemCode;
    data['ProductBarcode'] = this.productBarcode;
    data['Bonus'] = this.bonus;
    data['offerDiscount'] = this.offerDiscount;
    data['strofferDiscount'] = this.strofferDiscount;
    data['Price'] = this.price;
    data['Quantity'] = this.quantity;
    data['TotalPrice'] = this.totalPrice;
    data['TotalPriceAfterVat'] = this.totalPriceAfterVat;
    data['TotalPriceAfterDiscount'] = this.totalPriceAfterDiscount;
    data['UnitDiscount'] = this.unitDiscount;
    data['ExtraDiscountAmount'] = this.extraDiscountAmount;
    data['ExtraDiscountPer'] = this.extraDiscountPer;
    data['Discount'] = this.discount;
    data['DiscountPercent'] = this.discountPercent;
    data['SupplierDiscount'] = this.supplierDiscount;
    data['Vat'] = this.vat;
    data['VatAmount'] = this.vatAmount;
    data['TotalDisc'] = this.totalDisc;
    data['ReturnedQty'] = this.returnedQty;
    data['ClientDesc'] = this.clientDesc;
    data['CorrectWA'] = this.correctWA;
    data['CorrectQty'] = this.correctQty;
    data['ItemID'] = this.itemID;
    data['UniteId'] = this.uniteId;
    data['UniteName'] = this.uniteName;
    data['StoreRowId'] = this.storeRowId;
    data['StoreRowName'] = this.storeRowName;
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
