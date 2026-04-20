import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/view/client_feature/models/update_client_body.dart';

class ClientResponceModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  Obj? obj;
  dynamic errorMessage;

  ClientResponceModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ClientResponceModel.fromJson(Map<String, dynamic> json) {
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
  List<ClientPagedResult>? pagedResult;

  Obj({this.totalCount, this.pagedResult});

  Obj.fromJson(Map<String, dynamic> json) {
    totalCount = json['TotalCount'];
    if (json['PagedResult'] != null) {
      pagedResult = <ClientPagedResult>[];
      json['PagedResult'].forEach((v) {
        pagedResult!.add(new ClientPagedResult.fromJson(v));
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

class ClientPagedResult {
  String? taxNo;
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
  String? salesManName;
  num? pricePolicyId;
  String? pricePolicyName;
  bool? isSubClient;
  num? mainClientId;
  String? mainClientName;
  String? nationalAddress;
  dynamic specialNumber;
  String? street;
  String? district;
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
  dynamic latitude;
  dynamic longitude;
  bool? isMobile;
  bool? isClient;
  dynamic citySubdivisionName;
  dynamic cityName;
  dynamic postalZone;
  dynamic countrySubentity;
  dynamic countryCode;
  dynamic buildingNumber;
  dynamic additionalStreetName;
  dynamic otherId;
  dynamic nat;
  String? clientsAccount;
  num? clientsAccountID;
  String? clientsAccountName;
  String? clientsAccountCode;
  dynamic prescriptionGlasses;
  dynamic rSph;
  dynamic lSph;
  dynamic rCyl;
  dynamic lCyl;
  num? statuesId;
  dynamic paymentType;
  dynamic clientNotes;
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

  ClientPagedResult(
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
        this.paymentType,
        this.clientNotes,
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

  ClientPagedResult.fromJson(Map<String, dynamic> json) {
    taxNo = json['TaxNo'];
    clientCode = json['ClientCode'];
    docNo = json['DocNo'];
    commercialNo = json['CommercialNo'];
    vatClient = json['VatClient'];
    isDefault = json['IsDefault'];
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
    paymentType = json['PaymentType'];
    clientNotes = json['ClientNotes'];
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
    data['PaymentType'] = this.paymentType;
    data['ClientNotes'] = this.clientNotes;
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
  ClientPagedResult copyWith({
    String? taxNo,
    String? clientCode,
    String? docNo,
    String? commercialNo,
    bool? vatClient,
    bool? isDefault,
    String? phoneNo,
    String? address,
    num? tBL016ID,
    num? defaultDiscPer,
    num? totalSales,
    num? totalCash,
    num? totalDebt,
    num? debt,
    dynamic privateCoding,
    num? priceType,
    num? handlingCondition,
    num? termSale,
    num? delegate,
    num? region,
    num? customerRatings,
    num? customerGroups,
    String? customerGroupName,
    dynamic nationalID,
    String? firstDate,
    num? creditDays,
    num? batchesNumber,
    dynamic creditNotes,
    num? salesManId,
    String? salesManName,
    num? pricePolicyId,
    String? pricePolicyName,
    bool? isSubClient,
    num? mainClientId,
    String? mainClientName,
    String? nationalAddress,
    dynamic specialNumber,
    String? street,
    String? district,
    dynamic governorate,
    dynamic mainCode,
    bool? excelflag,
    bool? isCollectTypeByInvoice,
    bool? clientAsSupplier,
    num? supplierGroups,
    String? supplierGuid,
    dynamic clientNewGuid,
    dynamic email,
    dynamic facebook,
    dynamic whatsapp,
    dynamic website,
    dynamic latitude,
    dynamic longitude,
    bool? isMobile,
    bool? isClient,
    dynamic citySubdivisionName,
    dynamic cityName,
    dynamic postalZone,
    dynamic countrySubentity,
    dynamic countryCode,
    dynamic buildingNumber,
    dynamic additionalStreetName,
    dynamic otherId,
    dynamic nat,
    String? clientsAccount,
    num? clientsAccountID,
    String? clientsAccountName,
    String? clientsAccountCode,
    dynamic prescriptionGlasses,
    dynamic rSph,
    dynamic lSph,
    dynamic rCyl,
    dynamic lCyl,
    num? statuesId,
    dynamic paymentType,
    dynamic clientNotes,
    dynamic clientSalesmen,
    num? id,
    num? no,
    String? guid,
    String? nameAr,
    String? nameEn,
    num? branchId,
    String? branchName,
    num? companyId,
    dynamic companyName,
    String? docRefGuid,
    bool? isActive,
    String? createdDate,
    String? createdBy,
    bool? isUpdated,
    dynamic lastUpdatedBy,
    String? lastUpdatedDate,
    num? updatedCount,
    bool? isCanceled,
    num? cancelById,
    dynamic cancelBy,
    String? notes,
    String? cancelDate,
    dynamic modifyById,
    String? modifyByName,
    String? lastModifiedDate,
    num? modifyCount,
    dynamic updateFlag,
  }) {
    return ClientPagedResult(
      taxNo: taxNo ?? this.taxNo,
      clientCode: clientCode ?? this.clientCode,
      docNo: docNo ?? this.docNo,
      commercialNo: commercialNo ?? this.commercialNo,
      vatClient: vatClient ?? this.vatClient,
      isDefault: isDefault ?? this.isDefault,
      phoneNo: phoneNo ?? this.phoneNo,
      address: address ?? this.address,
      tBL016ID: tBL016ID ?? this.tBL016ID,
      defaultDiscPer: defaultDiscPer ?? this.defaultDiscPer,
      totalSales: totalSales ?? this.totalSales,
      totalCash: totalCash ?? this.totalCash,
      totalDebt: totalDebt ?? this.totalDebt,
      debt: debt ?? this.debt,
      privateCoding: privateCoding ?? this.privateCoding,
      priceType: priceType ?? this.priceType,
      handlingCondition: handlingCondition ?? this.handlingCondition,
      termSale: termSale ?? this.termSale,
      delegate: delegate ?? this.delegate,
      region: region ?? this.region,
      customerRatings: customerRatings ?? this.customerRatings,
      customerGroups: customerGroups ?? this.customerGroups,
      customerGroupName: customerGroupName ?? this.customerGroupName,
      nationalID: nationalID ?? this.nationalID,
      firstDate: firstDate ?? this.firstDate,
      creditDays: creditDays ?? this.creditDays,
      batchesNumber: batchesNumber ?? this.batchesNumber,
      creditNotes: creditNotes ?? this.creditNotes,
      salesManId: salesManId ?? this.salesManId,
      salesManName: salesManName ?? this.salesManName,
      pricePolicyId: pricePolicyId ?? this.pricePolicyId,
      pricePolicyName: pricePolicyName ?? this.pricePolicyName,
      isSubClient: isSubClient ?? this.isSubClient,
      mainClientId: mainClientId ?? this.mainClientId,
      mainClientName: mainClientName ?? this.mainClientName,
      nationalAddress: nationalAddress ?? this.nationalAddress,
      specialNumber: specialNumber ?? this.specialNumber,
      street: street ?? this.street,
      district: district ?? this.district,
      governorate: governorate ?? this.governorate,
      mainCode: mainCode ?? this.mainCode,
      excelflag: excelflag ?? this.excelflag,
      isCollectTypeByInvoice: isCollectTypeByInvoice ?? this.isCollectTypeByInvoice,
      clientAsSupplier: clientAsSupplier ?? this.clientAsSupplier,
      supplierGroups: supplierGroups ?? this.supplierGroups,
      supplierGuid: supplierGuid ?? this.supplierGuid,
      clientNewGuid: clientNewGuid ?? this.clientNewGuid,
      email: email ?? this.email,
      facebook: facebook ?? this.facebook,
      whatsapp: whatsapp ?? this.whatsapp,
      website: website ?? this.website,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isMobile: isMobile ?? this.isMobile,
      isClient: isClient ?? this.isClient,
      citySubdivisionName: citySubdivisionName ?? this.citySubdivisionName,
      cityName: cityName ?? this.cityName,
      postalZone: postalZone ?? this.postalZone,
      countrySubentity: countrySubentity ?? this.countrySubentity,
      countryCode: countryCode ?? this.countryCode,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      additionalStreetName: additionalStreetName ?? this.additionalStreetName,
      otherId: otherId ?? this.otherId,
      nat: nat ?? this.nat,
      clientsAccount: clientsAccount ?? this.clientsAccount,
      clientsAccountID: clientsAccountID ?? this.clientsAccountID,
      clientsAccountName: clientsAccountName ?? this.clientsAccountName,
      clientsAccountCode: clientsAccountCode ?? this.clientsAccountCode,
      prescriptionGlasses: prescriptionGlasses ?? this.prescriptionGlasses,
      rSph: rSph ?? this.rSph,
      lSph: lSph ?? this.lSph,
      rCyl: rCyl ?? this.rCyl,
      lCyl: lCyl ?? this.lCyl,
      statuesId: statuesId ?? this.statuesId,
      paymentType: paymentType ?? this.paymentType,
      clientNotes: clientNotes ?? this.clientNotes,
      clientSalesmen: clientSalesmen ?? this.clientSalesmen,
      id: id ?? this.id,
      no: no ?? this.no,
      guid: guid ?? this.guid,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      branchId: branchId ?? this.branchId,
      branchName: branchName ?? this.branchName,
      companyId: companyId ?? this.companyId,
      companyName: companyName ?? this.companyName,
      docRefGuid: docRefGuid ?? this.docRefGuid,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      createdBy: createdBy ?? this.createdBy,
      isUpdated: isUpdated ?? this.isUpdated,
      lastUpdatedBy: lastUpdatedBy ?? this.lastUpdatedBy,
      lastUpdatedDate: lastUpdatedDate ?? this.lastUpdatedDate,
      updatedCount: updatedCount ?? this.updatedCount,
      isCanceled: isCanceled ?? this.isCanceled,
      cancelById: cancelById ?? this.cancelById,
      cancelBy: cancelBy ?? this.cancelBy,
      notes: notes ?? this.notes,
      cancelDate: cancelDate ?? this.cancelDate,
      modifyById: modifyById ?? this.modifyById,
      modifyByName: modifyByName ?? this.modifyByName,
      lastModifiedDate: lastModifiedDate ?? this.lastModifiedDate,
      modifyCount: modifyCount ?? this.modifyCount,
      updateFlag: updateFlag ?? this.updateFlag,
    );
  }
  UpdateClientBody toUpdateClientBody() {
    return UpdateClientBody(
      id: id,
      docNo: docNo,
      branchId: branchId,
      isMobile: isMobile,
      isClient: isClient,
      vatClient: vatClient,
      isDefault: isDefault,
      excelflag: excelflag,
      firstDate: firstDate,
      taxNo: taxNo,
      phoneNo: phoneNo,
      nationalAddress: nationalAddress,
      address: address,
      latitude: latitude,
      longitude: longitude,
      nameEn: nameEn,
      clientCode: clientCode,
      creditDays: creditDays,
      isSubClient: isSubClient,
      batchesNumber: batchesNumber,
      defaultDiscPer: defaultDiscPer,
      clientAsSupplier: clientAsSupplier,
      customerGroupName: customerGroupName,
      nameAr: nameAr,
      isCollectTypeByInvoice: isCollectTypeByInvoice,
      customerGroups: customerGroups,
      //clientBranches: clientBranches,
      clientSalesmen: clientSalesmen
          ?.map((e) => ClientSalesmen(
        id: e.id,
        clientId: e.clientId,
        salesManId: e.salesManId,
      ))
          .toList(),
      clientNotes: clientNotes
          ?.map((e) => ClientNotes(
        id: e.id,
        nameAr: e.nameAr,
        nameEn: e.nameEn,
        branchId: e.branchId,
        code: e.code,
        notes: e.notes,
        clientId: e.clientId,
      ))
          .toList(),
    );
  }

  List<ClientPagedResult> fromList(List<clientName_Obj> list) {
    return list.map((e) => ClientPagedResult.fromJson(e.toJson())).toList();
  }

}
