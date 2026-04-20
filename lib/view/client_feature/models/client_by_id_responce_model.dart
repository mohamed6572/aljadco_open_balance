import 'package:aljadco_open_balance/view/client_feature/models/update_client_body.dart';

import '../../../models/clients_model.dart';

class ClientResponse {
   bool? isSuccess;
   num? statusCode;
   String? message;
   ClientObj? obj;
   String? errorMessage;

  ClientResponse({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory ClientResponse.fromJson(Map<String, dynamic> json) {
    return ClientResponse(
      isSuccess: json['IsSuccess'],
      statusCode: json['StatusCode'],
      message: json['Message'],
      obj: json['Obj'] != null ? ClientObj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() => {
    "IsSuccess": isSuccess,
    "StatusCode": statusCode,
    "Message": message,
    "Obj": obj?.toJson(),
    "ErrorMessage": errorMessage,
  };
}

class ClientObj {
   subClientModel? model;
   List<dynamic>? clientSalesPerson;
   List<subClientModel>? subClients;

  ClientObj({
    this.model,
    this.clientSalesPerson,
    this.subClients,
  });

  factory ClientObj.fromJson(Map<String, dynamic> json) {
    return ClientObj(
      model: json['model'] != null ? subClientModel.fromJson(json['model']) : null,
      clientSalesPerson: json['clientsalesPerson'],
      subClients: json['subclients'] == null
          ? []
          : List<subClientModel>.from(
          json['subclients'].map((e) => subClientModel.fromJson(e))),
    );
  }

  Map<String, dynamic> toJson() => {
    "model": model?.toJson(),
    "clientsalesPerson": clientSalesPerson,
    "subclients": subClients?.map((e) => e.toJson()).toList(),
  };
}

class subClientModel {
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
   num? tbl016Id;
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
   bool? excelFlag;
  late  bool? isCollectTypeByInvoice;
   bool? clientAsSupplier;
   num? supplierGroups;
   String? supplierGuid;
   String? clientNewGuid;
   String? email;
   String? facebook;
   String? whatsapp;
   String? website;
   String? latitude;
  late  String? longitude;
   bool? isMobile;
   bool? isClient;
   String? citySubdivisionName;
   String? cityName;
   String? postalZone;
   String? countrySubentity;
   String? countryCode;
   String? buildingNumber;
   String? additionalStreetName;
   String? otherId;
   String? nat;
   String? clientsAccount;
   num? clientsAccountId;
   String? clientsAccountName;
   String? clientsAccountCode;
   String? prescriptionGlasses;
   String? rSph;
   String? lSph;
   String? rCyl;
   String? lCyl;
   num? statuesId;
   num? residentCount;
   String? paymentType;
   String? clientSalesmen;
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
   String? lastUpdatedBy;
   String? lastUpdatedDate;
   num? updatedCount;
   bool? isCanceled;
   num? cancelById;
   String? cancelBy;
   String? notes;
   String? cancelDate;
   num? modifyById;
   String? modifyByName;
   String? lastModifiedDate;
   num? modifyCount;
   String? updateFlag;

  subClientModel({
    this.taxNo,
    this.clientCode,
    this.docNo,
    this.commercialNo,
    this.vatClient,
    this.isDefault,
    this.nationalityId,
    this.title,
    this.phoneNo,
    this.address,
    this.tbl016Id,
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
    this.excelFlag,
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
    this.clientsAccountId,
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
    this.updateFlag,
  });

  factory subClientModel.fromJson(Map<String, dynamic> json) {
    return subClientModel(
      taxNo: json["TaxNo"],
      clientCode: json["ClientCode"],
      docNo: json["DocNo"],
      commercialNo: json["CommercialNo"],
      vatClient: json["VatClient"],
      isDefault: json["IsDefault"],
      nationalityId: json["NationalityId"],
      title: json["Title"],
      phoneNo: json["PhoneNo"],
      address: json["Address"],
      tbl016Id: json["TBL016ID"],
      defaultDiscPer: json["DefaultDiscPer"],
      totalSales: json["TotalSales"],
      totalCash: json["TotalCash"],
      totalDebt: json["TotalDebt"],
      debt: json["Debt"],
      privateCoding: json["privateCoding"],
      priceType: json["priceType"],
      handlingCondition: json["handlingCondition"],
      termSale: json["TermSale"],
      delegate: json["Delegate"],
      region: json["Region"],
      customerRatings: json["CustomerRatings"],
      customerGroups: json["CustomerGroups"],
      customerGroupName: json["CustomerGroupName"],
      nationalID: json["NationalID"],
      firstDate: json["FirstDate"],
      creditDays: json["CreditDays"],
      batchesNumber: json["BatchesNumber"],
      creditNotes: json["CreditNotes"],
      salesManId: json["SalesManId"],
      salesManName: json["SalesManName"],
      pricePolicyId: json["PricePolicyId"],
      pricePolicyName: json["PricePolicyName"],
      isSubClient: json["IsSubClient"],
      mainClientId: json["MainClientId"],
      mainClientName: json["MainClientName"],
      nationalAddress: json["NationalAddress"],
      specialNumber: json["SpecialNumber"],
      street: json["Street"],
      district: json["District"],
      governorate: json["Governorate"],
      mainCode: json["MainCode"],
      excelFlag: json["Excelflag"],
      isCollectTypeByInvoice: json["IsCollectTypeByInvoice"],
      clientAsSupplier: json["ClientAsSupplier"],
      supplierGroups: json["SupplierGroups"],
      supplierGuid: json["SupplierGuid"],
      clientNewGuid: json["ClientNewGuid"],
      email: json["Email"],
      facebook: json["Facebook"],
      whatsapp: json["Whatsapp"],
      website: json["Website"],
      latitude: json["Latitude"],
      longitude: json["Longitude"],
      isMobile: json["isMobile"],
      isClient: json["IsClient"],
      citySubdivisionName: json["CitySubdivisionName"],
      cityName: json["CityName"],
      postalZone: json["PostalZone"],
      countrySubentity: json["CountrySubentity"],
      countryCode: json["CountryCode"],
      buildingNumber: json["BuildingNumber"],
      additionalStreetName: json["AdditionalStreetName"],
      otherId: json["OtherId"],
      nat: json["Nat"],
      clientsAccount: json["ClientsAccount"],
      clientsAccountId: json["ClientsAccountID"],
      clientsAccountName: json["ClientsAccountName"],
      clientsAccountCode: json["ClientsAccountCode"],
      prescriptionGlasses: json["PrescriptionGlasses"],
      rSph: json["RSph"],
      lSph: json["LSph"],
      rCyl: json["RCyl"],
      lCyl: json["LCyl"],
      statuesId: json["StatuesId"],
      residentCount: json["ResidentCount"],
      paymentType: json["PaymentType"],
      clientSalesmen: json["ClientSalesmen"],
      id: json["Id"],
      no: json["No"],
      guid: json["Guid"],
      nameAr: json["NameAr"],
      nameEn: json["NameEn"],
      branchId: json["BranchId"],
      branchName: json["BranchName"],
      companyId: json["CompanyId"],
      companyName: json["CompanyName"],
      docRefGuid: json["DocRefGuid"],
      isActive: json["IsActive"],
      createdDate: json["CreatedDate"],
      createdBy: json["CreatedBy"],
      isUpdated: json["IsUpdated"],
      lastUpdatedBy: json["LastUpdatedBy"],
      lastUpdatedDate: json["LastUpdatedDate"],
      updatedCount: json["UpdatedCount"],
      isCanceled: json["IsCanceled"],
      cancelById: json["CancelById"],
      cancelBy: json["CancelBy"],
      notes: json["Notes"],
      cancelDate: json["CancelDate"],
      modifyById: json["ModifyById"],
      modifyByName: json["ModifyByName"],
      lastModifiedDate: json["LastModifiedDate"],
      modifyCount: json["ModifyCount"],
      updateFlag: json["updateFlag"],
    );
  }

  Map<String, dynamic> toJson() => {
    "TaxNo": taxNo,
    "ClientCode": clientCode,
    "DocNo": docNo,
    "CommercialNo": commercialNo,
    "VatClient": vatClient,
    "IsDefault": isDefault,
    "NationalityId": nationalityId,
    "Title": title,
    "PhoneNo": phoneNo,
    "Address": address,
    "TBL016ID": tbl016Id,
    "DefaultDiscPer": defaultDiscPer,
    "TotalSales": totalSales,
    "TotalCash": totalCash,
    "TotalDebt": totalDebt,
    "Debt": debt,
    "privateCoding": privateCoding,
    "priceType": priceType,
    "handlingCondition": handlingCondition,
    "TermSale": termSale,
    "Delegate": delegate,
    "Region": region,
    "CustomerRatings": customerRatings,
    "CustomerGroups": customerGroups,
    "CustomerGroupName": customerGroupName,
    "NationalID": nationalID,
    "FirstDate": firstDate,
    "CreditDays": creditDays,
    "BatchesNumber": batchesNumber,
    "CreditNotes": creditNotes,
    "SalesManId": salesManId,
    "SalesManName": salesManName,
    "PricePolicyId": pricePolicyId,
    "PricePolicyName": pricePolicyName,
    "IsSubClient": isSubClient,
    "MainClientId": mainClientId,
    "MainClientName": mainClientName,
    "NationalAddress": nationalAddress,
    "SpecialNumber": specialNumber,
    "Street": street,
    "District": district,
    "Governorate": governorate,
    "MainCode": mainCode,
    "Excelflag": excelFlag,
    "IsCollectTypeByInvoice": isCollectTypeByInvoice,
    "ClientAsSupplier": clientAsSupplier,
    "SupplierGroups": supplierGroups,
    "SupplierGuid": supplierGuid,
    "ClientNewGuid": clientNewGuid,
    "Email": email,
    "Facebook": facebook,
    "Whatsapp": whatsapp,
    "Website": website,
    "Latitude": latitude,
    "Longitude": longitude,
    "isMobile": isMobile,
    "IsClient": isClient,
    "CitySubdivisionName": citySubdivisionName,
    "CityName": cityName,
    "PostalZone": postalZone,
    "CountrySubentity": countrySubentity,
    "CountryCode": countryCode,
    "BuildingNumber": buildingNumber,
    "AdditionalStreetName": additionalStreetName,
    "OtherId": otherId,
    "Nat": nat,
    "ClientsAccount": clientsAccount,
    "ClientsAccountID": clientsAccountId,
    "ClientsAccountName": clientsAccountName,
    "ClientsAccountCode": clientsAccountCode,
    "PrescriptionGlasses": prescriptionGlasses,
    "RSph": rSph,
    "LSph": lSph,
    "RCyl": rCyl,
    "LCyl": lCyl,
    "StatuesId": statuesId,
    "ResidentCount": residentCount,
    "PaymentType": paymentType,
    "ClientSalesmen": clientSalesmen,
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
   UpdateClientBody toUpdateClientBody({
     List<String> sunClientBranches = const [],
}) {
     return UpdateClientBody(
       id: id,
       docNo: docNo,
       branchId: branchId,
       isMobile: isMobile,
       isClient: isClient,
       vatClient: vatClient,
       isDefault: isDefault,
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
         clientBranches: sunClientBranches,
       clientSalesmen: [],
       clientNotes: [],
     );
   }

   List<subClientModel> fromList(List<clientName_Obj> list) {
     return list.map((e) => subClientModel.fromJson(e.toJson())).toList();
   }

   subClientModel copyWith({
     String? taxNo,
     String? clientCode,
     String? docNo,
     String? commercialNo,
     bool? vatClient,
     bool? isDefault,
     num? nationalityId,
     String? title,
     String? phoneNo,
     String? address,
     num? tbl016Id,
     num? defaultDiscPer,
     num? totalSales,
     num? totalCash,
     num? totalDebt,
     num? debt,
     String? privateCoding,
     num? priceType,
     num? handlingCondition,
     num? termSale,
     num? delegate,
     num? region,
     num? customerRatings,
     num? customerGroups,
     String? customerGroupName,
     String? nationalID,
     String? firstDate,
     num? creditDays,
     num? batchesNumber,
     String? creditNotes,
     num? salesManId,
     String? salesManName,
     num? pricePolicyId,
     String? pricePolicyName,
     bool? isSubClient,
     num? mainClientId,
     String? mainClientName,
     String? nationalAddress,
     String? specialNumber,
     String? street,
     String? district,
     String? governorate,
     String? mainCode,
     bool? excelFlag,
     bool? isCollectTypeByInvoice,
     bool? clientAsSupplier,
     num? supplierGroups,
     String? supplierGuid,
     String? clientNewGuid,
     String? email,
     String? facebook,
     String? whatsapp,
     String? website,
     String? latitude,
     String? longitude,
     bool? isMobile,
     bool? isClient,
     String? citySubdivisionName,
     String? cityName,
     String? postalZone,
     String? countrySubentity,
     String? countryCode,
     String? buildingNumber,
     String? additionalStreetName,
     String? otherId,
     String? nat,
     String? clientsAccount,
     num? clientsAccountId,
     String? clientsAccountName,
     String? clientsAccountCode,
     String? prescriptionGlasses,
     String? rSph,
     String? lSph,
     String? rCyl,
     String? lCyl,
     num? statuesId,
     num? residentCount,
     String? paymentType,
     String? clientSalesmen,
     num? id,
     num? no,
     String? guid,
     String? nameAr,
     String? nameEn,
     num? branchId,
     String? branchName,
     num? companyId,
     String? companyName,
     String? docRefGuid,
     bool? isActive,
     String? createdDate,
     String? createdBy,
     bool? isUpdated,
     String? lastUpdatedBy,
     String? lastUpdatedDate,
     num? updatedCount,
     bool? isCanceled,
     num? cancelById,
     String? cancelBy,
     String? notes,
     String? cancelDate,
     num? modifyById,
     String? modifyByName,
     String? lastModifiedDate,
     num? modifyCount,
     String? updateFlag,
   }) {
     return subClientModel(
       taxNo: taxNo ?? this.taxNo,
       clientCode: clientCode ?? this.clientCode,
       docNo: docNo ?? this.docNo,
       commercialNo: commercialNo ?? this.commercialNo,
       vatClient: vatClient ?? this.vatClient,
       isDefault: isDefault ?? this.isDefault,
       nationalityId: nationalityId ?? this.nationalityId,
       title: title ?? this.title,
       phoneNo: phoneNo ?? this.phoneNo,
       address: address ?? this.address,
       tbl016Id: tbl016Id ?? this.tbl016Id,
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
       excelFlag: excelFlag ?? this.excelFlag,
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
       clientsAccountId: clientsAccountId ?? this.clientsAccountId,
       clientsAccountName: clientsAccountName ?? this.clientsAccountName,
       clientsAccountCode: clientsAccountCode ?? this.clientsAccountCode,
       prescriptionGlasses: prescriptionGlasses ?? this.prescriptionGlasses,
       rSph: rSph ?? this.rSph,
       lSph: lSph ?? this.lSph,
       rCyl: rCyl ?? this.rCyl,
       lCyl: lCyl ?? this.lCyl,
       statuesId: statuesId ?? this.statuesId,
       residentCount: residentCount ?? this.residentCount,
       paymentType: paymentType ?? this.paymentType,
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
}


