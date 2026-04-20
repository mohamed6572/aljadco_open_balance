class LoginModel {
  bool? isSuccess;
  dynamic statusCode;
  String? message;
  ObjLogin? obj;
  dynamic errorMessage;

  LoginModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  LoginModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ObjLogin.fromJson(json['Obj']) : null;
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

class ObjLogin {
  String? userName;
  dynamic password;
  String? email;
  dynamic nameAr;
  dynamic phoneNumber;
  dynamic roleId;
  dynamic roleGroupId;
  String? roleName;
  dynamic role;
  bool? allowToGiveDiscount;
  bool? wbPermission;
  bool? allowToChangePrice;
  dynamic employeeId;
  String? accessToken;
  bool? isSalesRepresentative;
  bool? isCashier;
  bool? approveInvoice;
  num? paymentType;
  String? branchId;
  dynamic branchName;
  BranchSettings? branchSettings;
  List<UserBranchs>? userBranchs;

  ObjLogin(
      {this.userName,
        this.password,
        this.email,
        this.wbPermission,
        this.nameAr,
        this.phoneNumber,
        this.paymentType,
        this.roleId,
        this.roleGroupId,
        this.roleName,
        this.role,
        this.allowToGiveDiscount,
        this.allowToChangePrice,
        this.employeeId,
        this.accessToken,
        this.isSalesRepresentative,
        this.isCashier,
        this.approveInvoice,
        this.branchId,
        this.branchName,
        this.branchSettings,
        this.userBranchs});

  ObjLogin.fromJson(Map<String, dynamic> json) {
    userName = json['UserName'];
    password = json['Password'];
    wbPermission = json['WbPermission'];
    email = json['Email'];
    nameAr = json['NameAr'];
    phoneNumber = json['PhoneNumber'];
    paymentType = json['PaymentType'];
    roleId = json['RoleId'];
    print('-----------from model--------------------- ${json['RoleGroupId']} -------------');
    roleGroupId = json['RoleGroupId'];
    roleName = json['RoleName'];
    role = json['Role'];
    allowToGiveDiscount = json['AllowToGiveDiscount'];
    allowToChangePrice = json['AllowToChangePrice'];
    employeeId = json['EmployeeId'];
    accessToken = json['AccessToken'];
    isSalesRepresentative = json['IsSalesRepresentative'];
    isCashier = json['IsCashier'];
    approveInvoice = json['ApproveInvoice'];
    branchId = json['BranchId'];
    branchName = json['BranchName'];
    branchSettings = json['BranchSettings'] != null
        ? new BranchSettings.fromJson(json['BranchSettings'])
        : null;
    if (json['UserBranchs'] != null) {
      userBranchs = <UserBranchs>[];
      json['UserBranchs'].forEach((v) {
        userBranchs!.add(new UserBranchs.fromJson(v));
      });
    }
  }


  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['UserName'] = this.userName;
    data['Password'] = this.password;
    data['WbPermission'] = this.wbPermission;
    data['Email'] = this.email;
    data['NameAr'] = this.nameAr;
    data['PhoneNumber'] = this.phoneNumber;
    data['RoleId'] = this.roleId;
    data['RoleGroupId'] = this.roleGroupId;
    data['PaymentType'] = this.paymentType;
    data['RoleName'] = this.roleName;
    data['Role'] = this.role;
    data['AllowToGiveDiscount'] = this.allowToGiveDiscount;
    data['AllowToChangePrice'] = this.allowToChangePrice;
    data['EmployeeId'] = this.employeeId;
    data['AccessToken'] = this.accessToken;
    data['IsSalesRepresentative'] = this.isSalesRepresentative;
    data['IsCashier'] = this.isCashier;
    data['ApproveInvoice'] = this.approveInvoice;
    data['BranchId'] = this.branchId;
    data['BranchName'] = this.branchName;
    if (this.branchSettings != null) {
      data['BranchSettings'] = this.branchSettings!.toJson();
    }
    if (this.userBranchs != null) {
      data['UserBranchs'] = this.userBranchs!.map((v) => v.toJson()).toList();
    }
    return data;
  }

}

