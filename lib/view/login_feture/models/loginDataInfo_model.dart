
import '../../../models/branch_model.dart';

class LoginDataInfoModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
 LoginDataObj? obj;
  dynamic errorMessage;


  LoginDataInfoModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});
  factory LoginDataInfoModel.fromJson(Map<String, dynamic> json) {
    return LoginDataInfoModel(
      isSuccess: json['IsSuccess'] ?? false,
      statusCode: json['StatusCode'] ?? 0,
      message: json['Message'],
      obj: json['Obj'] != null ? LoginDataObj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'IsSuccess': isSuccess,
      'StatusCode': statusCode,
      'Message': message,
      'Obj': obj?.toJson(),
      'ErrorMessage': errorMessage,
    };
  }

  LoginDataInfoModel copyWith({
    bool? isSuccess,
    int? statusCode,
    String? message,
    LoginDataObj? obj,
    String? errorMessage,
  }) {
    return LoginDataInfoModel(
      isSuccess: isSuccess ?? this.isSuccess,
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      obj: obj ?? this.obj,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class LoginDataObj {
  final List<BranchModel> branches;
  final List<UserModel> users;
  final CompanyModel? company;

  LoginDataObj({
    required this.branches,
    required this.users,
    this.company,
  });

  factory LoginDataObj.fromJson(Map<String, dynamic> json) {
    return LoginDataObj(
      branches: (json['branches'] as List<dynamic>?)
              ?.map((e) => BranchModel.fromJson(e))
              .toList() ??
          [],
      users: (json['users'] as List<dynamic>?)
              ?.map((e) => UserModel.fromJson(e))
              .toList() ??
          [],
      company: json['company'] != null
          ? CompanyModel.fromJson(json['company'])
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'branches': branches.map((e) => e.toJson()).toList(),
      'users': users.map((e) => e.toJson()).toList(),
      'company': company?.toJson(),
    };
  }

  LoginDataObj copyWith({
    List<BranchModel>? branches,
    List<UserModel>? users,
    CompanyModel? company,
  }) {
    return LoginDataObj(
      branches: branches ?? this.branches,
      users: users ?? this.users,
      company: company ?? this.company,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

// class BranchModel {
//   final String? branchLogo;
//   final String? branchSignature;
//   final String? phoneNo;
//   final String? commercialNo;
//   final bool roundToTwoNumbers;
//   final bool roundInBuy;
//   final String? taxNo;
//   final String? roomNo;
//   final String? postalZone;
//   final String? postalBox;
//   final String? nationalAddress;
//   final String? address;
//   final int invoiceThem;
//   final int barCodeStart;
//   final int barCodeLength;
//   final int qtyStart;
//   final int qtyLength;
//   final int qtySeparator;
//   final int priceStart;
//   final int priceLength;
//   final int priceSeparator;
//   final bool transferWithPrice;
//   final bool zakatAuthority;
//   final bool isMustOpenShift;
//   final String? schemeId;
//   final String? registrationName;
//   final String? streetName;
//   final String? additionalStreetName;
//   final String? buildingNumber;
//   final String? plotIdentification;
//   final String? cityName;
//   final String? countrySubentity;
//   final String? citySubdivisionName;
//   final String? industry;
//   final int environmentMode;
//   final String? otp;
//   final bool sellingWithPricePolicy;
//   final int pricePolicyId;
//   final String? pricePolicyName;
//   final String? licenseNo;
//   final int activityType;
//   final bool saleByMinus;
//   final bool workWithRestaurants;
//   final bool workWithScaleEntry;
//   final bool workWithCoupons;
//   final bool workWithLoyaltyPoints;
//   final bool discountRate;
//   final bool separateUnit;
//   final bool separateUnitBuys;
//   final bool isDirectSale;
//   final bool wbAverageCost;
//   final bool showTrxno;
//   final bool printInvAuto;
//   final bool extractWithProject;
//   final bool integrateWithRsd;
//   final bool isGold;
//   final bool totalPriceEditSales;
//   final String? sealUrl;
//   final String? signatureUrl;
//   final bool entity;
//   final bool entityVatNo;
//   final bool wbPos;
//   final bool wbCcenter;
//   final bool approveInvoice;
//   final bool showSubmitConfirm;
//   final bool itemGroupWithBranches;
//   final bool itemWithSmallUnit;
//   final bool showGridReport;
//   final bool? averageCostInSpendStorage;
//   final bool? priceIncludeVat;
//   final bool? spendStoreCreateGl;
//   final bool? wbTransport;
//   final int reportHightSize;
//   final int reportWidthSize;
//   final int id;
//   final int no;
//   final String? guid;
//   final String? nameAr;
//   final String? nameEn;
//   final int branchId;
//   final String? branchName;
//   final int companyId;
//   final String? companyName;
//   final bool isActive;
//   final String? createdDate;
//   final String? createdBy;
//   final String? notes;
//
//   BranchModel({
//     this.branchLogo,
//     this.branchSignature,
//     this.phoneNo,
//     this.commercialNo,
//     required this.roundToTwoNumbers,
//     required this.roundInBuy,
//     this.taxNo,
//     this.roomNo,
//     this.postalZone,
//     this.postalBox,
//     this.nationalAddress,
//     this.address,
//     required this.invoiceThem,
//     required this.barCodeStart,
//     required this.barCodeLength,
//     required this.qtyStart,
//     required this.qtyLength,
//     required this.qtySeparator,
//     required this.priceStart,
//     required this.priceLength,
//     required this.priceSeparator,
//     required this.transferWithPrice,
//     required this.zakatAuthority,
//     required this.isMustOpenShift,
//     this.schemeId,
//     this.registrationName,
//     this.streetName,
//     this.additionalStreetName,
//     this.buildingNumber,
//     this.plotIdentification,
//     this.cityName,
//     this.countrySubentity,
//     this.citySubdivisionName,
//     this.industry,
//     required this.environmentMode,
//     this.otp,
//     required this.sellingWithPricePolicy,
//     required this.pricePolicyId,
//     this.pricePolicyName,
//     this.licenseNo,
//     required this.activityType,
//     required this.saleByMinus,
//     required this.workWithRestaurants,
//     required this.workWithScaleEntry,
//     required this.workWithCoupons,
//     required this.workWithLoyaltyPoints,
//     required this.discountRate,
//     required this.separateUnit,
//     required this.separateUnitBuys,
//     required this.isDirectSale,
//     required this.wbAverageCost,
//     required this.showTrxno,
//     required this.printInvAuto,
//     required this.extractWithProject,
//     required this.integrateWithRsd,
//     required this.isGold,
//     required this.totalPriceEditSales,
//     this.sealUrl,
//     this.signatureUrl,
//     required this.entity,
//     required this.entityVatNo,
//     required this.wbPos,
//     required this.wbCcenter,
//     required this.approveInvoice,
//     required this.showSubmitConfirm,
//     required this.itemGroupWithBranches,
//     required this.itemWithSmallUnit,
//     required this.showGridReport,
//     this.averageCostInSpendStorage,
//     this.priceIncludeVat,
//     this.spendStoreCreateGl,
//     this.wbTransport,
//     required this.reportHightSize,
//     required this.reportWidthSize,
//     required this.id,
//     required this.no,
//     this.guid,
//     this.nameAr,
//     this.nameEn,
//     required this.branchId,
//     this.branchName,
//     required this.companyId,
//     this.companyName,
//     required this.isActive,
//     this.createdDate,
//     this.createdBy,
//     this.notes,
//   });
//
//   factory BranchModel.fromJson(Map<String, dynamic> json) {
//     return BranchModel(
//       branchLogo: json['BranchLogo'],
//       branchSignature: json['BranchSignature'],
//       phoneNo: json['PhoneNo'],
//       commercialNo: json['CommercialNo'],
//       roundToTwoNumbers: json['RoundToTwoNumbers'] ?? false,
//       roundInBuy: json['RoundInBuy'] ?? false,
//       taxNo: json['TaxNo'],
//       roomNo: json['RoomNo'],
//       postalZone: json['PostalZone'],
//       postalBox: json['PostalBox'],
//       nationalAddress: json['NationalAddress'],
//       address: json['Address'],
//       invoiceThem: json['InvoiceThem'] ?? 0,
//       barCodeStart: json['BarCodeStart'] ?? 0,
//       barCodeLength: json['BarCodeLength'] ?? 0,
//       qtyStart: json['QtyStart'] ?? 0,
//       qtyLength: json['QtyLength'] ?? 0,
//       qtySeparator: json['QtySeparator'] ?? 0,
//       priceStart: json['PriceStart'] ?? 0,
//       priceLength: json['PriceLength'] ?? 0,
//       priceSeparator: json['PriceSeparator'] ?? 0,
//       transferWithPrice: json['TransferWithPrice'] ?? false,
//       zakatAuthority: json['ZakatAuthority'] ?? false,
//       isMustOpenShift: json['IsMustOpenShift'] ?? false,
//       schemeId: json['SchemeId'],
//       registrationName: json['RegistrationName'],
//       streetName: json['StreetName'],
//       additionalStreetName: json['AdditionalStreetName'],
//       buildingNumber: json['BuildingNumber'],
//       plotIdentification: json['PlotIdentification'],
//       cityName: json['CityName'],
//       countrySubentity: json['CountrySubentity'],
//       citySubdivisionName: json['CitySubdivisionName'],
//       industry: json['Industry'],
//       environmentMode: json['EnvironmentMode'] ?? 0,
//       otp: json['OTP'],
//       sellingWithPricePolicy: json['SellingWithPricePolicy'] ?? false,
//       pricePolicyId: json['PricePolicyId'] ?? 0,
//       pricePolicyName: json['PricePolicyName'],
//       licenseNo: json['LicenseNo'],
//       activityType: json['ActivityType'] ?? 0,
//       saleByMinus: json['SaleByMinus'] ?? false,
//       workWithRestaurants: json['WorkWithRestaurants'] ?? false,
//       workWithScaleEntry: json['WorkWithScaleEntry'] ?? false,
//       workWithCoupons: json['WorkWithCoupons'] ?? false,
//       workWithLoyaltyPoints: json['WorkWithLoyaltyPoints'] ?? false,
//       discountRate: json['DiscountRate'] ?? false,
//       separateUnit: json['SeparateUnit'] ?? false,
//       separateUnitBuys: json['SeparateUnitBuys'] ?? false,
//       isDirectSale: json['IsDirectSale'] ?? false,
//       wbAverageCost: json['WBAverageCost'] ?? false,
//       showTrxno: json['ShowTrxno'] ?? false,
//       printInvAuto: json['PrintInvAuto'] ?? false,
//       extractWithProject: json['ExtractWithProject'] ?? false,
//       integrateWithRsd: json['IntegrateWithRsd'] ?? false,
//       isGold: json['IsGold'] ?? false,
//       totalPriceEditSales: json['TotalPriceEditSales'] ?? false,
//       sealUrl: json['SealUrl'],
//       signatureUrl: json['SignatureUrl'],
//       entity: json['Entity'] ?? false,
//       entityVatNo: json['EntityVatNo'] ?? false,
//       wbPos: json['WbPos'] ?? false,
//       wbCcenter: json['WbCcenter'] ?? false,
//       approveInvoice: json['ApproveInvoice'] ?? false,
//       showSubmitConfirm: json['ShowSubmitConfirm'] ?? false,
//       itemGroupWithBranches: json['ItemGroupWithBranches'] ?? false,
//       itemWithSmallUnit: json['ItemWithSmallUnit'] ?? false,
//       showGridReport: json['ShowGridReport'] ?? false,
//       averageCostInSpendStorage: json['AverageCostInSpendStorage'],
//       priceIncludeVat: json['PriceIncludeVat'],
//       spendStoreCreateGl: json['SpendStoreCreateGl'],
//       wbTransport: json['WbTransport'],
//       reportHightSize: (json['ReportHightSize'] ?? 0).toInt(),
//       reportWidthSize: (json['ReportWidthSize'] ?? 0).toInt(),
//       id: json['Id'] ?? 0,
//       no: json['No'] ?? 0,
//       guid: json['Guid'],
//       nameAr: json['NameAr'],
//       nameEn: json['NameEn'],
//       branchId: json['BranchId'] ?? 0,
//       branchName: json['BranchName'],
//       companyId: json['CompanyId'] ?? 0,
//       companyName: json['CompanyName'],
//       isActive: json['IsActive'] ?? false,
//       createdDate: json['CreatedDate'],
//       createdBy: json['CreatedBy'],
//       notes: json['Notes'],
//     );
//   }
//
//   Map<String, dynamic> toJson() {
//     return {
//       'BranchLogo': branchLogo,
//       'BranchSignature': branchSignature,
//       'PhoneNo': phoneNo,
//       'CommercialNo': commercialNo,
//       'RoundToTwoNumbers': roundToTwoNumbers,
//       'RoundInBuy': roundInBuy,
//       'TaxNo': taxNo,
//       'RoomNo': roomNo,
//       'PostalZone': postalZone,
//       'PostalBox': postalBox,
//       'NationalAddress': nationalAddress,
//       'Address': address,
//       'InvoiceThem': invoiceThem,
//       'BarCodeStart': barCodeStart,
//       'BarCodeLength': barCodeLength,
//       'QtyStart': qtyStart,
//       'QtyLength': qtyLength,
//       'QtySeparator': qtySeparator,
//       'PriceStart': priceStart,
//       'PriceLength': priceLength,
//       'PriceSeparator': priceSeparator,
//       'TransferWithPrice': transferWithPrice,
//       'ZakatAuthority': zakatAuthority,
//       'IsMustOpenShift': isMustOpenShift,
//       'SchemeId': schemeId,
//       'RegistrationName': registrationName,
//       'StreetName': streetName,
//       'AdditionalStreetName': additionalStreetName,
//       'BuildingNumber': buildingNumber,
//       'PlotIdentification': plotIdentification,
//       'CityName': cityName,
//       'CountrySubentity': countrySubentity,
//       'CitySubdivisionName': citySubdivisionName,
//       'Industry': industry,
//       'EnvironmentMode': environmentMode,
//       'OTP': otp,
//       'SellingWithPricePolicy': sellingWithPricePolicy,
//       'PricePolicyId': pricePolicyId,
//       'PricePolicyName': pricePolicyName,
//       'LicenseNo': licenseNo,
//       'ActivityType': activityType,
//       'SaleByMinus': saleByMinus,
//       'WorkWithRestaurants': workWithRestaurants,
//       'WorkWithScaleEntry': workWithScaleEntry,
//       'WorkWithCoupons': workWithCoupons,
//       'WorkWithLoyaltyPoints': workWithLoyaltyPoints,
//       'DiscountRate': discountRate,
//       'SeparateUnit': separateUnit,
//       'SeparateUnitBuys': separateUnitBuys,
//       'IsDirectSale': isDirectSale,
//       'WBAverageCost': wbAverageCost,
//       'ShowTrxno': showTrxno,
//       'PrintInvAuto': printInvAuto,
//       'ExtractWithProject': extractWithProject,
//       'IntegrateWithRsd': integrateWithRsd,
//       'IsGold': isGold,
//       'TotalPriceEditSales': totalPriceEditSales,
//       'SealUrl': sealUrl,
//       'SignatureUrl': signatureUrl,
//       'Entity': entity,
//       'EntityVatNo': entityVatNo,
//       'WbPos': wbPos,
//       'WbCcenter': wbCcenter,
//       'ApproveInvoice': approveInvoice,
//       'ShowSubmitConfirm': showSubmitConfirm,
//       'ItemGroupWithBranches': itemGroupWithBranches,
//       'ItemWithSmallUnit': itemWithSmallUnit,
//       'ShowGridReport': showGridReport,
//       'AverageCostInSpendStorage': averageCostInSpendStorage,
//       'PriceIncludeVat': priceIncludeVat,
//       'SpendStoreCreateGl': spendStoreCreateGl,
//       'WbTransport': wbTransport,
//       'ReportHightSize': reportHightSize,
//       'ReportWidthSize': reportWidthSize,
//       'Id': id,
//       'No': no,
//       'Guid': guid,
//       'NameAr': nameAr,
//       'NameEn': nameEn,
//       'BranchId': branchId,
//       'BranchName': branchName,
//       'CompanyId': companyId,
//       'CompanyName': companyName,
//       'IsActive': isActive,
//       'CreatedDate': createdDate,
//       'CreatedBy': createdBy,
//       'Notes': notes,
//     };
//   }
//
//   BranchModel copyWith({
//     String? branchLogo,
//     String? branchSignature,
//     String? phoneNo,
//     String? commercialNo,
//     bool? roundToTwoNumbers,
//     bool? roundInBuy,
//     String? taxNo,
//     String? roomNo,
//     String? postalZone,
//     String? postalBox,
//     String? nationalAddress,
//     String? address,
//     int? invoiceThem,
//     int? barCodeStart,
//     int? barCodeLength,
//     int? qtyStart,
//     int? qtyLength,
//     int? qtySeparator,
//     int? priceStart,
//     int? priceLength,
//     int? priceSeparator,
//     bool? transferWithPrice,
//     bool? zakatAuthority,
//     bool? isMustOpenShift,
//     String? schemeId,
//     String? registrationName,
//     String? streetName,
//     String? additionalStreetName,
//     String? buildingNumber,
//     String? plotIdentification,
//     String? cityName,
//     String? countrySubentity,
//     String? citySubdivisionName,
//     String? industry,
//     int? environmentMode,
//     String? otp,
//     bool? sellingWithPricePolicy,
//     int? pricePolicyId,
//     String? pricePolicyName,
//     String? licenseNo,
//     int? activityType,
//     bool? saleByMinus,
//     bool? workWithRestaurants,
//     bool? workWithScaleEntry,
//     bool? workWithCoupons,
//     bool? workWithLoyaltyPoints,
//     bool? discountRate,
//     bool? separateUnit,
//     bool? separateUnitBuys,
//     bool? isDirectSale,
//     bool? wbAverageCost,
//     bool? showTrxno,
//     bool? printInvAuto,
//     bool? extractWithProject,
//     bool? integrateWithRsd,
//     bool? isGold,
//     bool? totalPriceEditSales,
//     String? sealUrl,
//     String? signatureUrl,
//     bool? entity,
//     bool? entityVatNo,
//     bool? wbPos,
//     bool? wbCcenter,
//     bool? approveInvoice,
//     bool? showSubmitConfirm,
//     bool? itemGroupWithBranches,
//     bool? itemWithSmallUnit,
//     bool? showGridReport,
//     bool? averageCostInSpendStorage,
//     bool? priceIncludeVat,
//     bool? spendStoreCreateGl,
//     bool? wbTransport,
//     int? reportHightSize,
//     int? reportWidthSize,
//     int? id,
//     int? no,
//     String? guid,
//     String? nameAr,
//     String? nameEn,
//     int? branchId,
//     String? branchName,
//     int? companyId,
//     String? companyName,
//     bool? isActive,
//     String? createdDate,
//     String? createdBy,
//     String? notes,
//   }) {
//     return BranchModel(
//       branchLogo: branchLogo ?? this.branchLogo,
//       branchSignature: branchSignature ?? this.branchSignature,
//       phoneNo: phoneNo ?? this.phoneNo,
//       commercialNo: commercialNo ?? this.commercialNo,
//       roundToTwoNumbers: roundToTwoNumbers ?? this.roundToTwoNumbers,
//       roundInBuy: roundInBuy ?? this.roundInBuy,
//       taxNo: taxNo ?? this.taxNo,
//       roomNo: roomNo ?? this.roomNo,
//       postalZone: postalZone ?? this.postalZone,
//       postalBox: postalBox ?? this.postalBox,
//       nationalAddress: nationalAddress ?? this.nationalAddress,
//       address: address ?? this.address,
//       invoiceThem: invoiceThem ?? this.invoiceThem,
//       barCodeStart: barCodeStart ?? this.barCodeStart,
//       barCodeLength: barCodeLength ?? this.barCodeLength,
//       qtyStart: qtyStart ?? this.qtyStart,
//       qtyLength: qtyLength ?? this.qtyLength,
//       qtySeparator: qtySeparator ?? this.qtySeparator,
//       priceStart: priceStart ?? this.priceStart,
//       priceLength: priceLength ?? this.priceLength,
//       priceSeparator: priceSeparator ?? this.priceSeparator,
//       transferWithPrice: transferWithPrice ?? this.transferWithPrice,
//       zakatAuthority: zakatAuthority ?? this.zakatAuthority,
//       isMustOpenShift: isMustOpenShift ?? this.isMustOpenShift,
//       schemeId: schemeId ?? this.schemeId,
//       registrationName: registrationName ?? this.registrationName,
//       streetName: streetName ?? this.streetName,
//       additionalStreetName: additionalStreetName ?? this.additionalStreetName,
//       buildingNumber: buildingNumber ?? this.buildingNumber,
//       plotIdentification: plotIdentification ?? this.plotIdentification,
//       cityName: cityName ?? this.cityName,
//       countrySubentity: countrySubentity ?? this.countrySubentity,
//       citySubdivisionName: citySubdivisionName ?? this.citySubdivisionName,
//       industry: industry ?? this.industry,
//       environmentMode: environmentMode ?? this.environmentMode,
//       otp: otp ?? this.otp,
//       sellingWithPricePolicy:
//           sellingWithPricePolicy ?? this.sellingWithPricePolicy,
//       pricePolicyId: pricePolicyId ?? this.pricePolicyId,
//       pricePolicyName: pricePolicyName ?? this.pricePolicyName,
//       licenseNo: licenseNo ?? this.licenseNo,
//       activityType: activityType ?? this.activityType,
//       saleByMinus: saleByMinus ?? this.saleByMinus,
//       workWithRestaurants: workWithRestaurants ?? this.workWithRestaurants,
//       workWithScaleEntry: workWithScaleEntry ?? this.workWithScaleEntry,
//       workWithCoupons: workWithCoupons ?? this.workWithCoupons,
//       workWithLoyaltyPoints:
//           workWithLoyaltyPoints ?? this.workWithLoyaltyPoints,
//       discountRate: discountRate ?? this.discountRate,
//       separateUnit: separateUnit ?? this.separateUnit,
//       separateUnitBuys: separateUnitBuys ?? this.separateUnitBuys,
//       isDirectSale: isDirectSale ?? this.isDirectSale,
//       wbAverageCost: wbAverageCost ?? this.wbAverageCost,
//       showTrxno: showTrxno ?? this.showTrxno,
//       printInvAuto: printInvAuto ?? this.printInvAuto,
//       extractWithProject: extractWithProject ?? this.extractWithProject,
//       integrateWithRsd: integrateWithRsd ?? this.integrateWithRsd,
//       isGold: isGold ?? this.isGold,
//       totalPriceEditSales: totalPriceEditSales ?? this.totalPriceEditSales,
//       sealUrl: sealUrl ?? this.sealUrl,
//       signatureUrl: signatureUrl ?? this.signatureUrl,
//       entity: entity ?? this.entity,
//       entityVatNo: entityVatNo ?? this.entityVatNo,
//       wbPos: wbPos ?? this.wbPos,
//       wbCcenter: wbCcenter ?? this.wbCcenter,
//       approveInvoice: approveInvoice ?? this.approveInvoice,
//       showSubmitConfirm: showSubmitConfirm ?? this.showSubmitConfirm,
//       itemGroupWithBranches:
//           itemGroupWithBranches ?? this.itemGroupWithBranches,
//       itemWithSmallUnit: itemWithSmallUnit ?? this.itemWithSmallUnit,
//       showGridReport: showGridReport ?? this.showGridReport,
//       averageCostInSpendStorage:
//           averageCostInSpendStorage ?? this.averageCostInSpendStorage,
//       priceIncludeVat: priceIncludeVat ?? this.priceIncludeVat,
//       spendStoreCreateGl: spendStoreCreateGl ?? this.spendStoreCreateGl,
//       wbTransport: wbTransport ?? this.wbTransport,
//       reportHightSize: reportHightSize ?? this.reportHightSize,
//       reportWidthSize: reportWidthSize ?? this.reportWidthSize,
//       id: id ?? this.id,
//       no: no ?? this.no,
//       guid: guid ?? this.guid,
//       nameAr: nameAr ?? this.nameAr,
//       nameEn: nameEn ?? this.nameEn,
//       branchId: branchId ?? this.branchId,
//       branchName: branchName ?? this.branchName,
//       companyId: companyId ?? this.companyId,
//       companyName: companyName ?? this.companyName,
//       isActive: isActive ?? this.isActive,
//       createdDate: createdDate ?? this.createdDate,
//       createdBy: createdBy ?? this.createdBy,
//       notes: notes ?? this.notes,
//     );
//   }
// }

// ─────────────────────────────────────────────────────────────────────────────

class UserModel {
  final int roleId;
  final String? roleName;
  final int roleGroupId;
  final String? roleGroupName;
  final bool allowToGiveDiscount;
  final bool allowToChangePrice;
  final bool active;
  final int employeeId;
  final List<BranchObj> branches;
  final String? accessToken;
  final int companyId;
  final int pricePolicyId;
  final String? pricePolicyName;
  final int? defaultClientGroupId;
  final String? defaultClientGroupName;
  final String? id;
  final String? userName;
  final String? normalizedUserName;
  final String? email;
  final String? normalizedEmail;
  final bool emailConfirmed;
  final String? passwordHash;
  final String? concurrencyStamp;
  final String? phoneNumber;
  final bool phoneNumberConfirmed;
  final bool twoFactorEnabled;
  final String? lockoutEnd;
  final bool lockoutEnabled;
  final int accessFailedCount;

  UserModel({
    required this.roleId,
    this.roleName,
    required this.roleGroupId,
    this.roleGroupName,
    required this.allowToGiveDiscount,
    required this.allowToChangePrice,
    required this.active,
    required this.employeeId,
    required this.branches,
    this.accessToken,
    required this.companyId,
    required this.pricePolicyId,
    this.pricePolicyName,
    this.defaultClientGroupId,
    this.defaultClientGroupName,
    this.id,
    this.userName,
    this.normalizedUserName,
    this.email,
    this.normalizedEmail,
    required this.emailConfirmed,
    this.passwordHash,
    this.concurrencyStamp,
    this.phoneNumber,
    required this.phoneNumberConfirmed,
    required this.twoFactorEnabled,
    this.lockoutEnd,
    required this.lockoutEnabled,
    required this.accessFailedCount,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      roleId: json['RoleId'] ?? 0,
      roleName: json['RoleName'],
      roleGroupId: json['RoleGroupId'] ?? 0,
      roleGroupName: json['RoleGroupName'],
      allowToGiveDiscount: json['AllowToGiveDiscount'] ?? false,
      allowToChangePrice: json['AllowToChangePrice'] ?? false,
      active: json['Active'] ?? false,
      employeeId: json['EmployeeId'] ?? 0,
      branches: (json['Branches'] as List<dynamic>?)
              ?.map((e) => BranchObj.fromJson(e))
              .toList() ??
          [],
      accessToken: json['AccessToken'],
      companyId: json['CompanyId'] ?? 0,
      pricePolicyId: json['PricePolicyId'] ?? 0,
      pricePolicyName: json['PricePolicyName'],
      defaultClientGroupId: json['DefaultClientGroupId'],
      defaultClientGroupName: json['DefaultClientGroupName'],
      id: json['Id'],
      userName: json['UserName'],
      normalizedUserName: json['NormalizedUserName'],
      email: json['Email'],
      normalizedEmail: json['NormalizedEmail'],
      emailConfirmed: json['EmailConfirmed'] ?? false,
      passwordHash: json['PasswordHash'],
      concurrencyStamp: json['ConcurrencyStamp'],
      phoneNumber: json['PhoneNumber'],
      phoneNumberConfirmed: json['PhoneNumberConfirmed'] ?? false,
      twoFactorEnabled: json['TwoFactorEnabled'] ?? false,
      lockoutEnd: json['LockoutEnd'],
      lockoutEnabled: json['LockoutEnabled'] ?? false,
      accessFailedCount: json['AccessFailedCount'] ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'RoleId': roleId,
      'RoleName': roleName,
      'RoleGroupId': roleGroupId,
      'RoleGroupName': roleGroupName,
      'AllowToGiveDiscount': allowToGiveDiscount,
      'AllowToChangePrice': allowToChangePrice,
      'Active': active,
      'EmployeeId': employeeId,
      'Branches': branches.map((e) => e.toJson()).toList(),
      'AccessToken': accessToken,
      'CompanyId': companyId,
      'PricePolicyId': pricePolicyId,
      'PricePolicyName': pricePolicyName,
      'DefaultClientGroupId': defaultClientGroupId,
      'DefaultClientGroupName': defaultClientGroupName,
      'Id': id,
      'UserName': userName,
      'NormalizedUserName': normalizedUserName,
      'Email': email,
      'NormalizedEmail': normalizedEmail,
      'EmailConfirmed': emailConfirmed,
      'PasswordHash': passwordHash,
      'ConcurrencyStamp': concurrencyStamp,
      'PhoneNumber': phoneNumber,
      'PhoneNumberConfirmed': phoneNumberConfirmed,
      'TwoFactorEnabled': twoFactorEnabled,
      'LockoutEnd': lockoutEnd,
      'LockoutEnabled': lockoutEnabled,
      'AccessFailedCount': accessFailedCount,
    };
  }

  UserModel copyWith({
    int? roleId,
    String? roleName,
    int? roleGroupId,
    String? roleGroupName,
    bool? allowToGiveDiscount,
    bool? allowToChangePrice,
    bool? active,
    int? employeeId,
    List<BranchObj>? branches,
    String? accessToken,
    int? companyId,
    int? pricePolicyId,
    String? pricePolicyName,
    int? defaultClientGroupId,
    String? defaultClientGroupName,
    String? id,
    String? userName,
    String? normalizedUserName,
    String? email,
    String? normalizedEmail,
    bool? emailConfirmed,
    String? passwordHash,
    String? concurrencyStamp,
    String? phoneNumber,
    bool? phoneNumberConfirmed,
    bool? twoFactorEnabled,
    String? lockoutEnd,
    bool? lockoutEnabled,
    int? accessFailedCount,
  }) {
    return UserModel(
      roleId: roleId ?? this.roleId,
      roleName: roleName ?? this.roleName,
      roleGroupId: roleGroupId ?? this.roleGroupId,
      roleGroupName: roleGroupName ?? this.roleGroupName,
      allowToGiveDiscount: allowToGiveDiscount ?? this.allowToGiveDiscount,
      allowToChangePrice: allowToChangePrice ?? this.allowToChangePrice,
      active: active ?? this.active,
      employeeId: employeeId ?? this.employeeId,
      branches: branches ?? this.branches,
      accessToken: accessToken ?? this.accessToken,
      companyId: companyId ?? this.companyId,
      pricePolicyId: pricePolicyId ?? this.pricePolicyId,
      pricePolicyName: pricePolicyName ?? this.pricePolicyName,
      defaultClientGroupId: defaultClientGroupId ?? this.defaultClientGroupId,
      defaultClientGroupName:
          defaultClientGroupName ?? this.defaultClientGroupName,
      id: id ?? this.id,
      userName: userName ?? this.userName,
      normalizedUserName: normalizedUserName ?? this.normalizedUserName,
      email: email ?? this.email,
      normalizedEmail: normalizedEmail ?? this.normalizedEmail,
      emailConfirmed: emailConfirmed ?? this.emailConfirmed,
      passwordHash: passwordHash ?? this.passwordHash,
      concurrencyStamp: concurrencyStamp ?? this.concurrencyStamp,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      phoneNumberConfirmed: phoneNumberConfirmed ?? this.phoneNumberConfirmed,
      twoFactorEnabled: twoFactorEnabled ?? this.twoFactorEnabled,
      lockoutEnd: lockoutEnd ?? this.lockoutEnd,
      lockoutEnabled: lockoutEnabled ?? this.lockoutEnabled,
      accessFailedCount: accessFailedCount ?? this.accessFailedCount,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class UserBranchModel {
  final int userBranchId;
  final String? userBranchName;
  final String? userId;
  final int id;
  final int no;
  final String? guid;
  final String? nameAr;
  final String? nameEn;
  final int branchId;
  final String? branchName;
  final int companyId;
  final String? companyName;
  final bool isActive;
  final String? createdDate;
  final String? createdBy;

  UserBranchModel({
    required this.userBranchId,
    this.userBranchName,
    this.userId,
    required this.id,
    required this.no,
    this.guid,
    this.nameAr,
    this.nameEn,
    required this.branchId,
    this.branchName,
    required this.companyId,
    this.companyName,
    required this.isActive,
    this.createdDate,
    this.createdBy,
  });

  factory UserBranchModel.fromJson(Map<String, dynamic> json) {
    return UserBranchModel(
      userBranchId: json['UserBranchId'] ?? 0,
      userBranchName: json['UserBranchName'],
      userId: json['UserId'],
      id: json['Id'] ?? 0,
      no: json['No'] ?? 0,
      guid: json['Guid'],
      nameAr: json['NameAr'],
      nameEn: json['NameEn'],
      branchId: json['BranchId'] ?? 0,
      branchName: json['BranchName'],
      companyId: json['CompanyId'] ?? 0,
      companyName: json['CompanyName'],
      isActive: json['IsActive'] ?? false,
      createdDate: json['CreatedDate'],
      createdBy: json['CreatedBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'UserBranchId': userBranchId,
      'UserBranchName': userBranchName,
      'UserId': userId,
      'Id': id,
      'No': no,
      'Guid': guid,
      'NameAr': nameAr,
      'NameEn': nameEn,
      'BranchId': branchId,
      'BranchName': branchName,
      'CompanyId': companyId,
      'CompanyName': companyName,
      'IsActive': isActive,
      'CreatedDate': createdDate,
      'CreatedBy': createdBy,
    };
  }

  UserBranchModel copyWith({
    int? userBranchId,
    String? userBranchName,
    String? userId,
    int? id,
    int? no,
    String? guid,
    String? nameAr,
    String? nameEn,
    int? branchId,
    String? branchName,
    int? companyId,
    String? companyName,
    bool? isActive,
    String? createdDate,
    String? createdBy,
  }) {
    return UserBranchModel(
      userBranchId: userBranchId ?? this.userBranchId,
      userBranchName: userBranchName ?? this.userBranchName,
      userId: userId ?? this.userId,
      id: id ?? this.id,
      no: no ?? this.no,
      guid: guid ?? this.guid,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      branchId: branchId ?? this.branchId,
      branchName: branchName ?? this.branchName,
      companyId: companyId ?? this.companyId,
      companyName: companyName ?? this.companyName,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}

// ─────────────────────────────────────────────────────────────────────────────

class CompanyModel {
  final String? taxNo;
  final String? commercialNo;
  final String? bankAccountNo;
  final String? companyAddreess;
  final int vatType;
  final String? streetName;
  final String? citySubdivisionName;
  final String? cityName;
  final bool storeCompany;
  final String? postalZone;
  final String? countrySubentity;
  final String? countryCode;
  final String? buildingNumber;
  final String? additionalStreetName;
  final String? registrationName;
  final String? otherId;
  final double vatPer;
  final int databaseNo;
  final bool isTaxIncluded;
  final int returnSaleNo;
  final int settingSaleNo;
  final int settingBuyNo;
  final String? passwordSecret;
  final String? zatcaUserName;
  final String? zatcaUserPassword;
  final String? zatcaCertUid;
  final bool wbPermission;
  final String? imagePath;
  final String? image;
  final int id;
  final int no;
  final String? guid;
  final String? nameAr;
  final String? nameEn;
  final int branchId;
  final String? branchName;
  final int companyId;
  final String? companyName;
  final bool isActive;
  final String? createdDate;
  final String? createdBy;

  CompanyModel({
    this.taxNo,
    this.commercialNo,
    this.bankAccountNo,
    this.companyAddreess,
    required this.vatType,
    this.streetName,
    this.citySubdivisionName,
    this.cityName,
    required this.storeCompany,
    this.postalZone,
    this.countrySubentity,
    this.countryCode,
    this.buildingNumber,
    this.additionalStreetName,
    this.registrationName,
    this.otherId,
    required this.vatPer,
    required this.databaseNo,
    required this.isTaxIncluded,
    required this.returnSaleNo,
    required this.settingSaleNo,
    required this.settingBuyNo,
    this.passwordSecret,
    this.zatcaUserName,
    this.zatcaUserPassword,
    this.zatcaCertUid,
    required this.wbPermission,
    this.imagePath,
    this.image,
    required this.id,
    required this.no,
    this.guid,
    this.nameAr,
    this.nameEn,
    required this.branchId,
    this.branchName,
    required this.companyId,
    this.companyName,
    required this.isActive,
    this.createdDate,
    this.createdBy,
  });

  factory CompanyModel.fromJson(Map<String, dynamic> json) {
    return CompanyModel(
      taxNo: json['TaxNo'],
      commercialNo: json['CommercialNo'],
      bankAccountNo: json['BankAccountNo'],
      companyAddreess: json['CompanyAddreess'],
      vatType: json['VatType'] ?? 0,
      streetName: json['StreetName'],
      citySubdivisionName: json['CitySubdivisionName'],
      cityName: json['CityName'],
      storeCompany: json['StoreCompany'] ?? false,
      postalZone: json['PostalZone'],
      countrySubentity: json['CountrySubentity'],
      countryCode: json['CountryCode'],
      buildingNumber: json['BuildingNumber'],
      additionalStreetName: json['AdditionalStreetName'],
      registrationName: json['RegistrationName'],
      otherId: json['OtherId'],
      vatPer: (json['VatPer'] ?? 0).toDouble(),
      databaseNo: json['DatabaseNo'] ?? 0,
      isTaxIncluded: json['IsTaxIncluded'] ?? false,
      returnSaleNo: json['ReturnSaleNo'] ?? 0,
      settingSaleNo: json['SettingSaleNo'] ?? 0,
      settingBuyNo: json['SettingBuyNo'] ?? 0,
      passwordSecret: json['PasswordSecret'],
      zatcaUserName: json['ZatcaUserName'],
      zatcaUserPassword: json['ZatcaUserPassword'],
      zatcaCertUid: json['ZatcaCertUid'],
      wbPermission: json['WbPermission'] ?? false,
      imagePath: json['ImagePath'],
      image: json['Image'],
      id: json['Id'] ?? 0,
      no: json['No'] ?? 0,
      guid: json['Guid'],
      nameAr: json['NameAr'],
      nameEn: json['NameEn'],
      branchId: json['BranchId'] ?? 0,
      branchName: json['BranchName'],
      companyId: json['CompanyId'] ?? 0,
      companyName: json['CompanyName'],
      isActive: json['IsActive'] ?? false,
      createdDate: json['CreatedDate'],
      createdBy: json['CreatedBy'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'TaxNo': taxNo,
      'CommercialNo': commercialNo,
      'BankAccountNo': bankAccountNo,
      'CompanyAddreess': companyAddreess,
      'VatType': vatType,
      'StreetName': streetName,
      'CitySubdivisionName': citySubdivisionName,
      'CityName': cityName,
      'StoreCompany': storeCompany,
      'PostalZone': postalZone,
      'CountrySubentity': countrySubentity,
      'CountryCode': countryCode,
      'BuildingNumber': buildingNumber,
      'AdditionalStreetName': additionalStreetName,
      'RegistrationName': registrationName,
      'OtherId': otherId,
      'VatPer': vatPer,
      'DatabaseNo': databaseNo,
      'IsTaxIncluded': isTaxIncluded,
      'ReturnSaleNo': returnSaleNo,
      'SettingSaleNo': settingSaleNo,
      'SettingBuyNo': settingBuyNo,
      'PasswordSecret': passwordSecret,
      'ZatcaUserName': zatcaUserName,
      'ZatcaUserPassword': zatcaUserPassword,
      'ZatcaCertUid': zatcaCertUid,
      'WbPermission': wbPermission,
      'ImagePath': imagePath,
      'Image': image,
      'Id': id,
      'No': no,
      'Guid': guid,
      'NameAr': nameAr,
      'NameEn': nameEn,
      'BranchId': branchId,
      'BranchName': branchName,
      'CompanyId': companyId,
      'CompanyName': companyName,
      'IsActive': isActive,
      'CreatedDate': createdDate,
      'CreatedBy': createdBy,
    };
  }

  CompanyModel copyWith({
    String? taxNo,
    String? commercialNo,
    String? bankAccountNo,
    String? companyAddreess,
    int? vatType,
    String? streetName,
    String? citySubdivisionName,
    String? cityName,
    bool? storeCompany,
    String? postalZone,
    String? countrySubentity,
    String? countryCode,
    String? buildingNumber,
    String? additionalStreetName,
    String? registrationName,
    String? otherId,
    double? vatPer,
    int? databaseNo,
    bool? isTaxIncluded,
    int? returnSaleNo,
    int? settingSaleNo,
    int? settingBuyNo,
    String? passwordSecret,
    String? zatcaUserName,
    String? zatcaUserPassword,
    String? zatcaCertUid,
    bool? wbPermission,
    String? imagePath,
    String? image,
    int? id,
    int? no,
    String? guid,
    String? nameAr,
    String? nameEn,
    int? branchId,
    String? branchName,
    int? companyId,
    String? companyName,
    bool? isActive,
    String? createdDate,
    String? createdBy,
  }) {
    return CompanyModel(
      taxNo: taxNo ?? this.taxNo,
      commercialNo: commercialNo ?? this.commercialNo,
      bankAccountNo: bankAccountNo ?? this.bankAccountNo,
      companyAddreess: companyAddreess ?? this.companyAddreess,
      vatType: vatType ?? this.vatType,
      streetName: streetName ?? this.streetName,
      citySubdivisionName: citySubdivisionName ?? this.citySubdivisionName,
      cityName: cityName ?? this.cityName,
      storeCompany: storeCompany ?? this.storeCompany,
      postalZone: postalZone ?? this.postalZone,
      countrySubentity: countrySubentity ?? this.countrySubentity,
      countryCode: countryCode ?? this.countryCode,
      buildingNumber: buildingNumber ?? this.buildingNumber,
      additionalStreetName: additionalStreetName ?? this.additionalStreetName,
      registrationName: registrationName ?? this.registrationName,
      otherId: otherId ?? this.otherId,
      vatPer: vatPer ?? this.vatPer,
      databaseNo: databaseNo ?? this.databaseNo,
      isTaxIncluded: isTaxIncluded ?? this.isTaxIncluded,
      returnSaleNo: returnSaleNo ?? this.returnSaleNo,
      settingSaleNo: settingSaleNo ?? this.settingSaleNo,
      settingBuyNo: settingBuyNo ?? this.settingBuyNo,
      passwordSecret: passwordSecret ?? this.passwordSecret,
      zatcaUserName: zatcaUserName ?? this.zatcaUserName,
      zatcaUserPassword: zatcaUserPassword ?? this.zatcaUserPassword,
      zatcaCertUid: zatcaCertUid ?? this.zatcaCertUid,
      wbPermission: wbPermission ?? this.wbPermission,
      imagePath: imagePath ?? this.imagePath,
      image: image ?? this.image,
      id: id ?? this.id,
      no: no ?? this.no,
      guid: guid ?? this.guid,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      branchId: branchId ?? this.branchId,
      branchName: branchName ?? this.branchName,
      companyId: companyId ?? this.companyId,
      companyName: companyName ?? this.companyName,
      isActive: isActive ?? this.isActive,
      createdDate: createdDate ?? this.createdDate,
      createdBy: createdBy ?? this.createdBy,
    );
  }
}
