class CreateSaleOrderResponce {
  bool? isSuccess;
  int? statusCode;
  String? message;
  Obj? obj;
  String? errorMessage;

  CreateSaleOrderResponce({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory CreateSaleOrderResponce.fromJson(Map<String, dynamic> json) {
    return CreateSaleOrderResponce(
      isSuccess: json['IsSuccess'],
      statusCode: json['StatusCode'],
      message: json['Message'],
      obj: json['Obj'] != null ? Obj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "IsSuccess": isSuccess,
      "StatusCode": statusCode,
      "Message": message,
      "Obj": obj?.toJson(),
      "ErrorMessage": errorMessage,
    };
  }
}

class Obj {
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
  String? qrCode;
  double? totalInvoiceDu;
  double? totalDiscafterVat;
  double? exchangePrice;
  double? equalvment;
  bool? isStoreRow;
  bool? isIntegratedWithRsd;
  String? rsdNotificationId;
  int? superVisorId;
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

  Obj({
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
    this.qrCode,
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

  factory Obj.fromJson(Map<String, dynamic> json) {
    return Obj(
      saleOfferPriceId: json['SaleOfferPriceId'],
      saleOrderName: json['SaleOrderName'],
      saleOrderDetails: json['SaleOrderDetails'] != null
          ? List<SaleOrderDetails>.from(json['SaleOrderDetails']
          .map((x) => SaleOrderDetails.fromJson(x)))
          : null,
      docDate: json['DocDate'],
      billDatereturn: json['BillDatereturn'],
      docNo: json['DocNo'],
      serial: json['serial'],
      screenSetingId: json['ScreenSetingId'],
      docType: json['DocType'],
      docGuid: json['DocGuid'],
      docProjectId: json['DocProjectId'],
      docProjectName: json['DocProjectName'],
      clientType: json['ClientType'],
      clientName: json['ClientName'],
      clientId: json['ClientId'],
      clientGuid: json['ClientGuid'],
      pricePolicyId: json['PricePolicyId'],
      pricePolicyName: json['PricePolicyName'],
      isMobile: json['IsMobile'],
      storeId: json['StoreId'],
      storeName: json['StoreName'],
      storeGuid: json['StoreGuid'],
      totalInvoice: (json['TotalInvoice'] as num?)?.toDouble(),
      totalDisc: (json['TotalDisc'] as num?)?.toDouble(),
      extraDisc: (json['ExtraDisc'] as num?)?.toDouble(),
      totalInvoiceAfterDisc: (json['TotalInvoiceAfterDisc'] as num?)?.toDouble(),
      totalInvoiceVatAmount: (json['TotalInvoiceVatAmount'] as num?)?.toDouble(),
      totalInvoiceAfterVat: (json['TotalInvoiceAfterVat'] as num?)?.toDouble(),
      totalInvoiceGross: (json['TotalInvoiceGross'] as num?)?.toDouble(),
      totalDiscRate: (json['TotalDiscRate'] as num?)?.toDouble(),
      totalVatRate: (json['TotalVatRate'] as num?)?.toDouble(),
      cash: (json['Cash'] as num?)?.toDouble(),
      visa: (json['Visa'] as num?)?.toDouble(),
      debt: (json['Debt'] as num?)?.toDouble(),
      cashSecondCurrency: (json['CashSecondCurrency'] as num?)?.toDouble(),
      visaSecondCurrency: (json['VisaSecondCurrency'] as num?)?.toDouble(),
      debtSecondCurrency: (json['DebtSecondCurrency'] as num?)?.toDouble(),
      paymentType: json['PaymentType'],
      bankId: json['BankId'],
      bankName: json['BankName'],
      bankGuid: json['BankGuid'],
      userId: json['UserId'],
      shiftId: json['ShiftId'],
      treasuryId: json['TreasuryId'],
      treasuryName: json['TreasuryName'],
      costCenterId: json['CostCenterId'],
      costCenterGuid: json['CostCenterGuid'],
      costCenterName: json['CostCenterName'],
      qrCode: json['QRCode'],
      totalInvoiceDu: (json['TotalInvoiceDu'] as num?)?.toDouble(),
      totalDiscafterVat: (json['TotalDiscafterVat'] as num?)?.toDouble(),
      exchangePrice: (json['ExchangePrice'] as num?)?.toDouble(),
      equalvment: (json['equalvment'] as num?)?.toDouble(),
      isStoreRow: json['IsStoreRow'],
      isIntegratedWithRsd: json['IsIntegratedWithRsd'],
      rsdNotificationId: json['RsdNotificationId'],
      superVisorId: json['SuperVisorId'],
      superVisorName: json['SuperVisorName'],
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
      "SaleOfferPriceId": saleOfferPriceId,
      "SaleOrderName": saleOrderName,
      "SaleOrderDetails":
      saleOrderDetails?.map((e) => e.toJson()).toList(),
      "DocDate": docDate,
      "BillDatereturn": billDatereturn,
      "DocNo": docNo,
      "serial": serial,
      "ScreenSetingId": screenSetingId,
      "DocType": docType,
      "DocGuid": docGuid,
      "DocProjectId": docProjectId,
      "DocProjectName": docProjectName,
      "ClientType": clientType,
      "ClientName": clientName,
      "ClientId": clientId,
      "ClientGuid": clientGuid,
      "PricePolicyId": pricePolicyId,
      "PricePolicyName": pricePolicyName,
      "IsMobile": isMobile,
      "StoreId": storeId,
      "StoreName": storeName,
      "StoreGuid": storeGuid,
      "TotalInvoice": totalInvoice,
      "TotalDisc": totalDisc,
      "ExtraDisc": extraDisc,
      "TotalInvoiceAfterDisc": totalInvoiceAfterDisc,
      "TotalInvoiceVatAmount": totalInvoiceVatAmount,
      "TotalInvoiceAfterVat": totalInvoiceAfterVat,
      "TotalInvoiceGross": totalInvoiceGross,
      "TotalDiscRate": totalDiscRate,
      "TotalVatRate": totalVatRate,
      "Cash": cash,
      "Visa": visa,
      "Debt": debt,
      "CashSecondCurrency": cashSecondCurrency,
      "VisaSecondCurrency": visaSecondCurrency,
      "DebtSecondCurrency": debtSecondCurrency,
      "PaymentType": paymentType,
      "BankId": bankId,
      "BankName": bankName,
      "BankGuid": bankGuid,
      "UserId": userId,
      "ShiftId": shiftId,
      "TreasuryId": treasuryId,
      "TreasuryName": treasuryName,
      "CostCenterId": costCenterId,
      "CostCenterGuid": costCenterGuid,
      "CostCenterName": costCenterName,
      "QRCode": qrCode,
      "TotalInvoiceDu": totalInvoiceDu,
      "TotalDiscafterVat": totalDiscafterVat,
      "ExchangePrice": exchangePrice,
      "equalvment": equalvment,
      "IsStoreRow": isStoreRow,
      "IsIntegratedWithRsd": isIntegratedWithRsd,
      "RsdNotificationId": rsdNotificationId,
      "SuperVisorId": superVisorId,
      "SuperVisorName": superVisorName,
      "Id": id,
      "No": no,
      "Guid": guid,
      "NameAr": nameAr,
      "NameEn": nameEn,
      "BranchId": branchId,
      "BranchName": branchName,
      "CompanyId": companyId,
      "CompanyName": companyName,
      "DocRefGuid": docRefGuid,
      "IsActive": isActive,
      "CreatedDate": createdDate,
      "CreatedBy": createdBy,
      "IsUpdated": isUpdated,
      "LastUpdatedBy": lastUpdatedBy,
      "LastUpdatedDate": lastUpdatedDate,
      "UpdatedCount": updatedCount,
      "IsCanceled": isCanceled,
      "CancelById": cancelById,
      "CancelBy": cancelBy,
      "Notes": notes,
      "CancelDate": cancelDate,
      "ModifyById": modifyById,
      "ModifyByName": modifyByName,
      "LastModifiedDate": lastModifiedDate,
      "ModifyCount": modifyCount,
      "updateFlag": updateFlag,
    };
  }
}

class SaleOrderDetails {
  int? id;
  int? productId;
  String? productBarcode;
  String? itemCode;
  String? nameAr;
  String? nameEn;
  double? price;
  double? quantity;
  double? totalPrice;
  double? totalPriceAfterVat;
  double? totalPriceAfterDiscount;
  double? vat;
  double? vatAmount;
  double? discount;
  double? discountPercent;
  int? uniteId;
  String? uniteName;

  SaleOrderDetails({
    this.id,
    this.productId,
    this.productBarcode,
    this.itemCode,
    this.nameAr,
    this.nameEn,
    this.price,
    this.quantity,
    this.totalPrice,
    this.totalPriceAfterVat,
    this.totalPriceAfterDiscount,
    this.vat,
    this.vatAmount,
    this.discount,
    this.discountPercent,
    this.uniteId,
    this.uniteName,
  });

  factory SaleOrderDetails.fromJson(Map<String, dynamic> json) {
    return SaleOrderDetails(
      id: json['Id'],
      productId: json['ProductId'],
      productBarcode: json['ProductBarcode'],
      itemCode: json['ItemCode'],
      nameAr: json['NameAr'],
      nameEn: json['NameEn'],
      price: (json['Price'] as num?)?.toDouble(),
      quantity: (json['Quantity'] as num?)?.toDouble(),
      totalPrice: (json['TotalPrice'] as num?)?.toDouble(),
      totalPriceAfterVat: (json['TotalPriceAfterVat'] as num?)?.toDouble(),
      totalPriceAfterDiscount:
      (json['TotalPriceAfterDiscount'] as num?)?.toDouble(),
      vat: (json['Vat'] as num?)?.toDouble(),
      vatAmount: (json['VatAmount'] as num?)?.toDouble(),
      discount: (json['Discount'] as num?)?.toDouble(),
      discountPercent: (json['DiscountPercent'] as num?)?.toDouble(),
      uniteId: json['UniteId'],
      uniteName: json['UniteName'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "Id": id,
      "ProductId": productId,
      "ProductBarcode": productBarcode,
      "ItemCode": itemCode,
      "NameAr": nameAr,
      "NameEn": nameEn,
      "Price": price,
      "Quantity": quantity,
      "TotalPrice": totalPrice,
      "TotalPriceAfterVat": totalPriceAfterVat,
      "TotalPriceAfterDiscount": totalPriceAfterDiscount,
      "Vat": vat,
      "VatAmount": vatAmount,
      "Discount": discount,
      "DiscountPercent": discountPercent,
      "UniteId": uniteId,
      "UniteName": uniteName,
    };
  }
}