class BranchSettings {
  dynamic branchLogo;
  dynamic branchSignature;
  dynamic phoneNo;
  dynamic commercialNo;
  bool? roundToTwoNumbers;
  String? taxNo;
  String? roomNo;
  String? postalZone;
  String? postalBox;
  dynamic nationalAddress;
  dynamic address;
  dynamic invoiceThem;
  dynamic invoiceThemList;
  dynamic tBL005ID;
  dynamic barCodeStart;
  dynamic barCodeLength;
  dynamic qtyStart;
  dynamic qtyLength;
  dynamic qtySeparator;
  dynamic priceStart;
  dynamic priceLength;
  dynamic priceSeparator;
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
  dynamic environmentMode;
  dynamic oTP;
  bool? sellingWithPricePolicy;
  dynamic pricePolicyId;
  dynamic pricePolicyName;
  bool? hideBalance;
  bool? hideDiscount;
  bool? hideDiscountClient;
  bool? hideTotalAfterVat;
  bool? hideVat;
  bool? hideBouns;
  bool? hideItemData;
  bool? hideItemSpare;
  bool? hideDocProjects;
  bool? hideDocClassification;
  bool? hideDocProjectsSale;
  bool? hideDocClassificationSale;
  dynamic licenseNo;
  bool? hideNotesSale;
  bool? hideBalanceBuyOffer;
  bool? hideBalanceBuyOffer2;
  bool? hideDateArrivalBuyOffer;
  dynamic activityType;
  dynamic saleSymbole;
  dynamic saleNumber;
  dynamic buySymbole;
  dynamic buyNumber;
  dynamic transferSymbole;
  dynamic transferNumber;
  dynamic treasurInSymbole;
  dynamic treasurInNumber;
  dynamic treasurOutSymbole;
  dynamic treasurOutNumber;
  bool? saleByMinus;
  bool? hideBuyTall;
  bool? hideBuyWide;
  bool? hideBuySize;
  bool? hideBuyColor;
  bool? hideBuyWeight;
  bool? discountRate;
  bool? separateUnit;
  bool? separateUnitBuys;
  bool? approvalOrdersDrainageTransferred;
  bool? seperateSaleOffer;
  bool? buyOfferInBuysinRow;
  bool? hideColorBuyOffer;
  bool? hideColorBuyOffer2;
  bool? isDirectSale;
  bool? wBAverageCost;
  bool? showTrxno;
  bool? printInvAuto;
  bool? extractWithProject;
  bool? integrateWithRsd;
  bool? isGold;
  bool? separateUnitBuyOffer;
  bool? separateUnitBuyOfferPrice;
  bool? separateUnitTransferred;
  bool? separateUnitStoreAdjustment;
  bool? separateUnitStoreBalance;
  bool? alMhannaItemCode;
  bool? hideSupplierVatNo;
  bool? totalPriceEditSales;
  dynamic sealUrl;
  dynamic signatureUrl;
  bool? entity;
  bool? entityVatNo;
  bool? itemCodeStorageOpenBalance;
  bool? itemCodeStoreAdjustment;
  bool? itemCodeSpendAndReceive;
  bool? itemCodeTransfer;
  bool? itemCodeBuyOfferPriceBalance;
  bool? itemCodeBuyOffer;
  bool? itemCodeBuyInvoice;
  bool? itemCodePriceList;
  bool? itemCodeSaleOffer;
  bool? itemCodeSaleInvoice;
  bool? hideStoreOnLevelSales;
  bool? showStoreOnLevelSales;
  bool? showStoreOnLevelBuyInvoice;
  bool? showWeightColumnSales;
  bool? showWeightColumnStoreTransfare;
  bool? showWeightColumnBuyInvoice;
  bool? showWeightColumnBuyOffer;
  bool? showWeightColumnOffers;
  bool? showWeightColumnBuyOfferPrice;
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
  dynamic reportHightSize;
  dynamic reportWidthSize;
  bool? cycleItemOutApproval;
  bool? cycleApprovalStoreTransferSel;
  bool? cycleManualRestrictionApproval;
  dynamic approvalItemOutTypeMannger;
  dynamic approvalStoreTransferTypeMannger;
  dynamic approvalManualRestrictionTypeMannger;
  bool? cycleApprovalReciteVouchers;
  bool? cycleApprovalBillVouchers;
  dynamic approvalTypeManngerBills;
  dynamic approvalTypeManngerRecites;
  dynamic approvalBasedEmployees;
  dynamic approvalMangers;
  bool? cycleItemOutApprovalSaleInvoiceS;
  dynamic approvalItemOutTypeManngerSales;
  bool? cycleItemOutApprovalBuyInvoice;
  dynamic approvalItemOutTypeManngerBuys;
  bool? salesExpirationDate;
  bool? salesForceExpirationDate;
  bool? buyExpirationDate;
  bool? buyForceExpirationDate;
  bool? patchCode;
  bool? salesPatchCode;
  bool? storageOpenBalancePatchCode;
  bool? storageOpenBalanceExpirationDate;
  bool? storageOpenBalanceForceExpirationDate;
  bool? storeOnLevelSpendAndRecive;
  dynamic printNotesSaleInv;
  dynamic printAdressSaleInv;
  bool? printItemColSaleInv;
  bool? printColumSaleInv;
  bool? printUnitColSaleInv;
  bool? printSQColSaleInv;
  bool? printDiscountColSaleInv;
  bool? printVatColSaleInv;
  bool? printItemUnitSeprationColSaleInv;
  bool? contousInventory;
  bool? showStoreOnLevelReturnSales;
  dynamic actTreeTo;
  dynamic actTreeFrom;
  bool? autoSendToZatca;
  bool? wbPos;
  bool? wbCcenter;
  bool? approveInvoice;
  bool? showSubmitConfirm;
  dynamic columns;
  dynamic branchColumns;
  dynamic id;
  dynamic no;
  String? guid;
  String? nameAr;
  dynamic nameEn;
  dynamic branchId;
  dynamic branchName;
  dynamic companyId;
  dynamic companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic createdBy;
  bool? isUpdated;
  dynamic lastUpdatedBy;
  String? lastUpdatedDate;
  dynamic updatedCount;
  bool? isCanceled;
  dynamic cancelById;
  dynamic cancelBy;
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  dynamic modifyCount;
  dynamic updateFlag;

