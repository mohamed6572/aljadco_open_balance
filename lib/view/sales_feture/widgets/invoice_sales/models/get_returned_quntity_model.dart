class GetReturnedQuntity {
  bool? isSuccess;
  num? statusCode;
  String? message;
  GetReturnedQuntityObj? obj;
  dynamic errorMessage;

  GetReturnedQuntity(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  GetReturnedQuntity.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new GetReturnedQuntityObj.fromJson(json['Obj']) : null;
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

class GetReturnedQuntityObj {
  GetReturnedQuntityInvoice? invoice;
  num? docNo;
  List<ItemUnitList>? itemUnitList;
  List<Clients>? clients;

  GetReturnedQuntityObj({this.invoice, this.docNo, this.itemUnitList, this.clients});

  GetReturnedQuntityObj.fromJson(Map<String, dynamic> json) {
    invoice =
    json['invoice'] != null ? new GetReturnedQuntityInvoice.fromJson(json['invoice']) : null;
    docNo = json['docNo'];
    if (json['ItemUnitList'] != null) {
      itemUnitList = <ItemUnitList>[];
      json['ItemUnitList'].forEach((v) {
        itemUnitList!.add(new ItemUnitList.fromJson(v));
      });
    }
    if (json['clients'] != null) {
      clients = <Clients>[];
      json['clients'].forEach((v) {
        clients!.add(new Clients.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.invoice != null) {
      data['invoice'] = this.invoice!.toJson();
    }
    data['docNo'] = this.docNo;
    if (this.itemUnitList != null) {
      data['ItemUnitList'] = this.itemUnitList!.map((v) => v.toJson()).toList();
    }
    if (this.clients != null) {
      data['clients'] = this.clients!.map((v) => v.toJson()).toList();
    }
    return data;
  }
}

class GetReturnedQuntityInvoice {
  bool? isCollectingInvoice;
  dynamic saleInvoiceURLFile;
  dynamic paymentReference;
  num? salesManId;
  bool? isDelivered;
  num? curancyId;
  dynamic salesManName;
  bool? isInvoiceAdded;
  num? tBL022ID;
  num? saleOfferId;
  dynamic saleOfferName;
  dynamic saleOrderId;
  dynamic saleOrderName;
  num? insuranceCompanyId;
  dynamic insuranceCompanyName;
  List<GetReturnedQuntitySaleInvoiceDetails>? saleInvoiceDetails;
  dynamic saleInvNotes;
  dynamic report;
  dynamic uUID;
  num? totalSaleDepts;
  num? spendGoodsId;
  num? posType;
  dynamic banquetDate;
  dynamic driverId;
  dynamic driver;
  num? invoiceThem;
  dynamic visaTrxNo;
  dynamic visaTrxType;
  dynamic saleInvoiceDepts;
  dynamic saleRatingNotes;
  dynamic saleInvoiceDiscounts;
  dynamic isPendingPayment;
  dynamic paymentStatus;
  String? paymentGuid;
  num? tobagoVatAmount;
  bool? saleNotAffectStorage;
  num? otherDisc;
  num? totalInvoiceAfterVatIncluded;
  bool? workByPriceWithVat;
  num? otherPayment;
  num? otherPaymentAccountId;
  dynamic otherPaymentAccountCode;
  dynamic otherPaymentAccountName;
  String? docDate;
  String? billDatereturn;
  num? docNo;
  String? serial;
  num? screenSetingId;
  num? docType;
  String? docGuid;
  num? docProjectId;
  String? docProjectName;
  num? clientType;
  String? clientName;
  num? clientId;
  String? clientGuid;
  num? pricePolicyId;
  dynamic pricePolicyName;
  bool? isMobile;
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
  bool? isIntegratedWithRsd;
  dynamic rsdNotificationId;
  dynamic superVisorId;
  dynamic superVisorName;
  num? id;
  num? no;
  String? guid;
  dynamic nameAr;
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
  String? notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  String? updateFlag;

  GetReturnedQuntityInvoice(
      {this.isCollectingInvoice,
        this.saleInvoiceURLFile,
        this.paymentReference,
        this.salesManId,
        this.isDelivered,
        this.curancyId,
        this.salesManName,
        this.isInvoiceAdded,
        this.tBL022ID,
        this.saleOfferId,
        this.saleOfferName,
        this.saleOrderId,
        this.saleOrderName,
        this.insuranceCompanyId,
        this.insuranceCompanyName,
        this.saleInvoiceDetails,
        this.saleInvNotes,
        this.report,
        this.uUID,
        this.totalSaleDepts,
        this.spendGoodsId,
        this.posType,
        this.banquetDate,
        this.driverId,
        this.driver,
        this.invoiceThem,
        this.visaTrxNo,
        this.visaTrxType,
        this.saleInvoiceDepts,
        this.saleRatingNotes,
        this.saleInvoiceDiscounts,
        this.isPendingPayment,
        this.paymentStatus,
        this.paymentGuid,
        this.tobagoVatAmount,
        this.saleNotAffectStorage,
        this.otherDisc,
        this.totalInvoiceAfterVatIncluded,
        this.workByPriceWithVat,
        this.otherPayment,
        this.otherPaymentAccountId,
        this.otherPaymentAccountCode,
        this.otherPaymentAccountName,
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
        this.updateFlag});

  GetReturnedQuntityInvoice.fromJson(Map<String, dynamic> json) {
    isCollectingInvoice = json['IsCollectingInvoice'];
    saleInvoiceURLFile = json['SaleInvoiceURLFile'];
    paymentReference = json['PaymentReference'];
    salesManId = json['SalesManId'];
    isDelivered = json['IsDelivered'];
    curancyId = json['CurancyId'];
    salesManName = json['SalesManName'];
    isInvoiceAdded = json['IsInvoiceAdded'];
    tBL022ID = json['TBL022ID'];
    saleOfferId = json['SaleOfferId'];
    saleOfferName = json['SaleOfferName'];
    saleOrderId = json['SaleOrderId'];
    saleOrderName = json['SaleOrderName'];
    insuranceCompanyId = json['InsuranceCompanyId'];
    insuranceCompanyName = json['InsuranceCompanyName'];
    if (json['SaleInvoiceDetails'] != null) {
      saleInvoiceDetails = <GetReturnedQuntitySaleInvoiceDetails>[];
      json['SaleInvoiceDetails'].forEach((v) {
        saleInvoiceDetails!.add(new GetReturnedQuntitySaleInvoiceDetails.fromJson(v));
      });
    }
    saleInvNotes = json['SaleInvNotes'];
    report = json['Report'];
    uUID = json['UUID'];
    totalSaleDepts = json['TotalSaleDepts'];
    spendGoodsId = json['SpendGoodsId'];
    posType = json['PosType'];
    banquetDate = json['BanquetDate'];
    driverId = json['DriverId'];
    driver = json['Driver'];
    invoiceThem = json['InvoiceThem'];
    visaTrxNo = json['VisaTrxNo'];
    visaTrxType = json['VisaTrxType'];
    saleInvoiceDepts = json['SaleInvoiceDepts'];
    saleRatingNotes = json['SaleRatingNotes'];
    saleInvoiceDiscounts = json['SaleInvoiceDiscounts'];
    isPendingPayment = json['IsPendingPayment'];
    paymentStatus = json['PaymentStatus'];
    paymentGuid = json['PaymentGuid'];
    tobagoVatAmount = json['TobagoVatAmount'];
    saleNotAffectStorage = json['SaleNotAffectStorage'];
    otherDisc = json['OtherDisc'];
    totalInvoiceAfterVatIncluded = json['TotalInvoiceAfterVatIncluded'];
    workByPriceWithVat = json['WorkByPriceWithVat'];
    otherPayment = json['OtherPayment'];
    otherPaymentAccountId = json['OtherPaymentAccountId'];
    otherPaymentAccountCode = json['OtherPaymentAccountCode'];
    otherPaymentAccountName = json['OtherPaymentAccountName'];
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
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsCollectingInvoice'] = this.isCollectingInvoice;
    data['SaleInvoiceURLFile'] = this.saleInvoiceURLFile;
    data['PaymentReference'] = this.paymentReference;
    data['SalesManId'] = this.salesManId;
    data['IsDelivered'] = this.isDelivered;
    data['CurancyId'] = this.curancyId;
    data['SalesManName'] = this.salesManName;
    data['IsInvoiceAdded'] = this.isInvoiceAdded;
    data['TBL022ID'] = this.tBL022ID;
    data['SaleOfferId'] = this.saleOfferId;
    data['SaleOfferName'] = this.saleOfferName;
    data['SaleOrderId'] = this.saleOrderId;
    data['SaleOrderName'] = this.saleOrderName;
    data['InsuranceCompanyId'] = this.insuranceCompanyId;
    data['InsuranceCompanyName'] = this.insuranceCompanyName;
    if (this.saleInvoiceDetails != null) {
      data['SaleInvoiceDetails'] =
          this.saleInvoiceDetails!.map((v) => v.toJson()).toList();
    }
    data['SaleInvNotes'] = this.saleInvNotes;
    data['Report'] = this.report;
    data['UUID'] = this.uUID;
    data['TotalSaleDepts'] = this.totalSaleDepts;
    data['SpendGoodsId'] = this.spendGoodsId;
    data['PosType'] = this.posType;
    data['BanquetDate'] = this.banquetDate;
    data['DriverId'] = this.driverId;
    data['Driver'] = this.driver;
    data['InvoiceThem'] = this.invoiceThem;
    data['VisaTrxNo'] = this.visaTrxNo;
    data['VisaTrxType'] = this.visaTrxType;
    data['SaleInvoiceDepts'] = this.saleInvoiceDepts;
    data['SaleRatingNotes'] = this.saleRatingNotes;
    data['SaleInvoiceDiscounts'] = this.saleInvoiceDiscounts;
    data['IsPendingPayment'] = this.isPendingPayment;
    data['PaymentStatus'] = this.paymentStatus;
    data['PaymentGuid'] = this.paymentGuid;
    data['TobagoVatAmount'] = this.tobagoVatAmount;
    data['SaleNotAffectStorage'] = this.saleNotAffectStorage;
    data['OtherDisc'] = this.otherDisc;
    data['TotalInvoiceAfterVatIncluded'] = this.totalInvoiceAfterVatIncluded;
    data['WorkByPriceWithVat'] = this.workByPriceWithVat;
    data['OtherPayment'] = this.otherPayment;
    data['OtherPaymentAccountId'] = this.otherPaymentAccountId;
    data['OtherPaymentAccountCode'] = this.otherPaymentAccountCode;
    data['OtherPaymentAccountName'] = this.otherPaymentAccountName;
    data['DocDate'] = this.docDate;
    data['BillDatereturn'] = this.billDatereturn;
    data['DocNo'] = this.docNo;
    data['serial'] = this.serial;
    data['ScreenSetingId'] = this.screenSetingId;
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
    data['IsMobile'] = this.isMobile;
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
    data['IsIntegratedWithRsd'] = this.isIntegratedWithRsd;
    data['RsdNotificationId'] = this.rsdNotificationId;
    data['SuperVisorId'] = this.superVisorId;
    data['SuperVisorName'] = this.superVisorName;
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

class GetReturnedQuntitySaleInvoiceDetails {
  String? docDate;
  num? saleInvoiceId;
  num? docProjectsId;
  dynamic spentQty;
  num? offerItemchek;
  dynamic docProjectsName;
  num? docClassificationId;
  num? itemTypeSale;
  num? priceIncludeVat;
  num? weight;
  dynamic docClassificationName;
  bool? patchCodeIsGenerate;
  dynamic sQCode;
  bool? isProductFree;
  bool? isHasBonus;
  bool? isProductBonus;
  num? tobagoVat;
  num? tobagoVatAmount;
  num? productId;
  String? productGroupGuid;
  String? productGuide;
  String? productCode;
  String? itemCode;
  dynamic productBarcode;
  dynamic productGtin;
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
  String? uniteName;
  num? storeRowId;
  dynamic storeRowName;
  dynamic patchCode;
  String? expirationDate;
  num? count;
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

  GetReturnedQuntitySaleInvoiceDetails(
      {this.docDate,
        this.saleInvoiceId,
        this.docProjectsId,
        this.spentQty,
        this.offerItemchek,
        this.docProjectsName,
        this.docClassificationId,
        this.itemTypeSale,
        this.priceIncludeVat,
        this.weight,
        this.docClassificationName,
        this.patchCodeIsGenerate,
        this.sQCode,
        this.isProductFree,
        this.isHasBonus,
        this.isProductBonus,
        this.tobagoVat,
        this.tobagoVatAmount,
        this.productId,
        this.productGroupGuid,
        this.productGuide,
        this.productCode,
        this.itemCode,
        this.productBarcode,
        this.productGtin,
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
        this.count,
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

  GetReturnedQuntitySaleInvoiceDetails.fromJson(Map<String, dynamic> json) {
    docDate = json['DocDate'];
    saleInvoiceId = json['SaleInvoiceId'];
    docProjectsId = json['DocProjectsId'];
    spentQty = json['SpentQty'];
    offerItemchek = json['offerItemchek'];
    docProjectsName = json['DocProjectsName'];
    docClassificationId = json['DocClassificationId'];
    itemTypeSale = json['ItemType_sale'];
    priceIncludeVat = json['PriceIncludeVat'];
    weight = json['Weight'];
    docClassificationName = json['DocClassificationName'];
    patchCodeIsGenerate = json['PatchCodeIsGenerate'];
    sQCode = json['SQCode'];
    isProductFree = json['IsProductFree'];
    isHasBonus = json['IsHasBonus'];
    isProductBonus = json['IsProductBonus'];
    tobagoVat = json['TobagoVat'];
    tobagoVatAmount = json['TobagoVatAmount'];
    productId = json['ProductId'];
    productGroupGuid = json['ProductGroupGuid'];
    productGuide = json['ProductGuide'];
    productCode = json['ProductCode'];
    itemCode = json['ItemCode'];
    productBarcode = json['ProductBarcode'];
    productGtin = json['ProductGtin'];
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
    count = json['Count'];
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
    data['SpentQty'] = this.spentQty;
    data['offerItemchek'] = this.offerItemchek;
    data['DocProjectsName'] = this.docProjectsName;
    data['DocClassificationId'] = this.docClassificationId;
    data['ItemType_sale'] = this.itemTypeSale;
    data['PriceIncludeVat'] = this.priceIncludeVat;
    data['Weight'] = this.weight;
    data['DocClassificationName'] = this.docClassificationName;
    data['PatchCodeIsGenerate'] = this.patchCodeIsGenerate;
    data['SQCode'] = this.sQCode;
    data['IsProductFree'] = this.isProductFree;
    data['IsHasBonus'] = this.isHasBonus;
    data['IsProductBonus'] = this.isProductBonus;
    data['TobagoVat'] = this.tobagoVat;
    data['TobagoVatAmount'] = this.tobagoVatAmount;
    data['ProductId'] = this.productId;
    data['ProductGroupGuid'] = this.productGroupGuid;
    data['ProductGuide'] = this.productGuide;
    data['ProductCode'] = this.productCode;
    data['ItemCode'] = this.itemCode;
    data['ProductBarcode'] = this.productBarcode;
    data['ProductGtin'] = this.productGtin;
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
    data['Count'] = this.count;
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

class ItemUnitList {
  String? code;
  num? unitId;
  String? unitName;
  String? unitCode;
  String? manualCode;
  dynamic barcode;
  dynamic gtin;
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
  dynamic description;
  dynamic howToUse;
  dynamic specifications;
  dynamic opinions;
  dynamic modelType;
  dynamic model;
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
  dynamic updateFlag;

  ItemUnitList(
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

  ItemUnitList.fromJson(Map<String, dynamic> json) {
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

class Clients {
  String? taxNo;
  String? clientCode;
  String? docNo;
  String? commercialNo;
  bool? vatClient;
  bool? isDefault;
  num? nationalityId;
  String? title;
  String? phoneNo;
  String? address;
  num? tBL016ID;
  num? defaultDiscPer;
  num? totalSales;
  num? totalCash;
  num? totalDebt;
  num? debt;
  String? privateCoding;
  num? priceType;
  num? handlingCondition;
  num? termSale;
  num? delegate;
  num? region;
  num? customerRatings;
  num? customerGroups;
  String? customerGroupName;
  String? nationalID;
  String? firstDate;
  num? creditDays;
  num? batchesNumber;
  String? creditNotes;
  num? salesManId;
  String? salesManName;
  num? pricePolicyId;
  String? pricePolicyName;
  bool? isSubClient;
  num? mainClientId;
  String? mainClientName;
  String? nationalAddress;
  String? specialNumber;
  String? street;
  String? district;
  String? governorate;
  String? mainCode;
  bool? excelflag;
  bool? isCollectTypeByInvoice;
  bool? clientAsSupplier;
  num? supplierGroups;
  String? supplierGuid;
  dynamic clientNewGuid;
  String? email;
  String? facebook;
  String? whatsapp;
  String? website;
  String? latitude;
  String? longitude;
  bool? isMobile;
  bool? isClient;
  String? citySubdivisionName;
  String? cityName;
  String? postalZone;
  String? countrySubentity;
  String? countryCode;
  String? buildingNumber;
  String? additionalStreetName;
  dynamic otherId;
  dynamic nat;
  String? clientsAccount;
  num? clientsAccountID;
  String? clientsAccountName;
  String? clientsAccountCode;
  bool? prescriptionGlasses;
  String? rSph;
  String? lSph;
  String? rCyl;
  String? lCyl;
  num? statuesId;
  num? residentCount;
  num? paymentType;
  dynamic clientNotes;
  dynamic clientSalesmen;
  dynamic clientMeeting;
  dynamic clientComments;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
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
  String? notes;
  String? cancelDate;
  dynamic modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  Clients(
      {this.taxNo,
        this.clientCode,
        this.docNo,
        this.commercialNo,
        this.vatClient,
        this.isDefault,
        this.nationalityId,
        this.title,
        this.phoneNo,
        this.address,
        this.tBL016ID,
        this.defaultDiscPer,
        this.totalSales,
        this.totalCash,
        this.totalDebt,
        this.debt,
        this.privateCoding,
        this.priceType,
        this.handlingCondition,
        this.termSale,
        this.delegate,
        this.region,
        this.customerRatings,
        this.customerGroups,
        this.customerGroupName,
        this.nationalID,
        this.firstDate,
        this.creditDays,
        this.batchesNumber,
        this.creditNotes,
        this.salesManId,
        this.salesManName,
        this.pricePolicyId,
        this.pricePolicyName,
        this.isSubClient,
        this.mainClientId,
        this.mainClientName,
        this.nationalAddress,
        this.specialNumber,
        this.street,
        this.district,
        this.governorate,
        this.mainCode,
        this.excelflag,
        this.isCollectTypeByInvoice,
        this.clientAsSupplier,
        this.supplierGroups,
        this.supplierGuid,
        this.clientNewGuid,
        this.email,
        this.facebook,
        this.whatsapp,
        this.website,
        this.latitude,
        this.longitude,
        this.isMobile,
        this.isClient,
        this.citySubdivisionName,
        this.cityName,
        this.postalZone,
        this.countrySubentity,
        this.countryCode,
        this.buildingNumber,
        this.additionalStreetName,
        this.otherId,
        this.nat,
        this.clientsAccount,
        this.clientsAccountID,
        this.clientsAccountName,
        this.clientsAccountCode,
        this.prescriptionGlasses,
        this.rSph,
        this.lSph,
        this.rCyl,
        this.lCyl,
        this.statuesId,
        this.residentCount,
        this.paymentType,
        this.clientNotes,
        this.clientSalesmen,
        this.clientMeeting,
        this.clientComments,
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

  Clients.fromJson(Map<String, dynamic> json) {
    taxNo = json['TaxNo'];
    clientCode = json['ClientCode'];
    docNo = json['DocNo'];
    commercialNo = json['CommercialNo'];
    vatClient = json['VatClient'];
    isDefault = json['IsDefault'];
    nationalityId = json['NationalityId'];
    title = json['Title'];
    phoneNo = json['PhoneNo'];
    address = json['Address'];
    tBL016ID = json['TBL016ID'];
    defaultDiscPer = json['DefaultDiscPer'];
    totalSales = json['TotalSales'];
    totalCash = json['TotalCash'];
    totalDebt = json['TotalDebt'];
    debt = json['Debt'];
    privateCoding = json['privateCoding'];
    priceType = json['priceType'];
    handlingCondition = json['handlingCondition'];
    termSale = json['TermSale'];
    delegate = json['Delegate'];
    region = json['Region'];
    customerRatings = json['CustomerRatings'];
    customerGroups = json['CustomerGroups'];
    customerGroupName = json['CustomerGroupName'];
    nationalID = json['NationalID'];
    firstDate = json['FirstDate'];
    creditDays = json['CreditDays'];
    batchesNumber = json['BatchesNumber'];
    creditNotes = json['CreditNotes'];
    salesManId = json['SalesManId'];
    salesManName = json['SalesManName'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
    isSubClient = json['IsSubClient'];
    mainClientId = json['MainClientId'];
    mainClientName = json['MainClientName'];
    nationalAddress = json['NationalAddress'];
    specialNumber = json['SpecialNumber'];
    street = json['Street'];
    district = json['District'];
    governorate = json['Governorate'];
    mainCode = json['MainCode'];
    excelflag = json['Excelflag'];
    isCollectTypeByInvoice = json['IsCollectTypeByInvoice'];
    clientAsSupplier = json['ClientAsSupplier'];
    supplierGroups = json['SupplierGroups'];
    supplierGuid = json['SupplierGuid'];
    clientNewGuid = json['ClientNewGuid'];
    email = json['Email'];
    facebook = json['Facebook'];
    whatsapp = json['Whatsapp'];
    website = json['Website'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    isMobile = json['isMobile'];
    isClient = json['IsClient'];
    citySubdivisionName = json['CitySubdivisionName'];
    cityName = json['CityName'];
    postalZone = json['PostalZone'];
    countrySubentity = json['CountrySubentity'];
    countryCode = json['CountryCode'];
    buildingNumber = json['BuildingNumber'];
    additionalStreetName = json['AdditionalStreetName'];
    otherId = json['OtherId'];
    nat = json['Nat'];
    clientsAccount = json['ClientsAccount'];
    clientsAccountID = json['ClientsAccountID'];
    clientsAccountName = json['ClientsAccountName'];
    clientsAccountCode = json['ClientsAccountCode'];
    prescriptionGlasses = json['PrescriptionGlasses'];
    rSph = json['RSph'];
    lSph = json['LSph'];
    rCyl = json['RCyl'];
    lCyl = json['LCyl'];
    statuesId = json['StatuesId'];
    residentCount = json['ResidentCount'];
    paymentType = json['PaymentType'];
    clientNotes = json['ClientNotes'];
    clientSalesmen = json['ClientSalesmen'];
    clientMeeting = json['ClientMeeting'];
    clientComments = json['ClientComments'];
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
    data['TaxNo'] = this.taxNo;
    data['ClientCode'] = this.clientCode;
    data['DocNo'] = this.docNo;
    data['CommercialNo'] = this.commercialNo;
    data['VatClient'] = this.vatClient;
    data['IsDefault'] = this.isDefault;
    data['NationalityId'] = this.nationalityId;
    data['Title'] = this.title;
    data['PhoneNo'] = this.phoneNo;
    data['Address'] = this.address;
    data['TBL016ID'] = this.tBL016ID;
    data['DefaultDiscPer'] = this.defaultDiscPer;
    data['TotalSales'] = this.totalSales;
    data['TotalCash'] = this.totalCash;
    data['TotalDebt'] = this.totalDebt;
    data['Debt'] = this.debt;
    data['privateCoding'] = this.privateCoding;
    data['priceType'] = this.priceType;
    data['handlingCondition'] = this.handlingCondition;
    data['TermSale'] = this.termSale;
    data['Delegate'] = this.delegate;
    data['Region'] = this.region;
    data['CustomerRatings'] = this.customerRatings;
    data['CustomerGroups'] = this.customerGroups;
    data['CustomerGroupName'] = this.customerGroupName;
    data['NationalID'] = this.nationalID;
    data['FirstDate'] = this.firstDate;
    data['CreditDays'] = this.creditDays;
    data['BatchesNumber'] = this.batchesNumber;
    data['CreditNotes'] = this.creditNotes;
    data['SalesManId'] = this.salesManId;
    data['SalesManName'] = this.salesManName;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
    data['IsSubClient'] = this.isSubClient;
    data['MainClientId'] = this.mainClientId;
    data['MainClientName'] = this.mainClientName;
    data['NationalAddress'] = this.nationalAddress;
    data['SpecialNumber'] = this.specialNumber;
    data['Street'] = this.street;
    data['District'] = this.district;
    data['Governorate'] = this.governorate;
    data['MainCode'] = this.mainCode;
    data['Excelflag'] = this.excelflag;
    data['IsCollectTypeByInvoice'] = this.isCollectTypeByInvoice;
    data['ClientAsSupplier'] = this.clientAsSupplier;
    data['SupplierGroups'] = this.supplierGroups;
    data['SupplierGuid'] = this.supplierGuid;
    data['ClientNewGuid'] = this.clientNewGuid;
    data['Email'] = this.email;
    data['Facebook'] = this.facebook;
    data['Whatsapp'] = this.whatsapp;
    data['Website'] = this.website;
    data['Latitude'] = this.latitude;
    data['Longitude'] = this.longitude;
    data['isMobile'] = this.isMobile;
    data['IsClient'] = this.isClient;
    data['CitySubdivisionName'] = this.citySubdivisionName;
    data['CityName'] = this.cityName;
    data['PostalZone'] = this.postalZone;
    data['CountrySubentity'] = this.countrySubentity;
    data['CountryCode'] = this.countryCode;
    data['BuildingNumber'] = this.buildingNumber;
    data['AdditionalStreetName'] = this.additionalStreetName;
    data['OtherId'] = this.otherId;
    data['Nat'] = this.nat;
    data['ClientsAccount'] = this.clientsAccount;
    data['ClientsAccountID'] = this.clientsAccountID;
    data['ClientsAccountName'] = this.clientsAccountName;
    data['ClientsAccountCode'] = this.clientsAccountCode;
    data['PrescriptionGlasses'] = this.prescriptionGlasses;
    data['RSph'] = this.rSph;
    data['LSph'] = this.lSph;
    data['RCyl'] = this.rCyl;
    data['LCyl'] = this.lCyl;
    data['StatuesId'] = this.statuesId;
    data['ResidentCount'] = this.residentCount;
    data['PaymentType'] = this.paymentType;
    data['ClientNotes'] = this.clientNotes;
    data['ClientSalesmen'] = this.clientSalesmen;
    data['ClientMeeting'] = this.clientMeeting;
    data['ClientComments'] = this.clientComments;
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
class ReturnedQuntityResponce {
  bool? isSuccess;
  num? statusCode;
  String? message;
  dynamic errorMessage;

  ReturnedQuntityResponce(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.errorMessage});

  ReturnedQuntityResponce.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    errorMessage = json['ErrorMessage'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['IsSuccess'] = this.isSuccess;
    data['StatusCode'] = this.statusCode;
    data['Message'] = this.message;

    data['ErrorMessage'] = this.errorMessage;
    return data;
  }
}
