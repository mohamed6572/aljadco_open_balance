import '../view/sales_feture/widgets/invoice_sales/models/invoice_init_model.dart';

class clients_model {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  List<clientName_Obj>? obj;
  dynamic errorMessage;

  clients_model(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  clients_model.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      obj = <clientName_Obj>[];
      json['Obj'].forEach((v) {
        obj!.add(new clientName_Obj.fromJson(v));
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

class clientName_Obj {
  String? taxNo;
  dynamic paymentType;
  String? clientCode;
  String? docNo;
  String? commercialNo;
  bool? vatClient;
  bool? isDefault;
  String? phoneNo;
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
  String? mainClientName;
  String? nationalAddress;
  String? specialNumber;
  String? street;
  String? district;
  String? governorate;
  dynamic mainCode;
  bool? excelflag;
  bool? isCollectTypeByInvoice;
  bool? clientAsSupplier;
  num? supplierGroups;
  dynamic email;
  dynamic facebook;
  dynamic whatsapp;
  dynamic website;
  String? latitude;
  String? longitude;
  bool? isMobile;
  bool? isClient;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  String? branchName;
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
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  clientName_Obj(
      {this.taxNo,
        this.clientCode,
        this.docNo,
        this.commercialNo,
        this.vatClient,
        this.isDefault,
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
        this.paymentType,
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
        this.email,
        this.facebook,
        this.whatsapp,
        this.website,
        this.latitude,
        this.longitude,
        this.isMobile,
        this.isClient,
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

  clientName_Obj.fromJson(Map<String, dynamic> json) {
    taxNo = json['TaxNo'];
    clientCode = json['ClientCode'];
    docNo = json['DocNo'];
    commercialNo = json['CommercialNo'];
    vatClient = json['VatClient'];
    isDefault = json['IsDefault'];
    paymentType = json['PaymentType'];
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
    email = json['Email'];
    facebook = json['Facebook'];
    whatsapp = json['Whatsapp'];
    website = json['Website'];
    latitude = json['Latitude'];
    longitude = json['Longitude'];
    isMobile = json['isMobile'];
    isClient = json['IsClient'];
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
    data['PhoneNo'] = this.phoneNo;
    data['Address'] = this.address;
    data['TBL016ID'] = this.tBL016ID;
    data['DefaultDiscPer'] = this.defaultDiscPer;
    data['TotalSales'] = this.totalSales;
    data['TotalCash'] = this.totalCash;
    data['TotalDebt'] = this.totalDebt;
    data['PaymentType'] = this.paymentType;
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
    data['Email'] = this.email;
    data['Facebook'] = this.facebook;
    data['Whatsapp'] = this.whatsapp;
    data['Website'] = this.website;
    data['Latitude'] = this.latitude;
    data['Longitude'] = this.longitude;
    data['isMobile'] = this.isMobile;
    data['IsClient'] = this.isClient;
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
  static clientName_Obj fromDefaultClientInvoiceInitModel(
      DefaultClientInvoiceInitModel model)
  {
    return clientName_Obj(
      taxNo: model.taxNo,
      clientCode: model.clientCode,
      paymentType: model.paymentType,
      docNo: model.docNo,
      commercialNo: model.commercialNo?.toString(),
      vatClient: model.vatClient,
      isDefault: model.isDefault,
      phoneNo: model.phoneNo?.toString(),
      address: model.address?.toString(),
      tBL016ID: model.tBL016ID,
      defaultDiscPer: model.defaultDiscPer,
      totalSales: model.totalSales,
      totalCash: model.totalCash,
      totalDebt: model.totalDebt,
      debt: model.debt,
      privateCoding: model.privateCoding,
      priceType: model.priceType,
      handlingCondition: model.handlingCondition,
      termSale: model.termSale,
      delegate: model.delegate,
      region: model.region,
      customerRatings: model.customerRatings,
      customerGroups: model.customerGroups,
      customerGroupName: model.customerGroupName,
      nationalID: model.nationalID,
      firstDate: model.firstDate,
      creditDays: model.creditDays,
      batchesNumber: model.batchesNumber,
      creditNotes: model.creditNotes,
      salesManId: model.salesManId,
      salesManName: model.salesManName,
      pricePolicyId: model.pricePolicyId,
      pricePolicyName: model.pricePolicyName,
      isSubClient: model.isSubClient,
      mainClientId: model.mainClientId,
      mainClientName: model.mainClientName,
      nationalAddress: model.nationalAddress?.toString(),
      specialNumber: model.specialNumber?.toString(),
      street: model.street?.toString(),
      district: model.district?.toString(),
      governorate: model.governorate?.toString(),
      mainCode: model.mainCode,
      excelflag: model.excelflag,
      isCollectTypeByInvoice: model.isCollectTypeByInvoice,
      clientAsSupplier: model.clientAsSupplier,
      supplierGroups: model.supplierGroups,
      email: model.email,
      facebook: model.facebook,
      whatsapp: model.whatsapp,
      website: model.website,
      latitude: model.latitude?.toString(),
      longitude: model.longitude?.toString(),
      isMobile: model.isMobile,
      isClient: model.isClient,
      id: model.id,
      no: model.no,
      guid: model.guid,
      nameAr: model.nameAr,
      nameEn: model.nameEn?.toString(),
      branchId: model.branchId,
      branchName: model.branchName,
      companyId: model.companyId,
      companyName: model.companyName?.toString(),
      docRefGuid: model.docRefGuid,
      isActive: model.isActive,
      createdDate: model.createdDate,
      createdBy: model.createdBy,
      isUpdated: model.isUpdated,
      lastUpdatedBy: model.lastUpdatedBy,
      lastUpdatedDate: model.lastUpdatedDate,
      updatedCount: model.updatedCount,
      isCanceled: model.isCanceled,
      cancelById: model.cancelById,
      cancelBy: model.cancelBy,
      notes: model.notes,
      cancelDate: model.cancelDate,
      modifyById: model.modifyById,
      modifyByName: model.modifyByName,
      lastModifiedDate: model.lastModifiedDate,
      modifyCount: model.modifyCount,
      updateFlag: model.updateFlag,
    );
  }

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is clientName_Obj &&
          runtimeType == other.runtimeType &&
          id == other.id;

  @override
  int get hashCode => id.hashCode;
}