  BranchSettings(
      {this.branchLogo,
        this.branchSignature,
        this.phoneNo,
        this.commercialNo,
        this.roundToTwoNumbers,
        this.taxNo,
        this.roomNo,
        this.postalZone,
        this.postalBox,
        this.nationalAddress,
        this.address,
        this.invoiceThem,
        this.invoiceThemList,
        this.tBL005ID,
        this.barCodeStart,
        this.barCodeLength,
        this.qtyStart,
        this.qtyLength,
        this.qtySeparator,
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
        this.hideBalance,
        this.hideDiscount,
        this.hideDiscountClient,
        this.hideTotalAfterVat,
        this.hideVat,
        this.hideBouns,
        this.hideItemData,
        this.hideItemSpare,
        this.hideDocProjects,
        this.hideDocClassification,
        this.hideDocProjectsSale,
        this.hideDocClassificationSale,
        this.licenseNo,
        this.hideNotesSale,
        this.hideBalanceBuyOffer,
        this.hideBalanceBuyOffer2,
        this.hideDateArrivalBuyOffer,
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
        this.hideBuyTall,
        this.hideBuyWide,
        this.hideBuySize,
        this.hideBuyColor,
        this.hideBuyWeight,
        this.discountRate,
        this.separateUnit,
        this.separateUnitBuys,
        this.approvalOrdersDrainageTransferred,
        this.seperateSaleOffer,
        this.buyOfferInBuysinRow,
        this.hideColorBuyOffer,
        this.hideColorBuyOffer2,
        this.isDirectSale,
        this.wBAverageCost,
        this.showTrxno,
        this.printInvAuto,
        this.extractWithProject,
        this.integrateWithRsd,
        this.isGold,
        this.separateUnitBuyOffer,
        this.separateUnitBuyOfferPrice,
        this.separateUnitTransferred,
        this.separateUnitStoreAdjustment,
        this.separateUnitStoreBalance,
        this.alMhannaItemCode,
        this.hideSupplierVatNo,
        this.totalPriceEditSales,
        this.sealUrl,
        this.signatureUrl,
        this.entity,
        this.entityVatNo,
        this.itemCodeStorageOpenBalance,
        this.itemCodeStoreAdjustment,
        this.itemCodeSpendAndReceive,
        this.itemCodeTransfer,
        this.itemCodeBuyOfferPriceBalance,
        this.itemCodeBuyOffer,
        this.itemCodeBuyInvoice,
        this.itemCodePriceList,
        this.itemCodeSaleOffer,
        this.itemCodeSaleInvoice,
        this.hideStoreOnLevelSales,
        this.showStoreOnLevelSales,
        this.showStoreOnLevelBuyInvoice,
        this.showWeightColumnSales,
        this.showWeightColumnStoreTransfare,
        this.showWeightColumnBuyInvoice,
        this.showWeightColumnBuyOffer,
        this.showWeightColumnOffers,
        this.showWeightColumnBuyOfferPrice,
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
        this.salesExpirationDate,
        this.salesForceExpirationDate,
        this.buyExpirationDate,
        this.buyForceExpirationDate,
        this.patchCode,
        this.salesPatchCode,
        this.storageOpenBalancePatchCode,
        this.storageOpenBalanceExpirationDate,
        this.storageOpenBalanceForceExpirationDate,
        this.storeOnLevelSpendAndRecive,
        this.printNotesSaleInv,
        this.printAdressSaleInv,
        this.printItemColSaleInv,
        this.printColumSaleInv,
        this.printUnitColSaleInv,
        this.printSQColSaleInv,
        this.printDiscountColSaleInv,
        this.printVatColSaleInv,
        this.printItemUnitSeprationColSaleInv,
        this.contousInventory,
        this.showStoreOnLevelReturnSales,
        this.actTreeTo,
        this.actTreeFrom,
        this.autoSendToZatca,
        this.wbPos,
        this.wbCcenter,
        this.approveInvoice,
        this.showSubmitConfirm,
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

  BranchSettings.fromJson(Map<String, dynamic> json) {
    branchLogo = json['BranchLogo'];
    branchSignature = json['BranchSignature'];
    phoneNo = json['PhoneNo'];
    commercialNo = json['CommercialNo'];
    roundToTwoNumbers = json['RoundToTwoNumbers'];
    taxNo = json['TaxNo'];
    roomNo = json['RoomNo'];
    postalZone = json['PostalZone'];
    postalBox = json['PostalBox'];
    nationalAddress = json['NationalAddress'];
    address = json['Address'];
    invoiceThem = json['InvoiceThem'];
    invoiceThemList = json['InvoiceThemList'];
    tBL005ID = json['TBL005ID'];
    barCodeStart = json['BarCodeStart'];
    barCodeLength = json['BarCodeLength'];
    qtyStart = json['QtyStart'];
    qtyLength = json['QtyLength'];
    qtySeparator = json['QtySeparator'];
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
    hideBalance = json['HideBalance'];
    hideDiscount = json['HideDiscount'];
    hideDiscountClient = json['HideDiscountClient'];
    hideTotalAfterVat = json['HideTotalAfterVat'];
    hideVat = json['HideVat'];
    hideBouns = json['HideBouns'];
    hideItemData = json['HideItemData'];
    hideItemSpare = json['HideItemSpare'];
    hideDocProjects = json['HideDocProjects'];
    hideDocClassification = json['HideDocClassification'];
    hideDocProjectsSale = json['HideDocProjectsSale'];
    hideDocClassificationSale = json['HideDocClassificationSale'];
    licenseNo = json['LicenseNo'];
    hideNotesSale = json['HideNotesSale'];
    hideBalanceBuyOffer = json['HideBalanceBuyOffer'];
    hideBalanceBuyOffer2 = json['HideBalanceBuyOffer2'];
    hideDateArrivalBuyOffer = json['HideDateArrivalBuyOffer'];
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
    hideBuyTall = json['HideBuyTall'];
    hideBuyWide = json['HideBuyWide'];
    hideBuySize = json['HideBuySize'];
    hideBuyColor = json['HideBuyColor'];
    hideBuyWeight = json['HideBuyWeight'];
    discountRate = json['DiscountRate'];
    separateUnit = json['SeparateUnit'];
    separateUnitBuys = json['SeparateUnitBuys'];
    approvalOrdersDrainageTransferred =
    json['ApprovalOrdersDrainageTransferred'];
    seperateSaleOffer = json['SeperateSaleOffer'];
    buyOfferInBuysinRow = json['BuyOfferInBuysinRow'];
    hideColorBuyOffer = json['HideColorBuyOffer'];
    hideColorBuyOffer2 = json['HideColorBuyOffer2'];
    isDirectSale = json['IsDirectSale'];
    wBAverageCost = json['WBAverageCost'];
    showTrxno = json['ShowTrxno'];
    printInvAuto = json['PrintInvAuto'];
    extractWithProject = json['ExtractWithProject'];
    integrateWithRsd = json['IntegrateWithRsd'];
    isGold = json['IsGold'];
    separateUnitBuyOffer = json['SeparateUnitBuyOffer'];
    separateUnitBuyOfferPrice = json['SeparateUnitBuyOfferPrice'];
    separateUnitTransferred = json['SeparateUnitTransferred'];
    separateUnitStoreAdjustment = json['SeparateUnitStoreAdjustment'];
    separateUnitStoreBalance = json['SeparateUnitStoreBalance'];
    alMhannaItemCode = json['AlMhannaItemCode'];
    hideSupplierVatNo = json['HideSupplierVatNo'];
    totalPriceEditSales = json['TotalPriceEditSales'];
    sealUrl = json['SealUrl'];
    signatureUrl = json['SignatureUrl'];
    entity = json['Entity'];
    entityVatNo = json['EntityVatNo'];
    itemCodeStorageOpenBalance = json['ItemCodeStorageOpenBalance'];
    itemCodeStoreAdjustment = json['ItemCodeStoreAdjustment'];
    itemCodeSpendAndReceive = json['ItemCodeSpendAndReceive'];
    itemCodeTransfer = json['ItemCodeTransfer'];
    itemCodeBuyOfferPriceBalance = json['ItemCodeBuyOfferPriceBalance'];
    itemCodeBuyOffer = json['ItemCodeBuyOffer'];
    itemCodeBuyInvoice = json['ItemCodeBuyInvoice'];
    itemCodePriceList = json['ItemCodePriceList'];
    itemCodeSaleOffer = json['ItemCodeSaleOffer'];
    itemCodeSaleInvoice = json['ItemCodeSaleInvoice'];
    hideStoreOnLevelSales = json['HideStoreOnLevelSales'];
    showStoreOnLevelSales = json['ShowStoreOnLevelSales'];
    showStoreOnLevelBuyInvoice = json['ShowStoreOnLevelBuyInvoice'];
    showWeightColumnSales = json['ShowWeightColumnSales'];
    showWeightColumnStoreTransfare = json['ShowWeightColumnStoreTransfare'];
    showWeightColumnBuyInvoice = json['ShowWeightColumnBuyInvoice'];
    showWeightColumnBuyOffer = json['ShowWeightColumnBuyOffer'];
    showWeightColumnOffers = json['ShowWeightColumnOffers'];
    showWeightColumnBuyOfferPrice = json['ShowWeightColumnBuyOfferPrice'];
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
    salesExpirationDate = json['SalesExpirationDate'];
    salesForceExpirationDate = json['SalesForceExpirationDate'];
    buyExpirationDate = json['BuyExpirationDate'];
    buyForceExpirationDate = json['BuyForceExpirationDate'];
    patchCode = json['PatchCode'];
    salesPatchCode = json['SalesPatchCode'];
    storageOpenBalancePatchCode = json['StorageOpenBalancePatchCode'];
    storageOpenBalanceExpirationDate = json['StorageOpenBalanceExpirationDate'];
    storageOpenBalanceForceExpirationDate =
    json['StorageOpenBalanceForceExpirationDate'];
    storeOnLevelSpendAndRecive = json['StoreOnLevelSpendAndRecive'];
    printNotesSaleInv = json['PrintNotesSaleInv'];
    printAdressSaleInv = json['PrintAdressSaleInv'];
    printItemColSaleInv = json['PrintItemColSaleInv'];
    printColumSaleInv = json['PrintColumSaleInv'];
    printUnitColSaleInv = json['PrintUnitColSaleInv'];
    printSQColSaleInv = json['PrintSQColSaleInv'];
    printDiscountColSaleInv = json['PrintDiscountColSaleInv'];
    printVatColSaleInv = json['PrintVatColSaleInv'];
    printItemUnitSeprationColSaleInv = json['PrintItemUnitSeprationColSaleInv'];
    contousInventory = json['ContousInventory'];
    showStoreOnLevelReturnSales = json['ShowStoreOnLevelReturnSales'];
    actTreeTo = json['ActTreeTo'];
    actTreeFrom = json['ActTreeFrom'];
    autoSendToZatca = json['AutoSendToZatca'];
    wbPos = json['WbPos'];
    wbCcenter = json['WbCcenter'];
    approveInvoice = json['ApproveInvoice'];
    showSubmitConfirm = json['ShowSubmitConfirm'];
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
    data['TaxNo'] = this.taxNo;
    data['RoomNo'] = this.roomNo;
    data['PostalZone'] = this.postalZone;
    data['PostalBox'] = this.postalBox;
    data['NationalAddress'] = this.nationalAddress;
    data['Address'] = this.address;
    data['InvoiceThem'] = this.invoiceThem;
    data['InvoiceThemList'] = this.invoiceThemList;
    data['TBL005ID'] = this.tBL005ID;
    data['BarCodeStart'] = this.barCodeStart;
    data['BarCodeLength'] = this.barCodeLength;
    data['QtyStart'] = this.qtyStart;
    data['QtyLength'] = this.qtyLength;
    data['QtySeparator'] = this.qtySeparator;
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
    data['HideBalance'] = this.hideBalance;
    data['HideDiscount'] = this.hideDiscount;
    data['HideDiscountClient'] = this.hideDiscountClient;
    data['HideTotalAfterVat'] = this.hideTotalAfterVat;
    data['HideVat'] = this.hideVat;
    data['HideBouns'] = this.hideBouns;
    data['HideItemData'] = this.hideItemData;
    data['HideItemSpare'] = this.hideItemSpare;
    data['HideDocProjects'] = this.hideDocProjects;
    data['HideDocClassification'] = this.hideDocClassification;
    data['HideDocProjectsSale'] = this.hideDocProjectsSale;
    data['HideDocClassificationSale'] = this.hideDocClassificationSale;
    data['LicenseNo'] = this.licenseNo;
    data['HideNotesSale'] = this.hideNotesSale;
    data['HideBalanceBuyOffer'] = this.hideBalanceBuyOffer;
    data['HideBalanceBuyOffer2'] = this.hideBalanceBuyOffer2;
    data['HideDateArrivalBuyOffer'] = this.hideDateArrivalBuyOffer;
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
    data['HideBuyTall'] = this.hideBuyTall;
    data['HideBuyWide'] = this.hideBuyWide;
    data['HideBuySize'] = this.hideBuySize;
    data['HideBuyColor'] = this.hideBuyColor;
    data['HideBuyWeight'] = this.hideBuyWeight;
    data['DiscountRate'] = this.discountRate;
    data['SeparateUnit'] = this.separateUnit;
    data['SeparateUnitBuys'] = this.separateUnitBuys;
    data['ApprovalOrdersDrainageTransferred'] =
        this.approvalOrdersDrainageTransferred;
    data['SeperateSaleOffer'] = this.seperateSaleOffer;
    data['BuyOfferInBuysinRow'] = this.buyOfferInBuysinRow;
    data['HideColorBuyOffer'] = this.hideColorBuyOffer;
    data['HideColorBuyOffer2'] = this.hideColorBuyOffer2;
    data['IsDirectSale'] = this.isDirectSale;
    data['WBAverageCost'] = this.wBAverageCost;
    data['ShowTrxno'] = this.showTrxno;
    data['PrintInvAuto'] = this.printInvAuto;
    data['ExtractWithProject'] = this.extractWithProject;
    data['IntegrateWithRsd'] = this.integrateWithRsd;
    data['IsGold'] = this.isGold;
    data['SeparateUnitBuyOffer'] = this.separateUnitBuyOffer;
    data['SeparateUnitBuyOfferPrice'] = this.separateUnitBuyOfferPrice;
    data['SeparateUnitTransferred'] = this.separateUnitTransferred;
    data['SeparateUnitStoreAdjustment'] = this.separateUnitStoreAdjustment;
    data['SeparateUnitStoreBalance'] = this.separateUnitStoreBalance;
    data['AlMhannaItemCode'] = this.alMhannaItemCode;
    data['HideSupplierVatNo'] = this.hideSupplierVatNo;
    data['TotalPriceEditSales'] = this.totalPriceEditSales;
    data['SealUrl'] = this.sealUrl;
    data['SignatureUrl'] = this.signatureUrl;
    data['Entity'] = this.entity;
    data['EntityVatNo'] = this.entityVatNo;
    data['ItemCodeStorageOpenBalance'] = this.itemCodeStorageOpenBalance;
    data['ItemCodeStoreAdjustment'] = this.itemCodeStoreAdjustment;
    data['ItemCodeSpendAndReceive'] = this.itemCodeSpendAndReceive;
    data['ItemCodeTransfer'] = this.itemCodeTransfer;
    data['ItemCodeBuyOfferPriceBalance'] = this.itemCodeBuyOfferPriceBalance;
    data['ItemCodeBuyOffer'] = this.itemCodeBuyOffer;
    data['ItemCodeBuyInvoice'] = this.itemCodeBuyInvoice;
    data['ItemCodePriceList'] = this.itemCodePriceList;
    data['ItemCodeSaleOffer'] = this.itemCodeSaleOffer;
    data['ItemCodeSaleInvoice'] = this.itemCodeSaleInvoice;
    data['HideStoreOnLevelSales'] = this.hideStoreOnLevelSales;
    data['ShowStoreOnLevelSales'] = this.showStoreOnLevelSales;
    data['ShowStoreOnLevelBuyInvoice'] = this.showStoreOnLevelBuyInvoice;
    data['ShowWeightColumnSales'] = this.showWeightColumnSales;
    data['ShowWeightColumnStoreTransfare'] =
        this.showWeightColumnStoreTransfare;
    data['ShowWeightColumnBuyInvoice'] = this.showWeightColumnBuyInvoice;
    data['ShowWeightColumnBuyOffer'] = this.showWeightColumnBuyOffer;
    data['ShowWeightColumnOffers'] = this.showWeightColumnOffers;
    data['ShowWeightColumnBuyOfferPrice'] = this.showWeightColumnBuyOfferPrice;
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
    data['SalesExpirationDate'] = this.salesExpirationDate;
    data['SalesForceExpirationDate'] = this.salesForceExpirationDate;
    data['BuyExpirationDate'] = this.buyExpirationDate;
    data['BuyForceExpirationDate'] = this.buyForceExpirationDate;
    data['PatchCode'] = this.patchCode;
    data['SalesPatchCode'] = this.salesPatchCode;
    data['StorageOpenBalancePatchCode'] = this.storageOpenBalancePatchCode;
    data['StorageOpenBalanceExpirationDate'] =
        this.storageOpenBalanceExpirationDate;
    data['StorageOpenBalanceForceExpirationDate'] =
        this.storageOpenBalanceForceExpirationDate;
    data['StoreOnLevelSpendAndRecive'] = this.storeOnLevelSpendAndRecive;
    data['PrintNotesSaleInv'] = this.printNotesSaleInv;
    data['PrintAdressSaleInv'] = this.printAdressSaleInv;
    data['PrintItemColSaleInv'] = this.printItemColSaleInv;
    data['PrintColumSaleInv'] = this.printColumSaleInv;
    data['PrintUnitColSaleInv'] = this.printUnitColSaleInv;
    data['PrintSQColSaleInv'] = this.printSQColSaleInv;
    data['PrintDiscountColSaleInv'] = this.printDiscountColSaleInv;
    data['PrintVatColSaleInv'] = this.printVatColSaleInv;
    data['PrintItemUnitSeprationColSaleInv'] =
        this.printItemUnitSeprationColSaleInv;
    data['ContousInventory'] = this.contousInventory;
    data['ShowStoreOnLevelReturnSales'] = this.showStoreOnLevelReturnSales;
    data['ActTreeTo'] = this.actTreeTo;
    data['ActTreeFrom'] = this.actTreeFrom;
    data['AutoSendToZatca'] = this.autoSendToZatca;
    data['WbPos'] = this.wbPos;
    data['WbCcenter'] = this.wbCcenter;
    data['ApproveInvoice'] = this.approveInvoice;
    data['ShowSubmitConfirm'] = this.showSubmitConfirm;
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

class UserBranchs {
  dynamic userBranchId;
  dynamic userBranchName;
  String? userId;
  dynamic id;
  dynamic no;
  String? guid;
  String? nameAr;
  dynamic nameEn;
  dynamic branchId;
  String? branchName;
  dynamic companyId;
  dynamic companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic createdBy;
  bool? isUpdated;
  dynamic lastUpdatedBy;
  String? lastUpdatedDate;
  dynamic updatedCount;
  bool? isCanceled;
  dynamic cancelById;
  dynamic cancelBy;
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  dynamic modifyCount;
  dynamic updateFlag;

  UserBranchs(
      {this.userBranchId,
        this.userBranchName,
        this.userId,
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

  UserBranchs.fromJson(Map<String, dynamic> json) {
    userBranchId = json['UserBranchId'];
    userBranchName = json['UserBranchName'];
    userId = json['UserId'];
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
    data['UserBranchId'] = this.userBranchId;
    data['UserBranchName'] = this.userBranchName;
    data['UserId'] = this.userId;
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
