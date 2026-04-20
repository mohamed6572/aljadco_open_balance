class OpenBalanceInitModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  OpenBalanceInitObj? obj;
  dynamic errorMessage;

  OpenBalanceInitModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  OpenBalanceInitModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new OpenBalanceInitObj.fromJson(json['Obj']) : null;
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

class OpenBalanceInitObj {
  List<Branches>? branches;
  List<Stores>? stores;
  List<String>? detailsColumns;
  num? docNo;

  OpenBalanceInitObj({this.branches, this.stores, this.detailsColumns, this.docNo});

  OpenBalanceInitObj.fromJson(Map<String, dynamic> json) {
    if (json['branches'] != null) {
      branches = <Branches>[];
      json['branches'].forEach((v) {
        branches!.add(new Branches.fromJson(v));
      });
    }
    if (json['stores'] != null) {
      stores = <Stores>[];
      json['stores'].forEach((v) {
        stores!.add(new Stores.fromJson(v));
      });
    }
    detailsColumns = json['DetailsColumns'].cast<String>();
    docNo = json['docNo'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.branches != null) {
      data['branches'] = this.branches!.map((v) => v.toJson()).toList();
    }
    if (this.stores != null) {
      data['stores'] = this.stores!.map((v) => v.toJson()).toList();
    }
    data['DetailsColumns'] = this.detailsColumns;
    data['docNo'] = this.docNo;
    return data;
  }
}

class Branches {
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
  bool? showClientInTrxOut;
  bool? priceIncludeVat;
  bool? spendStoreCreateGl;
  bool? receiveStoreCreateGl;
  bool? settlementCreateGl;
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
  bool? showItemsInPurchase;
  bool? mustChooseSalesPerson;
  bool? showAllCcenter;
  bool? allowEditDocdateSaleInvoice;
  bool? splitAccTreeInTreasuryTypes;
  bool? showAllBranchesInPurchase;
  bool? showAllStoresInPurchase;
  bool? canChangeTreasuryTypes;
  bool? wbPatchCodeInSales;
  bool? wbPatchCodeInPurchase;
  bool? allowEditVatPurchase;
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

  Branches(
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
        this.allowEditVatPurchase,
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

  Branches.fromJson(Map<String, dynamic> json) {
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
    allowEditVatPurchase = json['AllowEditVatPurchase'];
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
    data['AllowEditVatPurchase'] = this.allowEditVatPurchase;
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

class Stores {
  dynamic code;
  dynamic employeeUserName;
  dynamic employeeName;
  dynamic accountCode;
  num? accountID;
  dynamic accountName;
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

  Stores(
      {this.code,
        this.employeeUserName,
        this.employeeName,
        this.accountCode,
        this.accountID,
        this.accountName,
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

  Stores.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    employeeUserName = json['EmployeeUserName'];
    employeeName = json['EmployeeName'];
    accountCode = json['AccountCode'];
    accountID = json['AccountID'];
    accountName = json['AccountName'];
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
    data['EmployeeUserName'] = this.employeeUserName;
    data['EmployeeName'] = this.employeeName;
    data['AccountCode'] = this.accountCode;
    data['AccountID'] = this.accountID;
    data['AccountName'] = this.accountName;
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
