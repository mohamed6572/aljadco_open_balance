class ClientAndCompanyDataModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  ClientAndCompanyDataObj? obj;
  dynamic errorMessage;

  ClientAndCompanyDataModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ClientAndCompanyDataModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ClientAndCompanyDataObj.fromJson(json['Obj']) : null;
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

class ClientAndCompanyDataObj {
  ClientAndCompanyData? client;
  dynamic supplier;
  String? companyImagePath;
  String? companyImage;
  String? companyName;
  Branch? branch;
  Branch? invoiceBranch;
  OfferPriceBranch? offerPriceBranch;
  OfferPriceBranch? saleOrderBranch;
  OfferPriceBranch? saleInvoiceReturnBranch;

  ClientAndCompanyDataObj(
      {this.client,
        this.supplier,
        this.companyImagePath,
        this.companyImage,
        this.companyName,
        this.branch,
        this.invoiceBranch,
        this.offerPriceBranch,
        this.saleOrderBranch,
        this.saleInvoiceReturnBranch});

  ClientAndCompanyDataObj.fromJson(Map<String, dynamic> json) {
    client =
    json['client'] != null ? new ClientAndCompanyData.fromJson(json['client']) : null;
    supplier = json['supplier'];
    companyImagePath = json['companyImagePath'];
    companyImage = json['companyImage'];
    companyName = json['companyName'];
    branch =
    json['branch'] != null ? new Branch.fromJson(json['branch']) : null;
    invoiceBranch = json['invoiceBranch'] != null
        ? new Branch.fromJson(json['invoiceBranch'])
        : null;
    offerPriceBranch = json['offerPriceBranch'] != null
        ? new OfferPriceBranch.fromJson(json['offerPriceBranch'])
        : null;
    saleOrderBranch = json['saleOrderBranch'] != null
        ? new OfferPriceBranch.fromJson(json['saleOrderBranch'])
        : null;
    saleInvoiceReturnBranch = json['saleInvoiceReturnBranch'] != null
        ? new OfferPriceBranch.fromJson(json['saleInvoiceReturnBranch'])
        : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.client != null) {
      data['client'] = this.client!.toJson();
    }
    data['supplier'] = this.supplier;
    data['companyImagePath'] = this.companyImagePath;
    data['companyImage'] = this.companyImage;
    data['companyName'] = this.companyName;
    if (this.branch != null) {
      data['branch'] = this.branch!.toJson();
    }
    if (this.invoiceBranch != null) {
      data['invoiceBranch'] = this.invoiceBranch!.toJson();
    }
    if (this.offerPriceBranch != null) {
      data['offerPriceBranch'] = this.offerPriceBranch!.toJson();
    }
    if (this.saleOrderBranch != null) {
      data['saleOrderBranch'] = this.saleOrderBranch!.toJson();
    }
    if (this.saleInvoiceReturnBranch != null) {
      data['saleInvoiceReturnBranch'] = this.saleInvoiceReturnBranch!.toJson();
    }
    return data;
  }
}

class ClientAndCompanyData {
  String? taxNo;
  String? clientCode;
  String? docNo;
  String? commercialNo;
  bool? vatClient;
  bool? isDefault;
  dynamic nationalityId;
  dynamic title;
  dynamic phoneNo;
  String? address;
  num? tBL016ID;
  num? defaultDiscPer;
  num? totalSales;
  num? totalCash;
  num? totalDebt;
  num? debt;
  dynamic privateCoding;
  num? priceType;
  num? handlingCondition;
  num? termSale;
  num? delegate;
  num? region;
  num? customerRatings;
  num? customerGroups;
  String? customerGroupName;
  dynamic nationalID;
  String? firstDate;
  num? creditDays;
  num? batchesNumber;
  dynamic creditNotes;
  num? salesManId;
  dynamic salesManName;
  num? pricePolicyId;
  dynamic pricePolicyName;
  bool? isSubClient;
  num? mainClientId;
  dynamic mainClientName;
  String? nationalAddress;
  dynamic specialNumber;
  dynamic street;
  dynamic district;
  dynamic governorate;
  dynamic mainCode;
  bool? excelflag;
  bool? isCollectTypeByInvoice;
  bool? clientAsSupplier;
  num? supplierGroups;
  String? supplierGuid;
  dynamic clientNewGuid;
  dynamic email;
  dynamic facebook;
  dynamic whatsapp;
  dynamic website;
  String? latitude;
  String? longitude;
  bool? isMobile;
  bool? isClient;
  dynamic citySubdivisionName;
  dynamic cityName;
  dynamic cityId;
  dynamic postalZone;
  dynamic countrySubentity;
  dynamic countryCode;
  dynamic buildingNumber;
  dynamic additionalStreetName;
  dynamic otherId;
  dynamic nat;
  dynamic clientsAccount;
  num? clientsAccountID;
  dynamic clientsAccountName;
  dynamic clientsAccountCode;
  dynamic prescriptionGlasses;
  dynamic rSph;
  dynamic lSph;
  dynamic rCyl;
  dynamic lCyl;
  num? statuesId;
  dynamic residentCount;
  dynamic paymentType;
  num? clientCategoryId;
  String? clientCategoryName;
  dynamic clientSalesmen;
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

  ClientAndCompanyData(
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
        this.cityId,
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
        this.clientCategoryId,
        this.clientCategoryName,
        this.clientSalesmen,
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

  ClientAndCompanyData.fromJson(Map<String, dynamic> json) {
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
    cityId = json['CityId'];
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
    clientCategoryId = json['ClientCategoryId'];
    clientCategoryName = json['ClientCategoryName'];
    clientSalesmen = json['ClientSalesmen'];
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
    data['CityId'] = this.cityId;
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
    data['ClientCategoryId'] = this.clientCategoryId;
    data['ClientCategoryName'] = this.clientCategoryName;
    data['ClientSalesmen'] = this.clientSalesmen;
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

class Branch {
  dynamic branchLogo;
  dynamic branchSignature;
  String? phoneNo;
  String? commercialNo;
  bool? roundToTwoNumbers;
  bool? roundInBuy;
  String? taxNo;
  String? roomNo;
  String? postalZone;
  String? postalBox;
  String? nationalAddress;
  String? address;
  num? invoiceThem;
  dynamic invoiceThemList;
  num? barCodeStart;
  num? barCodeLength;
  num? qtyStart;
  num? qtyLength;
  num? qtySeparator;
  dynamic realStatePeriodNo;
  num? priceStart;
  num? priceLength;
  num? priceSeparator;
  bool? transferWithPrice;
  bool? zakatAuthority;
  bool? isMustOpenShift;
  String? schemeId;
  String? registrationName;
  String? streetName;
  String? additionalStreetName;
  String? buildingNumber;
  String? plotIdentification;
  String? cityName;
  String? countrySubentity;
  String? citySubdivisionName;
  dynamic industry;
  num? environmentMode;
  dynamic oTP;
  bool? sellingWithPricePolicy;
  num? pricePolicyId;
  dynamic pricePolicyName;
  dynamic licenseNo;
  num? activityType;
  dynamic saleSymbole;
  num? saleNumber;
  dynamic buySymbole;
  num? buyNumber;
  dynamic transferSymbole;
  num? transferNumber;
  dynamic treasurInSymbole;
  num? treasurInNumber;
  dynamic treasurOutSymbole;
  num? treasurOutNumber;
  bool? saleByMinus;
  bool? workWithRestaurants;
  bool? showSalaryToEmp;
  num? htmlSalesReport;
  bool? workWithWorkOrder;
  bool? workWithSQ;
  bool? workWithScaleEntry;
  bool? workWithCoupons;
  bool? workWithLoyaltyPoints;
  bool? discountRate;
  bool? separateUnit;
  bool? separateUnitBuys;
  bool? approvalOrdersDrainageTransferred;
  bool? seperateSaleOffer;
  bool? buyOfferInBuysinRow;
  bool? hideColorBuyOffer;
  bool? isDirectSale;
  bool? wBAverageCost;
  bool? showTrxno;
  bool? printInvAuto;
  bool? extractWithProject;
  bool? integrateWithRsd;
  bool? isGold;
  bool? totalPriceEditSales;
  dynamic sealUrl;
  dynamic signatureUrl;
  bool? entity;
  bool? entityVatNo;
  bool? showStoreOnLevelSales;
  bool? showWeightColumnSales;
  bool? buyInvoiceEditAllowInDocument;
  bool? buyInvoiceNoEditforTerms;
  bool? buyInvoiceNoEditAllow;
  bool? separateUnitStoreTransfare;
  bool? mandatoryWeightBuy;
  bool? pricingByColorOnly;
  bool? showSupplierDiscount;
  bool? saleInvoiceSplitDocument;
  bool? buyInvoiceSplitDocument;
  bool? settingItemName;
  bool? settingItemCode;
  bool? settingItemPrice;
  num? reportHightSize;
  num? reportWidthSize;
  bool? cycleItemOutApproval;
  bool? cycleApprovalStoreTransferSel;
  bool? cycleManualRestrictionApproval;
  num? approvalItemOutTypeMannger;
  num? approvalStoreTransferTypeMannger;
  num? approvalManualRestrictionTypeMannger;
  bool? cycleApprovalReciteVouchers;
  bool? cycleApprovalBillVouchers;
  num? approvalTypeManngerBills;
  num? approvalTypeManngerRecites;
  dynamic approvalBasedEmployees;
  dynamic approvalMangers;
  bool? cycleItemOutApprovalSaleInvoiceS;
  num? approvalItemOutTypeManngerSales;
  bool? cycleItemOutApprovalBuyInvoice;
  num? approvalItemOutTypeManngerBuys;
  bool? buyExpirationDate;
  bool? buyForceExpirationDate;
  bool? patchCode;
  bool? saleExpirationDate;
  bool? saleForceExpirationDate;
  bool? storeOnLevelSpendAndRecive;
  bool? contousInventory;
  bool? showStoreOnLevelReturnSales;
  num? actTreeTo;
  num? actTreeFrom;
  bool? autoSendToZatca;
  bool? wbPos;
  bool? wbCcenter;
  bool? approveInvoice;
  bool? approveBuyInvoice;
  bool? approveTreasuryTransActionIn;
  bool? approveTreasuryTransActionOut;
  bool? showSubmitConfirm;
  bool? itemGroupWithBranches;
  bool? itemWithSmallUnit;
  bool? changeCompanyToFoundation;
  bool? showGridReport;
  bool? prescriptionGlasses;
  bool? averageCostInSpendStorage;
  dynamic showClientInTrxOut;
  bool? priceIncludeVat;
  bool? spendStoreCreateGl;
  dynamic receiveStoreCreateGl;
  dynamic settlementCreateGl;
  bool? transferCreateGl;
  bool? wbTransport;
  bool? possibleEditSaleInvoice;
  bool? accTreeForClient;
  bool? accTreeForSupplier;
  bool? wbLaundary;
  bool? wbRealState;
  bool? wbScreenSettings;
  bool? wbClassification;
  bool? wbAddSaleOfferInInvoice;
  bool? wbAddSaleOrderInInvoice;
  bool? isMainBranch;
  bool? showAllStoresInMainBranch;
  bool? showAllTreasuryInMainBranch;
  bool? showAllBanksInMainBranch;
  bool? showAccountTreeInBranch;
  dynamic showItemsInPurchase;
  bool? mustChooseSalesPerson;
  bool? showAllCcenter;
  bool? allowEditDocdateSaleInvoice;
  bool? splitAccTreeInTreasuryTypes;
  bool? showAllBranchesInPurchase;
  bool? showAllStoresInPurchase;
  bool? canChangeTreasuryTypes;
  bool? wbPatchCodeInSales;
  bool? wbPatchCodeInPurchase;
  dynamic columns;
  dynamic branchColumns;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  dynamic branchName;
  num? companyId;
  String? companyName;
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
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  Branch(
      {this.branchLogo,
        this.branchSignature,
        this.phoneNo,
        this.commercialNo,
        this.roundToTwoNumbers,
        this.roundInBuy,
        this.taxNo,
        this.roomNo,
        this.postalZone,
        this.postalBox,
        this.nationalAddress,
        this.address,
        this.invoiceThem,
        this.invoiceThemList,
        this.barCodeStart,
        this.barCodeLength,
        this.qtyStart,
        this.qtyLength,
        this.qtySeparator,
        this.realStatePeriodNo,
        this.priceStart,
        this.priceLength,
        this.priceSeparator,
        this.transferWithPrice,
        this.zakatAuthority,
        this.isMustOpenShift,
        this.schemeId,
        this.registrationName,
        this.streetName,
        this.additionalStreetName,
        this.buildingNumber,
        this.plotIdentification,
        this.cityName,
        this.countrySubentity,
        this.citySubdivisionName,
        this.industry,
        this.environmentMode,
        this.oTP,
        this.sellingWithPricePolicy,
        this.pricePolicyId,
        this.pricePolicyName,
        this.licenseNo,
        this.activityType,
        this.saleSymbole,
        this.saleNumber,
        this.buySymbole,
        this.buyNumber,
        this.transferSymbole,
        this.transferNumber,
        this.treasurInSymbole,
        this.treasurInNumber,
        this.treasurOutSymbole,
        this.treasurOutNumber,
        this.saleByMinus,
        this.workWithRestaurants,
        this.showSalaryToEmp,
        this.htmlSalesReport,
        this.workWithWorkOrder,
        this.workWithSQ,
        this.workWithScaleEntry,
        this.workWithCoupons,
        this.workWithLoyaltyPoints,
        this.discountRate,
        this.separateUnit,
        this.separateUnitBuys,
        this.approvalOrdersDrainageTransferred,
        this.seperateSaleOffer,
        this.buyOfferInBuysinRow,
        this.hideColorBuyOffer,
        this.isDirectSale,
        this.wBAverageCost,
        this.showTrxno,
        this.printInvAuto,
        this.extractWithProject,
        this.integrateWithRsd,
        this.isGold,
        this.totalPriceEditSales,
        this.sealUrl,
        this.signatureUrl,
        this.entity,
        this.entityVatNo,
        this.showStoreOnLevelSales,
        this.showWeightColumnSales,
        this.buyInvoiceEditAllowInDocument,
        this.buyInvoiceNoEditforTerms,
        this.buyInvoiceNoEditAllow,
        this.separateUnitStoreTransfare,
        this.mandatoryWeightBuy,
        this.pricingByColorOnly,
        this.showSupplierDiscount,
        this.saleInvoiceSplitDocument,
        this.buyInvoiceSplitDocument,
        this.settingItemName,
        this.settingItemCode,
        this.settingItemPrice,
        this.reportHightSize,
        this.reportWidthSize,
        this.cycleItemOutApproval,
        this.cycleApprovalStoreTransferSel,
        this.cycleManualRestrictionApproval,
        this.approvalItemOutTypeMannger,
        this.approvalStoreTransferTypeMannger,
        this.approvalManualRestrictionTypeMannger,
        this.cycleApprovalReciteVouchers,
        this.cycleApprovalBillVouchers,
        this.approvalTypeManngerBills,
        this.approvalTypeManngerRecites,
        this.approvalBasedEmployees,
        this.approvalMangers,
        this.cycleItemOutApprovalSaleInvoiceS,
        this.approvalItemOutTypeManngerSales,
        this.cycleItemOutApprovalBuyInvoice,
        this.approvalItemOutTypeManngerBuys,
        this.buyExpirationDate,
        this.buyForceExpirationDate,
        this.patchCode,
        this.saleExpirationDate,
        this.saleForceExpirationDate,
        this.storeOnLevelSpendAndRecive,
        this.contousInventory,
        this.showStoreOnLevelReturnSales,
        this.actTreeTo,
        this.actTreeFrom,
        this.autoSendToZatca,
        this.wbPos,
        this.wbCcenter,
        this.approveInvoice,
        this.approveBuyInvoice,
        this.approveTreasuryTransActionIn,
        this.approveTreasuryTransActionOut,
        this.showSubmitConfirm,
        this.itemGroupWithBranches,
        this.itemWithSmallUnit,
        this.changeCompanyToFoundation,
        this.showGridReport,
        this.prescriptionGlasses,
        this.averageCostInSpendStorage,
        this.showClientInTrxOut,
        this.priceIncludeVat,
        this.spendStoreCreateGl,
        this.receiveStoreCreateGl,
        this.settlementCreateGl,
        this.transferCreateGl,
        this.wbTransport,
        this.possibleEditSaleInvoice,
        this.accTreeForClient,
        this.accTreeForSupplier,
        this.wbLaundary,
        this.wbRealState,
        this.wbScreenSettings,
        this.wbClassification,
        this.wbAddSaleOfferInInvoice,
        this.wbAddSaleOrderInInvoice,
        this.isMainBranch,
        this.showAllStoresInMainBranch,
        this.showAllTreasuryInMainBranch,
        this.showAllBanksInMainBranch,
        this.showAccountTreeInBranch,
        this.showItemsInPurchase,
        this.mustChooseSalesPerson,
        this.showAllCcenter,
        this.allowEditDocdateSaleInvoice,
        this.splitAccTreeInTreasuryTypes,
        this.showAllBranchesInPurchase,
        this.showAllStoresInPurchase,
        this.canChangeTreasuryTypes,
        this.wbPatchCodeInSales,
        this.wbPatchCodeInPurchase,
        this.columns,
        this.branchColumns,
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

  Branch.fromJson(Map<String, dynamic> json) {
    branchLogo = json['BranchLogo'];
    branchSignature = json['BranchSignature'];
    phoneNo = json['PhoneNo'];
    commercialNo = json['CommercialNo'];
    roundToTwoNumbers = json['RoundToTwoNumbers'];
    roundInBuy = json['RoundInBuy'];
    taxNo = json['TaxNo'];
    roomNo = json['RoomNo'];
    postalZone = json['PostalZone'];
    postalBox = json['PostalBox'];
    nationalAddress = json['NationalAddress'];
    address = json['Address'];
    invoiceThem = json['InvoiceThem'];
    invoiceThemList = json['InvoiceThemList'];
    barCodeStart = json['BarCodeStart'];
    barCodeLength = json['BarCodeLength'];
    qtyStart = json['QtyStart'];
    qtyLength = json['QtyLength'];
    qtySeparator = json['QtySeparator'];
    realStatePeriodNo = json['RealStatePeriodNo'];
    priceStart = json['PriceStart'];
    priceLength = json['PriceLength'];
    priceSeparator = json['PriceSeparator'];
    transferWithPrice = json['TransferWithPrice'];
    zakatAuthority = json['ZakatAuthority'];
    isMustOpenShift = json['IsMustOpenShift'];
    schemeId = json['SchemeId'];
    registrationName = json['RegistrationName'];
    streetName = json['StreetName'];
    additionalStreetName = json['AdditionalStreetName'];
    buildingNumber = json['BuildingNumber'];
    plotIdentification = json['PlotIdentification'];
    cityName = json['CityName'];
    countrySubentity = json['CountrySubentity'];
    citySubdivisionName = json['CitySubdivisionName'];
    industry = json['Industry'];
    environmentMode = json['EnvironmentMode'];
    oTP = json['OTP'];
    sellingWithPricePolicy = json['SellingWithPricePolicy'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
    licenseNo = json['LicenseNo'];
    activityType = json['ActivityType'];
    saleSymbole = json['SaleSymbole'];
    saleNumber = json['SaleNumber'];
    buySymbole = json['BuySymbole'];
    buyNumber = json['BuyNumber'];
    transferSymbole = json['TransferSymbole'];
    transferNumber = json['TransferNumber'];
    treasurInSymbole = json['TreasurInSymbole'];
    treasurInNumber = json['TreasurInNumber'];
    treasurOutSymbole = json['TreasurOutSymbole'];
    treasurOutNumber = json['TreasurOutNumber'];
    saleByMinus = json['SaleByMinus'];
    workWithRestaurants = json['WorkWithRestaurants'];
    showSalaryToEmp = json['ShowSalaryToEmp'];
    htmlSalesReport = json['HtmlSalesReport'];
    workWithWorkOrder = json['WorkWithWorkOrder'];
    workWithSQ = json['WorkWithSQ'];
    workWithScaleEntry = json['WorkWithScaleEntry'];
    workWithCoupons = json['WorkWithCoupons'];
    workWithLoyaltyPoints = json['WorkWithLoyaltyPoints'];
    discountRate = json['DiscountRate'];
    separateUnit = json['SeparateUnit'];
    separateUnitBuys = json['SeparateUnitBuys'];
    approvalOrdersDrainageTransferred =
    json['ApprovalOrdersDrainageTransferred'];
    seperateSaleOffer = json['SeperateSaleOffer'];
    buyOfferInBuysinRow = json['BuyOfferInBuysinRow'];
    hideColorBuyOffer = json['HideColorBuyOffer'];
    isDirectSale = json['IsDirectSale'];
    wBAverageCost = json['WBAverageCost'];
    showTrxno = json['ShowTrxno'];
    printInvAuto = json['PrintInvAuto'];
    extractWithProject = json['ExtractWithProject'];
    integrateWithRsd = json['IntegrateWithRsd'];
    isGold = json['IsGold'];
    totalPriceEditSales = json['TotalPriceEditSales'];
    sealUrl = json['SealUrl'];
    signatureUrl = json['SignatureUrl'];
    entity = json['Entity'];
    entityVatNo = json['EntityVatNo'];
    showStoreOnLevelSales = json['ShowStoreOnLevelSales'];
    showWeightColumnSales = json['ShowWeightColumnSales'];
    buyInvoiceEditAllowInDocument = json['BuyInvoiceEditAllowInDocument'];
    buyInvoiceNoEditforTerms = json['BuyInvoiceNoEditforTerms'];
    buyInvoiceNoEditAllow = json['BuyInvoiceNoEditAllow'];
    separateUnitStoreTransfare = json['SeparateUnitStoreTransfare'];
    mandatoryWeightBuy = json['MandatoryWeightBuy'];
    pricingByColorOnly = json['PricingByColorOnly'];
    showSupplierDiscount = json['ShowSupplierDiscount'];
    saleInvoiceSplitDocument = json['SaleInvoiceSplitDocument'];
    buyInvoiceSplitDocument = json['BuyInvoiceSplitDocument'];
    settingItemName = json['SettingItemName'];
    settingItemCode = json['SettingItemCode'];
    settingItemPrice = json['SettingItemPrice'];
    reportHightSize = json['ReportHightSize'];
    reportWidthSize = json['ReportWidthSize'];
    cycleItemOutApproval = json['CycleItemOutApproval'];
    cycleApprovalStoreTransferSel = json['CycleApprovalStoreTransferSel'];
    cycleManualRestrictionApproval = json['CycleManualRestrictionApproval'];
    approvalItemOutTypeMannger = json['ApprovalItemOutTypeMannger'];
    approvalStoreTransferTypeMannger = json['ApprovalStoreTransferTypeMannger'];
    approvalManualRestrictionTypeMannger =
    json['ApprovalManualRestrictionTypeMannger'];
    cycleApprovalReciteVouchers = json['CycleApprovalReciteVouchers'];
    cycleApprovalBillVouchers = json['CycleApprovalBillVouchers'];
    approvalTypeManngerBills = json['ApprovalTypeManngerBills'];
    approvalTypeManngerRecites = json['ApprovalTypeManngerRecites'];
    approvalBasedEmployees = json['ApprovalBasedEmployees'];
    approvalMangers = json['ApprovalMangers'];
    cycleItemOutApprovalSaleInvoiceS = json['CycleItemOutApprovalSaleInvoiceS'];
    approvalItemOutTypeManngerSales = json['ApprovalItemOutTypeManngerSales'];
    cycleItemOutApprovalBuyInvoice = json['CycleItemOutApprovalBuyInvoice'];
    approvalItemOutTypeManngerBuys = json['ApprovalItemOutTypeManngerBuys'];
    buyExpirationDate = json['BuyExpirationDate'];
    buyForceExpirationDate = json['BuyForceExpirationDate'];
    patchCode = json['PatchCode'];
    saleExpirationDate = json['SaleExpirationDate'];
    saleForceExpirationDate = json['SaleForceExpirationDate'];
    storeOnLevelSpendAndRecive = json['StoreOnLevelSpendAndRecive'];
    contousInventory = json['ContousInventory'];
    showStoreOnLevelReturnSales = json['ShowStoreOnLevelReturnSales'];
    actTreeTo = json['ActTreeTo'];
    actTreeFrom = json['ActTreeFrom'];
    autoSendToZatca = json['AutoSendToZatca'];
    wbPos = json['WbPos'];
    wbCcenter = json['WbCcenter'];
    approveInvoice = json['ApproveInvoice'];
    approveBuyInvoice = json['ApproveBuyInvoice'];
    approveTreasuryTransActionIn = json['ApproveTreasuryTransActionIn'];
    approveTreasuryTransActionOut = json['ApproveTreasuryTransActionOut'];
    showSubmitConfirm = json['ShowSubmitConfirm'];
    itemGroupWithBranches = json['ItemGroupWithBranches'];
    itemWithSmallUnit = json['ItemWithSmallUnit'];
    changeCompanyToFoundation = json['ChangeCompanyToFoundation'];
    showGridReport = json['ShowGridReport'];
    prescriptionGlasses = json['PrescriptionGlasses'];
    averageCostInSpendStorage = json['AverageCostInSpendStorage'];
    showClientInTrxOut = json['ShowClientInTrxOut'];
    priceIncludeVat = json['PriceIncludeVat'];
    spendStoreCreateGl = json['SpendStoreCreateGl'];
    receiveStoreCreateGl = json['ReceiveStoreCreateGl'];
    settlementCreateGl = json['SettlementCreateGl'];
    transferCreateGl = json['TransferCreateGl'];
    wbTransport = json['WbTransport'];
    possibleEditSaleInvoice = json['PossibleEditSaleInvoice'];
    accTreeForClient = json['AccTreeForClient'];
    accTreeForSupplier = json['AccTreeForSupplier'];
    wbLaundary = json['WbLaundary'];
    wbRealState = json['WbRealState'];
    wbScreenSettings = json['WbScreenSettings'];
    wbClassification = json['WbClassification'];
    wbAddSaleOfferInInvoice = json['WbAddSaleOfferInInvoice'];
    wbAddSaleOrderInInvoice = json['WbAddSaleOrderInInvoice'];
    isMainBranch = json['IsMainBranch'];
    showAllStoresInMainBranch = json['ShowAllStoresInMainBranch'];
    showAllTreasuryInMainBranch = json['ShowAllTreasuryInMainBranch'];
    showAllBanksInMainBranch = json['ShowAllBanksInMainBranch'];
    showAccountTreeInBranch = json['ShowAccountTreeInBranch'];
    showItemsInPurchase = json['ShowItemsInPurchase'];
    mustChooseSalesPerson = json['MustChooseSalesPerson'];
    showAllCcenter = json['ShowAllCcenter'];
    allowEditDocdateSaleInvoice = json['AllowEditDocdateSaleInvoice'];
    splitAccTreeInTreasuryTypes = json['SplitAccTreeInTreasuryTypes'];
    showAllBranchesInPurchase = json['ShowAllBranchesInPurchase'];
    showAllStoresInPurchase = json['ShowAllStoresInPurchase'];
    canChangeTreasuryTypes = json['CanChangeTreasuryTypes'];
    wbPatchCodeInSales = json['WbPatchCodeInSales'];
    wbPatchCodeInPurchase = json['WbPatchCodeInPurchase'];
    columns = json['Columns'];
    branchColumns = json['BranchColumns'];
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
    data['BranchLogo'] = this.branchLogo;
    data['BranchSignature'] = this.branchSignature;
    data['PhoneNo'] = this.phoneNo;
    data['CommercialNo'] = this.commercialNo;
    data['RoundToTwoNumbers'] = this.roundToTwoNumbers;
    data['RoundInBuy'] = this.roundInBuy;
    data['TaxNo'] = this.taxNo;
    data['RoomNo'] = this.roomNo;
    data['PostalZone'] = this.postalZone;
    data['PostalBox'] = this.postalBox;
    data['NationalAddress'] = this.nationalAddress;
    data['Address'] = this.address;
    data['InvoiceThem'] = this.invoiceThem;
    data['InvoiceThemList'] = this.invoiceThemList;
    data['BarCodeStart'] = this.barCodeStart;
    data['BarCodeLength'] = this.barCodeLength;
    data['QtyStart'] = this.qtyStart;
    data['QtyLength'] = this.qtyLength;
    data['QtySeparator'] = this.qtySeparator;
    data['RealStatePeriodNo'] = this.realStatePeriodNo;
    data['PriceStart'] = this.priceStart;
    data['PriceLength'] = this.priceLength;
    data['PriceSeparator'] = this.priceSeparator;
    data['TransferWithPrice'] = this.transferWithPrice;
    data['ZakatAuthority'] = this.zakatAuthority;
    data['IsMustOpenShift'] = this.isMustOpenShift;
    data['SchemeId'] = this.schemeId;
    data['RegistrationName'] = this.registrationName;
    data['StreetName'] = this.streetName;
    data['AdditionalStreetName'] = this.additionalStreetName;
    data['BuildingNumber'] = this.buildingNumber;
    data['PlotIdentification'] = this.plotIdentification;
    data['CityName'] = this.cityName;
    data['CountrySubentity'] = this.countrySubentity;
    data['CitySubdivisionName'] = this.citySubdivisionName;
    data['Industry'] = this.industry;
    data['EnvironmentMode'] = this.environmentMode;
    data['OTP'] = this.oTP;
    data['SellingWithPricePolicy'] = this.sellingWithPricePolicy;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
    data['LicenseNo'] = this.licenseNo;
    data['ActivityType'] = this.activityType;
    data['SaleSymbole'] = this.saleSymbole;
    data['SaleNumber'] = this.saleNumber;
    data['BuySymbole'] = this.buySymbole;
    data['BuyNumber'] = this.buyNumber;
    data['TransferSymbole'] = this.transferSymbole;
    data['TransferNumber'] = this.transferNumber;
    data['TreasurInSymbole'] = this.treasurInSymbole;
    data['TreasurInNumber'] = this.treasurInNumber;
    data['TreasurOutSymbole'] = this.treasurOutSymbole;
    data['TreasurOutNumber'] = this.treasurOutNumber;
    data['SaleByMinus'] = this.saleByMinus;
    data['WorkWithRestaurants'] = this.workWithRestaurants;
    data['ShowSalaryToEmp'] = this.showSalaryToEmp;
    data['HtmlSalesReport'] = this.htmlSalesReport;
    data['WorkWithWorkOrder'] = this.workWithWorkOrder;
    data['WorkWithSQ'] = this.workWithSQ;
    data['WorkWithScaleEntry'] = this.workWithScaleEntry;
    data['WorkWithCoupons'] = this.workWithCoupons;
    data['WorkWithLoyaltyPoints'] = this.workWithLoyaltyPoints;
    data['DiscountRate'] = this.discountRate;
    data['SeparateUnit'] = this.separateUnit;
    data['SeparateUnitBuys'] = this.separateUnitBuys;
    data['ApprovalOrdersDrainageTransferred'] =
        this.approvalOrdersDrainageTransferred;
    data['SeperateSaleOffer'] = this.seperateSaleOffer;
    data['BuyOfferInBuysinRow'] = this.buyOfferInBuysinRow;
    data['HideColorBuyOffer'] = this.hideColorBuyOffer;
    data['IsDirectSale'] = this.isDirectSale;
    data['WBAverageCost'] = this.wBAverageCost;
    data['ShowTrxno'] = this.showTrxno;
    data['PrintInvAuto'] = this.printInvAuto;
    data['ExtractWithProject'] = this.extractWithProject;
    data['IntegrateWithRsd'] = this.integrateWithRsd;
    data['IsGold'] = this.isGold;
    data['TotalPriceEditSales'] = this.totalPriceEditSales;
    data['SealUrl'] = this.sealUrl;
    data['SignatureUrl'] = this.signatureUrl;
    data['Entity'] = this.entity;
    data['EntityVatNo'] = this.entityVatNo;
    data['ShowStoreOnLevelSales'] = this.showStoreOnLevelSales;
    data['ShowWeightColumnSales'] = this.showWeightColumnSales;
    data['BuyInvoiceEditAllowInDocument'] = this.buyInvoiceEditAllowInDocument;
    data['BuyInvoiceNoEditforTerms'] = this.buyInvoiceNoEditforTerms;
    data['BuyInvoiceNoEditAllow'] = this.buyInvoiceNoEditAllow;
    data['SeparateUnitStoreTransfare'] = this.separateUnitStoreTransfare;
    data['MandatoryWeightBuy'] = this.mandatoryWeightBuy;
    data['PricingByColorOnly'] = this.pricingByColorOnly;
    data['ShowSupplierDiscount'] = this.showSupplierDiscount;
    data['SaleInvoiceSplitDocument'] = this.saleInvoiceSplitDocument;
    data['BuyInvoiceSplitDocument'] = this.buyInvoiceSplitDocument;
    data['SettingItemName'] = this.settingItemName;
    data['SettingItemCode'] = this.settingItemCode;
    data['SettingItemPrice'] = this.settingItemPrice;
    data['ReportHightSize'] = this.reportHightSize;
    data['ReportWidthSize'] = this.reportWidthSize;
    data['CycleItemOutApproval'] = this.cycleItemOutApproval;
    data['CycleApprovalStoreTransferSel'] = this.cycleApprovalStoreTransferSel;
    data['CycleManualRestrictionApproval'] =
        this.cycleManualRestrictionApproval;
    data['ApprovalItemOutTypeMannger'] = this.approvalItemOutTypeMannger;
    data['ApprovalStoreTransferTypeMannger'] =
        this.approvalStoreTransferTypeMannger;
    data['ApprovalManualRestrictionTypeMannger'] =
        this.approvalManualRestrictionTypeMannger;
    data['CycleApprovalReciteVouchers'] = this.cycleApprovalReciteVouchers;
    data['CycleApprovalBillVouchers'] = this.cycleApprovalBillVouchers;
    data['ApprovalTypeManngerBills'] = this.approvalTypeManngerBills;
    data['ApprovalTypeManngerRecites'] = this.approvalTypeManngerRecites;
    data['ApprovalBasedEmployees'] = this.approvalBasedEmployees;
    data['ApprovalMangers'] = this.approvalMangers;
    data['CycleItemOutApprovalSaleInvoiceS'] =
        this.cycleItemOutApprovalSaleInvoiceS;
    data['ApprovalItemOutTypeManngerSales'] =
        this.approvalItemOutTypeManngerSales;
    data['CycleItemOutApprovalBuyInvoice'] =
        this.cycleItemOutApprovalBuyInvoice;
    data['ApprovalItemOutTypeManngerBuys'] =
        this.approvalItemOutTypeManngerBuys;
    data['BuyExpirationDate'] = this.buyExpirationDate;
    data['BuyForceExpirationDate'] = this.buyForceExpirationDate;
    data['PatchCode'] = this.patchCode;
    data['SaleExpirationDate'] = this.saleExpirationDate;
    data['SaleForceExpirationDate'] = this.saleForceExpirationDate;
    data['StoreOnLevelSpendAndRecive'] = this.storeOnLevelSpendAndRecive;
    data['ContousInventory'] = this.contousInventory;
    data['ShowStoreOnLevelReturnSales'] = this.showStoreOnLevelReturnSales;
    data['ActTreeTo'] = this.actTreeTo;
    data['ActTreeFrom'] = this.actTreeFrom;
    data['AutoSendToZatca'] = this.autoSendToZatca;
    data['WbPos'] = this.wbPos;
    data['WbCcenter'] = this.wbCcenter;
    data['ApproveInvoice'] = this.approveInvoice;
    data['ApproveBuyInvoice'] = this.approveBuyInvoice;
    data['ApproveTreasuryTransActionIn'] = this.approveTreasuryTransActionIn;
    data['ApproveTreasuryTransActionOut'] = this.approveTreasuryTransActionOut;
    data['ShowSubmitConfirm'] = this.showSubmitConfirm;
    data['ItemGroupWithBranches'] = this.itemGroupWithBranches;
    data['ItemWithSmallUnit'] = this.itemWithSmallUnit;
    data['ChangeCompanyToFoundation'] = this.changeCompanyToFoundation;
    data['ShowGridReport'] = this.showGridReport;
    data['PrescriptionGlasses'] = this.prescriptionGlasses;
    data['AverageCostInSpendStorage'] = this.averageCostInSpendStorage;
    data['ShowClientInTrxOut'] = this.showClientInTrxOut;
    data['PriceIncludeVat'] = this.priceIncludeVat;
    data['SpendStoreCreateGl'] = this.spendStoreCreateGl;
    data['ReceiveStoreCreateGl'] = this.receiveStoreCreateGl;
    data['SettlementCreateGl'] = this.settlementCreateGl;
    data['TransferCreateGl'] = this.transferCreateGl;
    data['WbTransport'] = this.wbTransport;
    data['PossibleEditSaleInvoice'] = this.possibleEditSaleInvoice;
    data['AccTreeForClient'] = this.accTreeForClient;
    data['AccTreeForSupplier'] = this.accTreeForSupplier;
    data['WbLaundary'] = this.wbLaundary;
    data['WbRealState'] = this.wbRealState;
    data['WbScreenSettings'] = this.wbScreenSettings;
    data['WbClassification'] = this.wbClassification;
    data['WbAddSaleOfferInInvoice'] = this.wbAddSaleOfferInInvoice;
    data['WbAddSaleOrderInInvoice'] = this.wbAddSaleOrderInInvoice;
    data['IsMainBranch'] = this.isMainBranch;
    data['ShowAllStoresInMainBranch'] = this.showAllStoresInMainBranch;
    data['ShowAllTreasuryInMainBranch'] = this.showAllTreasuryInMainBranch;
    data['ShowAllBanksInMainBranch'] = this.showAllBanksInMainBranch;
    data['ShowAccountTreeInBranch'] = this.showAccountTreeInBranch;
    data['ShowItemsInPurchase'] = this.showItemsInPurchase;
    data['MustChooseSalesPerson'] = this.mustChooseSalesPerson;
    data['ShowAllCcenter'] = this.showAllCcenter;
    data['AllowEditDocdateSaleInvoice'] = this.allowEditDocdateSaleInvoice;
    data['SplitAccTreeInTreasuryTypes'] = this.splitAccTreeInTreasuryTypes;
    data['ShowAllBranchesInPurchase'] = this.showAllBranchesInPurchase;
    data['ShowAllStoresInPurchase'] = this.showAllStoresInPurchase;
    data['CanChangeTreasuryTypes'] = this.canChangeTreasuryTypes;
    data['WbPatchCodeInSales'] = this.wbPatchCodeInSales;
    data['WbPatchCodeInPurchase'] = this.wbPatchCodeInPurchase;
    data['Columns'] = this.columns;
    data['BranchColumns'] = this.branchColumns;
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

class OfferPriceBranch {
  dynamic branchLogo;
  dynamic branchSignature;
  dynamic phoneNo;
  dynamic commercialNo;
  bool? roundToTwoNumbers;
  bool? roundInBuy;
  String? taxNo;
  String? roomNo;
  String? postalZone;
  String? postalBox;
  dynamic nationalAddress;
  dynamic address;
  num? invoiceThem;
  dynamic invoiceThemList;
  num? barCodeStart;
  num? barCodeLength;
  num? qtyStart;
  num? qtyLength;
  num? qtySeparator;
  dynamic realStatePeriodNo;
  num? priceStart;
  num? priceLength;
  num? priceSeparator;
  bool? transferWithPrice;
  bool? zakatAuthority;
  bool? isMustOpenShift;
  String? schemeId;
  String? registrationName;
  String? streetName;
  String? additionalStreetName;
  String? buildingNumber;
  String? plotIdentification;
  String? cityName;
  String? countrySubentity;
  String? citySubdivisionName;
  dynamic industry;
  num? environmentMode;
  dynamic oTP;
  bool? sellingWithPricePolicy;
  num? pricePolicyId;
  dynamic pricePolicyName;
  dynamic licenseNo;
  num? activityType;
  dynamic saleSymbole;
  num? saleNumber;
  dynamic buySymbole;
  num? buyNumber;
  dynamic transferSymbole;
  num? transferNumber;
  dynamic treasurInSymbole;
  num? treasurInNumber;
  dynamic treasurOutSymbole;
  num? treasurOutNumber;
  bool? saleByMinus;
  bool? workWithRestaurants;
  bool? showSalaryToEmp;
  dynamic htmlSalesReport;
  bool? workWithWorkOrder;
  bool? workWithSQ;
  bool? workWithScaleEntry;
  bool? workWithCoupons;
  bool? workWithLoyaltyPoints;
  bool? discountRate;
  bool? separateUnit;
  bool? separateUnitBuys;
  bool? approvalOrdersDrainageTransferred;
  bool? seperateSaleOffer;
  bool? buyOfferInBuysinRow;
  bool? hideColorBuyOffer;
  bool? isDirectSale;
  bool? wBAverageCost;
  bool? showTrxno;
  bool? printInvAuto;
  bool? extractWithProject;
  bool? integrateWithRsd;
  bool? isGold;
  bool? totalPriceEditSales;
  dynamic sealUrl;
  dynamic signatureUrl;
  bool? entity;
  bool? entityVatNo;
  bool? showStoreOnLevelSales;
  bool? showWeightColumnSales;
  bool? buyInvoiceEditAllowInDocument;
  bool? buyInvoiceNoEditforTerms;
  bool? buyInvoiceNoEditAllow;
  bool? separateUnitStoreTransfare;
  bool? mandatoryWeightBuy;
  bool? pricingByColorOnly;
  bool? showSupplierDiscount;
  bool? saleInvoiceSplitDocument;
  bool? buyInvoiceSplitDocument;
  bool? settingItemName;
  bool? settingItemCode;
  bool? settingItemPrice;
  num? reportHightSize;
  num? reportWidthSize;
  bool? cycleItemOutApproval;
  bool? cycleApprovalStoreTransferSel;
  bool? cycleManualRestrictionApproval;
  num? approvalItemOutTypeMannger;
  num? approvalStoreTransferTypeMannger;
  num? approvalManualRestrictionTypeMannger;
  bool? cycleApprovalReciteVouchers;
  bool? cycleApprovalBillVouchers;
  num? approvalTypeManngerBills;
  num? approvalTypeManngerRecites;
  dynamic approvalBasedEmployees;
  dynamic approvalMangers;
  bool? cycleItemOutApprovalSaleInvoiceS;
  num? approvalItemOutTypeManngerSales;
  bool? cycleItemOutApprovalBuyInvoice;
  num? approvalItemOutTypeManngerBuys;
  bool? buyExpirationDate;
  bool? buyForceExpirationDate;
  bool? patchCode;
  dynamic saleExpirationDate;
  dynamic saleForceExpirationDate;
  bool? storeOnLevelSpendAndRecive;
  bool? contousInventory;
  bool? showStoreOnLevelReturnSales;
  num? actTreeTo;
  num? actTreeFrom;
  bool? autoSendToZatca;
  bool? wbPos;
  bool? wbCcenter;
  bool? approveInvoice;
  bool? approveBuyInvoice;
  bool? approveTreasuryTransActionIn;
  bool? approveTreasuryTransActionOut;
  bool? showSubmitConfirm;
  bool? itemGroupWithBranches;
  bool? itemWithSmallUnit;
  bool? changeCompanyToFoundation;
  bool? showGridReport;
  dynamic prescriptionGlasses;
  dynamic averageCostInSpendStorage;
  dynamic showClientInTrxOut;
  dynamic priceIncludeVat;
  dynamic spendStoreCreateGl;
  dynamic receiveStoreCreateGl;
  dynamic settlementCreateGl;
  dynamic transferCreateGl;
  dynamic wbTransport;
  dynamic possibleEditSaleInvoice;
  dynamic accTreeForClient;
  dynamic accTreeForSupplier;
  bool? wbLaundary;
  dynamic wbRealState;
  dynamic wbScreenSettings;
  dynamic wbClassification;
  dynamic wbAddSaleOfferInInvoice;
  dynamic wbAddSaleOrderInInvoice;
  dynamic isMainBranch;
  dynamic showAllStoresInMainBranch;
  dynamic showAllTreasuryInMainBranch;
  dynamic showAllBanksInMainBranch;
  dynamic showAccountTreeInBranch;
  dynamic showItemsInPurchase;
  dynamic mustChooseSalesPerson;
  dynamic showAllCcenter;
  dynamic allowEditDocdateSaleInvoice;
  dynamic splitAccTreeInTreasuryTypes;
  dynamic showAllBranchesInPurchase;
  dynamic showAllStoresInPurchase;
  bool? canChangeTreasuryTypes;
  dynamic wbPatchCodeInSales;
  dynamic wbPatchCodeInPurchase;
  dynamic columns;
  dynamic branchColumns;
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
  dynamic updateFlag;

  OfferPriceBranch(
      {this.branchLogo,
        this.branchSignature,
        this.phoneNo,
        this.commercialNo,
        this.roundToTwoNumbers,
        this.roundInBuy,
        this.taxNo,
        this.roomNo,
        this.postalZone,
        this.postalBox,
        this.nationalAddress,
        this.address,
        this.invoiceThem,
        this.invoiceThemList,
        this.barCodeStart,
        this.barCodeLength,
        this.qtyStart,
        this.qtyLength,
        this.qtySeparator,
        this.realStatePeriodNo,
        this.priceStart,
        this.priceLength,
        this.priceSeparator,
        this.transferWithPrice,
        this.zakatAuthority,
        this.isMustOpenShift,
        this.schemeId,
        this.registrationName,
        this.streetName,
        this.additionalStreetName,
        this.buildingNumber,
        this.plotIdentification,
        this.cityName,
        this.countrySubentity,
        this.citySubdivisionName,
        this.industry,
        this.environmentMode,
        this.oTP,
        this.sellingWithPricePolicy,
        this.pricePolicyId,
        this.pricePolicyName,
        this.licenseNo,
        this.activityType,
        this.saleSymbole,
        this.saleNumber,
        this.buySymbole,
        this.buyNumber,
        this.transferSymbole,
        this.transferNumber,
        this.treasurInSymbole,
        this.treasurInNumber,
        this.treasurOutSymbole,
        this.treasurOutNumber,
        this.saleByMinus,
        this.workWithRestaurants,
        this.showSalaryToEmp,
        this.htmlSalesReport,
        this.workWithWorkOrder,
        this.workWithSQ,
        this.workWithScaleEntry,
        this.workWithCoupons,
        this.workWithLoyaltyPoints,
        this.discountRate,
        this.separateUnit,
        this.separateUnitBuys,
        this.approvalOrdersDrainageTransferred,
        this.seperateSaleOffer,
        this.buyOfferInBuysinRow,
        this.hideColorBuyOffer,
        this.isDirectSale,
        this.wBAverageCost,
        this.showTrxno,
        this.printInvAuto,
        this.extractWithProject,
        this.integrateWithRsd,
        this.isGold,
        this.totalPriceEditSales,
        this.sealUrl,
        this.signatureUrl,
        this.entity,
        this.entityVatNo,
        this.showStoreOnLevelSales,
        this.showWeightColumnSales,
        this.buyInvoiceEditAllowInDocument,
        this.buyInvoiceNoEditforTerms,
        this.buyInvoiceNoEditAllow,
        this.separateUnitStoreTransfare,
        this.mandatoryWeightBuy,
        this.pricingByColorOnly,
        this.showSupplierDiscount,
        this.saleInvoiceSplitDocument,
        this.buyInvoiceSplitDocument,
        this.settingItemName,
        this.settingItemCode,
        this.settingItemPrice,
        this.reportHightSize,
        this.reportWidthSize,
        this.cycleItemOutApproval,
        this.cycleApprovalStoreTransferSel,
        this.cycleManualRestrictionApproval,
        this.approvalItemOutTypeMannger,
        this.approvalStoreTransferTypeMannger,
        this.approvalManualRestrictionTypeMannger,
        this.cycleApprovalReciteVouchers,
        this.cycleApprovalBillVouchers,
        this.approvalTypeManngerBills,
        this.approvalTypeManngerRecites,
        this.approvalBasedEmployees,
        this.approvalMangers,
        this.cycleItemOutApprovalSaleInvoiceS,
        this.approvalItemOutTypeManngerSales,
        this.cycleItemOutApprovalBuyInvoice,
        this.approvalItemOutTypeManngerBuys,
        this.buyExpirationDate,
        this.buyForceExpirationDate,
        this.patchCode,
        this.saleExpirationDate,
        this.saleForceExpirationDate,
        this.storeOnLevelSpendAndRecive,
        this.contousInventory,
        this.showStoreOnLevelReturnSales,
        this.actTreeTo,
        this.actTreeFrom,
        this.autoSendToZatca,
        this.wbPos,
        this.wbCcenter,
        this.approveInvoice,
        this.approveBuyInvoice,
        this.approveTreasuryTransActionIn,
        this.approveTreasuryTransActionOut,
        this.showSubmitConfirm,
        this.itemGroupWithBranches,
        this.itemWithSmallUnit,
        this.changeCompanyToFoundation,
        this.showGridReport,
        this.prescriptionGlasses,
        this.averageCostInSpendStorage,
        this.showClientInTrxOut,
        this.priceIncludeVat,
        this.spendStoreCreateGl,
        this.receiveStoreCreateGl,
        this.settlementCreateGl,
        this.transferCreateGl,
        this.wbTransport,
        this.possibleEditSaleInvoice,
        this.accTreeForClient,
        this.accTreeForSupplier,
        this.wbLaundary,
        this.wbRealState,
        this.wbScreenSettings,
        this.wbClassification,
        this.wbAddSaleOfferInInvoice,
        this.wbAddSaleOrderInInvoice,
        this.isMainBranch,
        this.showAllStoresInMainBranch,
        this.showAllTreasuryInMainBranch,
        this.showAllBanksInMainBranch,
        this.showAccountTreeInBranch,
        this.showItemsInPurchase,
        this.mustChooseSalesPerson,
        this.showAllCcenter,
        this.allowEditDocdateSaleInvoice,
        this.splitAccTreeInTreasuryTypes,
        this.showAllBranchesInPurchase,
        this.showAllStoresInPurchase,
        this.canChangeTreasuryTypes,
        this.wbPatchCodeInSales,
        this.wbPatchCodeInPurchase,
        this.columns,
        this.branchColumns,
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

  OfferPriceBranch.fromJson(Map<String, dynamic> json) {
    branchLogo = json['BranchLogo'];
    branchSignature = json['BranchSignature'];
    phoneNo = json['PhoneNo'];
    commercialNo = json['CommercialNo'];
    roundToTwoNumbers = json['RoundToTwoNumbers'];
    roundInBuy = json['RoundInBuy'];
    taxNo = json['TaxNo'];
    roomNo = json['RoomNo'];
    postalZone = json['PostalZone'];
    postalBox = json['PostalBox'];
    nationalAddress = json['NationalAddress'];
    address = json['Address'];
    invoiceThem = json['InvoiceThem'];
    invoiceThemList = json['InvoiceThemList'];
    barCodeStart = json['BarCodeStart'];
    barCodeLength = json['BarCodeLength'];
    qtyStart = json['QtyStart'];
    qtyLength = json['QtyLength'];
    qtySeparator = json['QtySeparator'];
    realStatePeriodNo = json['RealStatePeriodNo'];
    priceStart = json['PriceStart'];
    priceLength = json['PriceLength'];
    priceSeparator = json['PriceSeparator'];
    transferWithPrice = json['TransferWithPrice'];
    zakatAuthority = json['ZakatAuthority'];
    isMustOpenShift = json['IsMustOpenShift'];
    schemeId = json['SchemeId'];
    registrationName = json['RegistrationName'];
    streetName = json['StreetName'];
    additionalStreetName = json['AdditionalStreetName'];
    buildingNumber = json['BuildingNumber'];
    plotIdentification = json['PlotIdentification'];
    cityName = json['CityName'];
    countrySubentity = json['CountrySubentity'];
    citySubdivisionName = json['CitySubdivisionName'];
    industry = json['Industry'];
    environmentMode = json['EnvironmentMode'];
    oTP = json['OTP'];
    sellingWithPricePolicy = json['SellingWithPricePolicy'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
    licenseNo = json['LicenseNo'];
    activityType = json['ActivityType'];
    saleSymbole = json['SaleSymbole'];
    saleNumber = json['SaleNumber'];
    buySymbole = json['BuySymbole'];
    buyNumber = json['BuyNumber'];
    transferSymbole = json['TransferSymbole'];
    transferNumber = json['TransferNumber'];
    treasurInSymbole = json['TreasurInSymbole'];
    treasurInNumber = json['TreasurInNumber'];
    treasurOutSymbole = json['TreasurOutSymbole'];
    treasurOutNumber = json['TreasurOutNumber'];
    saleByMinus = json['SaleByMinus'];
    workWithRestaurants = json['WorkWithRestaurants'];
    showSalaryToEmp = json['ShowSalaryToEmp'];
    htmlSalesReport = json['HtmlSalesReport'];
    workWithWorkOrder = json['WorkWithWorkOrder'];
    workWithSQ = json['WorkWithSQ'];
    workWithScaleEntry = json['WorkWithScaleEntry'];
    workWithCoupons = json['WorkWithCoupons'];
    workWithLoyaltyPoints = json['WorkWithLoyaltyPoints'];
    discountRate = json['DiscountRate'];
    separateUnit = json['SeparateUnit'];
    separateUnitBuys = json['SeparateUnitBuys'];
    approvalOrdersDrainageTransferred =
    json['ApprovalOrdersDrainageTransferred'];
    seperateSaleOffer = json['SeperateSaleOffer'];
    buyOfferInBuysinRow = json['BuyOfferInBuysinRow'];
    hideColorBuyOffer = json['HideColorBuyOffer'];
    isDirectSale = json['IsDirectSale'];
    wBAverageCost = json['WBAverageCost'];
    showTrxno = json['ShowTrxno'];
    printInvAuto = json['PrintInvAuto'];
    extractWithProject = json['ExtractWithProject'];
    integrateWithRsd = json['IntegrateWithRsd'];
    isGold = json['IsGold'];
    totalPriceEditSales = json['TotalPriceEditSales'];
    sealUrl = json['SealUrl'];
    signatureUrl = json['SignatureUrl'];
    entity = json['Entity'];
    entityVatNo = json['EntityVatNo'];
    showStoreOnLevelSales = json['ShowStoreOnLevelSales'];
    showWeightColumnSales = json['ShowWeightColumnSales'];
    buyInvoiceEditAllowInDocument = json['BuyInvoiceEditAllowInDocument'];
    buyInvoiceNoEditforTerms = json['BuyInvoiceNoEditforTerms'];
    buyInvoiceNoEditAllow = json['BuyInvoiceNoEditAllow'];
    separateUnitStoreTransfare = json['SeparateUnitStoreTransfare'];
    mandatoryWeightBuy = json['MandatoryWeightBuy'];
    pricingByColorOnly = json['PricingByColorOnly'];
    showSupplierDiscount = json['ShowSupplierDiscount'];
    saleInvoiceSplitDocument = json['SaleInvoiceSplitDocument'];
    buyInvoiceSplitDocument = json['BuyInvoiceSplitDocument'];
    settingItemName = json['SettingItemName'];
    settingItemCode = json['SettingItemCode'];
    settingItemPrice = json['SettingItemPrice'];
    reportHightSize = json['ReportHightSize'];
    reportWidthSize = json['ReportWidthSize'];
    cycleItemOutApproval = json['CycleItemOutApproval'];
    cycleApprovalStoreTransferSel = json['CycleApprovalStoreTransferSel'];
    cycleManualRestrictionApproval = json['CycleManualRestrictionApproval'];
    approvalItemOutTypeMannger = json['ApprovalItemOutTypeMannger'];
    approvalStoreTransferTypeMannger = json['ApprovalStoreTransferTypeMannger'];
    approvalManualRestrictionTypeMannger =
    json['ApprovalManualRestrictionTypeMannger'];
    cycleApprovalReciteVouchers = json['CycleApprovalReciteVouchers'];
    cycleApprovalBillVouchers = json['CycleApprovalBillVouchers'];
    approvalTypeManngerBills = json['ApprovalTypeManngerBills'];
    approvalTypeManngerRecites = json['ApprovalTypeManngerRecites'];
    approvalBasedEmployees = json['ApprovalBasedEmployees'];
    approvalMangers = json['ApprovalMangers'];
    cycleItemOutApprovalSaleInvoiceS = json['CycleItemOutApprovalSaleInvoiceS'];
    approvalItemOutTypeManngerSales = json['ApprovalItemOutTypeManngerSales'];
    cycleItemOutApprovalBuyInvoice = json['CycleItemOutApprovalBuyInvoice'];
    approvalItemOutTypeManngerBuys = json['ApprovalItemOutTypeManngerBuys'];
    buyExpirationDate = json['BuyExpirationDate'];
    buyForceExpirationDate = json['BuyForceExpirationDate'];
    patchCode = json['PatchCode'];
    saleExpirationDate = json['SaleExpirationDate'];
    saleForceExpirationDate = json['SaleForceExpirationDate'];
    storeOnLevelSpendAndRecive = json['StoreOnLevelSpendAndRecive'];
    contousInventory = json['ContousInventory'];
    showStoreOnLevelReturnSales = json['ShowStoreOnLevelReturnSales'];
    actTreeTo = json['ActTreeTo'];
    actTreeFrom = json['ActTreeFrom'];
    autoSendToZatca = json['AutoSendToZatca'];
    wbPos = json['WbPos'];
    wbCcenter = json['WbCcenter'];
    approveInvoice = json['ApproveInvoice'];
    approveBuyInvoice = json['ApproveBuyInvoice'];
    approveTreasuryTransActionIn = json['ApproveTreasuryTransActionIn'];
    approveTreasuryTransActionOut = json['ApproveTreasuryTransActionOut'];
    showSubmitConfirm = json['ShowSubmitConfirm'];
    itemGroupWithBranches = json['ItemGroupWithBranches'];
    itemWithSmallUnit = json['ItemWithSmallUnit'];
    changeCompanyToFoundation = json['ChangeCompanyToFoundation'];
    showGridReport = json['ShowGridReport'];
    prescriptionGlasses = json['PrescriptionGlasses'];
    averageCostInSpendStorage = json['AverageCostInSpendStorage'];
    showClientInTrxOut = json['ShowClientInTrxOut'];
    priceIncludeVat = json['PriceIncludeVat'];
    spendStoreCreateGl = json['SpendStoreCreateGl'];
    receiveStoreCreateGl = json['ReceiveStoreCreateGl'];
    settlementCreateGl = json['SettlementCreateGl'];
    transferCreateGl = json['TransferCreateGl'];
    wbTransport = json['WbTransport'];
    possibleEditSaleInvoice = json['PossibleEditSaleInvoice'];
    accTreeForClient = json['AccTreeForClient'];
    accTreeForSupplier = json['AccTreeForSupplier'];
    wbLaundary = json['WbLaundary'];
    wbRealState = json['WbRealState'];
    wbScreenSettings = json['WbScreenSettings'];
    wbClassification = json['WbClassification'];
    wbAddSaleOfferInInvoice = json['WbAddSaleOfferInInvoice'];
    wbAddSaleOrderInInvoice = json['WbAddSaleOrderInInvoice'];
    isMainBranch = json['IsMainBranch'];
    showAllStoresInMainBranch = json['ShowAllStoresInMainBranch'];
    showAllTreasuryInMainBranch = json['ShowAllTreasuryInMainBranch'];
    showAllBanksInMainBranch = json['ShowAllBanksInMainBranch'];
    showAccountTreeInBranch = json['ShowAccountTreeInBranch'];
    showItemsInPurchase = json['ShowItemsInPurchase'];
    mustChooseSalesPerson = json['MustChooseSalesPerson'];
    showAllCcenter = json['ShowAllCcenter'];
    allowEditDocdateSaleInvoice = json['AllowEditDocdateSaleInvoice'];
    splitAccTreeInTreasuryTypes = json['SplitAccTreeInTreasuryTypes'];
    showAllBranchesInPurchase = json['ShowAllBranchesInPurchase'];
    showAllStoresInPurchase = json['ShowAllStoresInPurchase'];
    canChangeTreasuryTypes = json['CanChangeTreasuryTypes'];
    wbPatchCodeInSales = json['WbPatchCodeInSales'];
    wbPatchCodeInPurchase = json['WbPatchCodeInPurchase'];
    columns = json['Columns'];
    branchColumns = json['BranchColumns'];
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
    data['BranchLogo'] = this.branchLogo;
    data['BranchSignature'] = this.branchSignature;
    data['PhoneNo'] = this.phoneNo;
    data['CommercialNo'] = this.commercialNo;
    data['RoundToTwoNumbers'] = this.roundToTwoNumbers;
    data['RoundInBuy'] = this.roundInBuy;
    data['TaxNo'] = this.taxNo;
    data['RoomNo'] = this.roomNo;
    data['PostalZone'] = this.postalZone;
    data['PostalBox'] = this.postalBox;
    data['NationalAddress'] = this.nationalAddress;
    data['Address'] = this.address;
    data['InvoiceThem'] = this.invoiceThem;
    data['InvoiceThemList'] = this.invoiceThemList;
    data['BarCodeStart'] = this.barCodeStart;
    data['BarCodeLength'] = this.barCodeLength;
    data['QtyStart'] = this.qtyStart;
    data['QtyLength'] = this.qtyLength;
    data['QtySeparator'] = this.qtySeparator;
    data['RealStatePeriodNo'] = this.realStatePeriodNo;
    data['PriceStart'] = this.priceStart;
    data['PriceLength'] = this.priceLength;
    data['PriceSeparator'] = this.priceSeparator;
    data['TransferWithPrice'] = this.transferWithPrice;
    data['ZakatAuthority'] = this.zakatAuthority;
    data['IsMustOpenShift'] = this.isMustOpenShift;
    data['SchemeId'] = this.schemeId;
    data['RegistrationName'] = this.registrationName;
    data['StreetName'] = this.streetName;
    data['AdditionalStreetName'] = this.additionalStreetName;
    data['BuildingNumber'] = this.buildingNumber;
    data['PlotIdentification'] = this.plotIdentification;
    data['CityName'] = this.cityName;
    data['CountrySubentity'] = this.countrySubentity;
    data['CitySubdivisionName'] = this.citySubdivisionName;
    data['Industry'] = this.industry;
    data['EnvironmentMode'] = this.environmentMode;
    data['OTP'] = this.oTP;
    data['SellingWithPricePolicy'] = this.sellingWithPricePolicy;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
    data['LicenseNo'] = this.licenseNo;
    data['ActivityType'] = this.activityType;
    data['SaleSymbole'] = this.saleSymbole;
    data['SaleNumber'] = this.saleNumber;
    data['BuySymbole'] = this.buySymbole;
    data['BuyNumber'] = this.buyNumber;
    data['TransferSymbole'] = this.transferSymbole;
    data['TransferNumber'] = this.transferNumber;
    data['TreasurInSymbole'] = this.treasurInSymbole;
    data['TreasurInNumber'] = this.treasurInNumber;
    data['TreasurOutSymbole'] = this.treasurOutSymbole;
    data['TreasurOutNumber'] = this.treasurOutNumber;
    data['SaleByMinus'] = this.saleByMinus;
    data['WorkWithRestaurants'] = this.workWithRestaurants;
    data['ShowSalaryToEmp'] = this.showSalaryToEmp;
    data['HtmlSalesReport'] = this.htmlSalesReport;
    data['WorkWithWorkOrder'] = this.workWithWorkOrder;
    data['WorkWithSQ'] = this.workWithSQ;
    data['WorkWithScaleEntry'] = this.workWithScaleEntry;
    data['WorkWithCoupons'] = this.workWithCoupons;
    data['WorkWithLoyaltyPoints'] = this.workWithLoyaltyPoints;
    data['DiscountRate'] = this.discountRate;
    data['SeparateUnit'] = this.separateUnit;
    data['SeparateUnitBuys'] = this.separateUnitBuys;
    data['ApprovalOrdersDrainageTransferred'] =
        this.approvalOrdersDrainageTransferred;
    data['SeperateSaleOffer'] = this.seperateSaleOffer;
    data['BuyOfferInBuysinRow'] = this.buyOfferInBuysinRow;
    data['HideColorBuyOffer'] = this.hideColorBuyOffer;
    data['IsDirectSale'] = this.isDirectSale;
    data['WBAverageCost'] = this.wBAverageCost;
    data['ShowTrxno'] = this.showTrxno;
    data['PrintInvAuto'] = this.printInvAuto;
    data['ExtractWithProject'] = this.extractWithProject;
    data['IntegrateWithRsd'] = this.integrateWithRsd;
    data['IsGold'] = this.isGold;
    data['TotalPriceEditSales'] = this.totalPriceEditSales;
    data['SealUrl'] = this.sealUrl;
    data['SignatureUrl'] = this.signatureUrl;
    data['Entity'] = this.entity;
    data['EntityVatNo'] = this.entityVatNo;
    data['ShowStoreOnLevelSales'] = this.showStoreOnLevelSales;
    data['ShowWeightColumnSales'] = this.showWeightColumnSales;
    data['BuyInvoiceEditAllowInDocument'] = this.buyInvoiceEditAllowInDocument;
    data['BuyInvoiceNoEditforTerms'] = this.buyInvoiceNoEditforTerms;
    data['BuyInvoiceNoEditAllow'] = this.buyInvoiceNoEditAllow;
    data['SeparateUnitStoreTransfare'] = this.separateUnitStoreTransfare;
    data['MandatoryWeightBuy'] = this.mandatoryWeightBuy;
    data['PricingByColorOnly'] = this.pricingByColorOnly;
    data['ShowSupplierDiscount'] = this.showSupplierDiscount;
    data['SaleInvoiceSplitDocument'] = this.saleInvoiceSplitDocument;
    data['BuyInvoiceSplitDocument'] = this.buyInvoiceSplitDocument;
    data['SettingItemName'] = this.settingItemName;
    data['SettingItemCode'] = this.settingItemCode;
    data['SettingItemPrice'] = this.settingItemPrice;
    data['ReportHightSize'] = this.reportHightSize;
    data['ReportWidthSize'] = this.reportWidthSize;
    data['CycleItemOutApproval'] = this.cycleItemOutApproval;
    data['CycleApprovalStoreTransferSel'] = this.cycleApprovalStoreTransferSel;
    data['CycleManualRestrictionApproval'] =
        this.cycleManualRestrictionApproval;
    data['ApprovalItemOutTypeMannger'] = this.approvalItemOutTypeMannger;
    data['ApprovalStoreTransferTypeMannger'] =
        this.approvalStoreTransferTypeMannger;
    data['ApprovalManualRestrictionTypeMannger'] =
        this.approvalManualRestrictionTypeMannger;
    data['CycleApprovalReciteVouchers'] = this.cycleApprovalReciteVouchers;
    data['CycleApprovalBillVouchers'] = this.cycleApprovalBillVouchers;
    data['ApprovalTypeManngerBills'] = this.approvalTypeManngerBills;
    data['ApprovalTypeManngerRecites'] = this.approvalTypeManngerRecites;
    data['ApprovalBasedEmployees'] = this.approvalBasedEmployees;
    data['ApprovalMangers'] = this.approvalMangers;
    data['CycleItemOutApprovalSaleInvoiceS'] =
        this.cycleItemOutApprovalSaleInvoiceS;
    data['ApprovalItemOutTypeManngerSales'] =
        this.approvalItemOutTypeManngerSales;
    data['CycleItemOutApprovalBuyInvoice'] =
        this.cycleItemOutApprovalBuyInvoice;
    data['ApprovalItemOutTypeManngerBuys'] =
        this.approvalItemOutTypeManngerBuys;
    data['BuyExpirationDate'] = this.buyExpirationDate;
    data['BuyForceExpirationDate'] = this.buyForceExpirationDate;
    data['PatchCode'] = this.patchCode;
    data['SaleExpirationDate'] = this.saleExpirationDate;
    data['SaleForceExpirationDate'] = this.saleForceExpirationDate;
    data['StoreOnLevelSpendAndRecive'] = this.storeOnLevelSpendAndRecive;
    data['ContousInventory'] = this.contousInventory;
    data['ShowStoreOnLevelReturnSales'] = this.showStoreOnLevelReturnSales;
    data['ActTreeTo'] = this.actTreeTo;
    data['ActTreeFrom'] = this.actTreeFrom;
    data['AutoSendToZatca'] = this.autoSendToZatca;
    data['WbPos'] = this.wbPos;
    data['WbCcenter'] = this.wbCcenter;
    data['ApproveInvoice'] = this.approveInvoice;
    data['ApproveBuyInvoice'] = this.approveBuyInvoice;
    data['ApproveTreasuryTransActionIn'] = this.approveTreasuryTransActionIn;
    data['ApproveTreasuryTransActionOut'] = this.approveTreasuryTransActionOut;
    data['ShowSubmitConfirm'] = this.showSubmitConfirm;
    data['ItemGroupWithBranches'] = this.itemGroupWithBranches;
    data['ItemWithSmallUnit'] = this.itemWithSmallUnit;
    data['ChangeCompanyToFoundation'] = this.changeCompanyToFoundation;
    data['ShowGridReport'] = this.showGridReport;
    data['PrescriptionGlasses'] = this.prescriptionGlasses;
    data['AverageCostInSpendStorage'] = this.averageCostInSpendStorage;
    data['ShowClientInTrxOut'] = this.showClientInTrxOut;
    data['PriceIncludeVat'] = this.priceIncludeVat;
    data['SpendStoreCreateGl'] = this.spendStoreCreateGl;
    data['ReceiveStoreCreateGl'] = this.receiveStoreCreateGl;
    data['SettlementCreateGl'] = this.settlementCreateGl;
    data['TransferCreateGl'] = this.transferCreateGl;
    data['WbTransport'] = this.wbTransport;
    data['PossibleEditSaleInvoice'] = this.possibleEditSaleInvoice;
    data['AccTreeForClient'] = this.accTreeForClient;
    data['AccTreeForSupplier'] = this.accTreeForSupplier;
    data['WbLaundary'] = this.wbLaundary;
    data['WbRealState'] = this.wbRealState;
    data['WbScreenSettings'] = this.wbScreenSettings;
    data['WbClassification'] = this.wbClassification;
    data['WbAddSaleOfferInInvoice'] = this.wbAddSaleOfferInInvoice;
    data['WbAddSaleOrderInInvoice'] = this.wbAddSaleOrderInInvoice;
    data['IsMainBranch'] = this.isMainBranch;
    data['ShowAllStoresInMainBranch'] = this.showAllStoresInMainBranch;
    data['ShowAllTreasuryInMainBranch'] = this.showAllTreasuryInMainBranch;
    data['ShowAllBanksInMainBranch'] = this.showAllBanksInMainBranch;
    data['ShowAccountTreeInBranch'] = this.showAccountTreeInBranch;
    data['ShowItemsInPurchase'] = this.showItemsInPurchase;
    data['MustChooseSalesPerson'] = this.mustChooseSalesPerson;
    data['ShowAllCcenter'] = this.showAllCcenter;
    data['AllowEditDocdateSaleInvoice'] = this.allowEditDocdateSaleInvoice;
    data['SplitAccTreeInTreasuryTypes'] = this.splitAccTreeInTreasuryTypes;
    data['ShowAllBranchesInPurchase'] = this.showAllBranchesInPurchase;
    data['ShowAllStoresInPurchase'] = this.showAllStoresInPurchase;
    data['CanChangeTreasuryTypes'] = this.canChangeTreasuryTypes;
    data['WbPatchCodeInSales'] = this.wbPatchCodeInSales;
    data['WbPatchCodeInPurchase'] = this.wbPatchCodeInPurchase;
    data['Columns'] = this.columns;
    data['BranchColumns'] = this.branchColumns;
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
