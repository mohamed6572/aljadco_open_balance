import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/screen_settings_branchs.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/screen_settings_employe_model.dart';

// class InvoiceInit {
//   bool? isSuccess;
//   num? statusCode;
//   dynamic? message;
//   ObjInvoiceInitModel? obj;
//   dynamic? errorMessage;
//
//   InvoiceInit(
//       {this.isSuccess,
//         this.statusCode,
//         this.message,
//         this.obj,
//         this.errorMessage});
//
//   InvoiceInit.fromJson(Map<String, dynamic> json) {
//     isSuccess = json['IsSuccess'];
//     statusCode = json['StatusCode'];
//     message = json['Message'];
//     obj = json['Obj'] != null ? new ObjInvoiceInitModel.fromJson(json['Obj']) : null;
//     errorMessage = json['ErrorMessage'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['IsSuccess'] = this.isSuccess;
//     data['StatusCode'] = this.statusCode;
//     data['Message'] = this.message;
//     if (this.obj != null) {
//       data['Obj'] = this.obj!.toJson();
//     }
//     data['ErrorMessage'] = this.errorMessage;
//     return data;
//   }
// }
//
// class ObjInvoiceInitModel {
//   bool? allowToGiveDiscount;
//   bool? canChangePrice;
//   List<BanksInvoiceInitModel>? banks;
//   List<ScreenSetting>? screenSettings;
//   bool? empHasAccount;
//   bool? ShowEmpAsSalesMan;
//   num? empStore;
//   num? empTreasury;
//   bool? showtrxno;
//   List<dynamic>? clients;
//   DefaultClientInvoiceInitModel? defaultClient;
//   bool? saleByMinus;
//   bool? printInvAuto;
//   bool? sellingWithPricePolicy;
//   bool? isSalesPerson;
//   bool? possibilityOfChangingPaymentType;
//   num? paymentType;
//   bool? isCashier;
//   bool? roundedToTwoNo;
//   List<Stores>? stores;
//   bool? patchCode;
//   List<String>? detailsColumns;
//   bool? buyForceExpirationDate;
//   bool? integrateWithRsd;
//   bool? isGold;
//
//   ObjInvoiceInitModel(
//       {this.allowToGiveDiscount,
//         this.canChangePrice,
//         this.screenSettings,
//         this.banks,
//         this.empHasAccount,
//         this.empStore,
//         this.empTreasury,
//         this.ShowEmpAsSalesMan,
//         this.showtrxno,
//         this.possibilityOfChangingPaymentType,
//         this.clients,
//         this.defaultClient,
//         this.paymentType,
//         this.saleByMinus,
//         this.printInvAuto,
//         this.sellingWithPricePolicy,
//         this.isSalesPerson,
//         this.isCashier,
//         this.roundedToTwoNo,
//         this.stores,
//         this.patchCode,
//         this.detailsColumns,
//         this.buyForceExpirationDate,
//         this.integrateWithRsd,
//         this.isGold});
//
//   ObjInvoiceInitModel.fromJson(Map<String, dynamic> json) {
//     allowToGiveDiscount = json['AllowToGiveDiscount'];
//     paymentType = json['PaymentType'];
//     ShowEmpAsSalesMan = json['ShowEmpAsSalesMan'];
//     possibilityOfChangingPaymentType = json['PossibilityOfChangingPaymentType'];
//     canChangePrice = json['CanChangePrice'];
//     if (json['banks'] != null) {
//       banks = <BanksInvoiceInitModel>[];
//       json['banks'].forEach((v) {
//         banks!.add(new BanksInvoiceInitModel.fromJson(v));
//       });
//     }
//     empHasAccount = json['empHasAccount'];
//     empStore = json['empStore'];
//     empTreasury = json['empTreasury'];
//     showtrxno = json['Showtrxno'];
//     if (json['clients'] != null) {
//       clients = <dynamic>[];
//       json['clients'].forEach((v) {
//         clients!.add(v);
//       });
//     }
//     defaultClient = json['DefaultClient'] != null
//         ? new DefaultClientInvoiceInitModel.fromJson(json['DefaultClient'])
//         : null;
//     saleByMinus = json['saleByMinus'];
//     printInvAuto = json['PrintInvAuto'];
//     sellingWithPricePolicy = json['SellingWithPricePolicy'];
//     isSalesPerson = json['isSalesPerson'];
//     isCashier = json['isCashier'];
//     roundedToTwoNo = json['roundedToTwoNo'];
//     if (json['stores'] != null) {
//       stores = <Stores>[];
//       json['stores'].forEach((v) {
//         stores!.add(new Stores.fromJson(v));
//       });
//     }
//     patchCode = json['PatchCode'];
//     detailsColumns = json['DetailsColumns'].cast<String>();
//     buyForceExpirationDate = json['BuyForceExpirationDate'];
//     integrateWithRsd = json['IntegrateWithRsd'];
//     isGold = json['IsGold'];
//     if (json['ScreenSettings'] != null) {
//       screenSettings = <ScreenSetting>[];
//       json['ScreenSettings'].forEach((v) {
//         screenSettings!.add(ScreenSetting.fromJson(v));
//       });
//     }
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['AllowToGiveDiscount'] = this.allowToGiveDiscount;
//     data['ShowEmpAsSalesMan'] = this.ShowEmpAsSalesMan;
//     data['CanChangePrice'] = this.canChangePrice;
//     if (this.banks != null) {
//       data['banks'] = this.banks!.map((v) => v.toJson()).toList();
//     }
//     if (this.screenSettings != null) {
//       data['ScreenSettings'] =
//           this.screenSettings!.map((v) => v.toJson()).toList();
//     }
//     data['empHasAccount'] = this.empHasAccount;
//     data['PossibilityOfChangingPaymentType'] = this.possibilityOfChangingPaymentType;
//     data['empStore'] = this.empStore;
//     data['empTreasury'] = this.empTreasury;
//     data['PaymentType'] = this.paymentType;
//     data['Showtrxno'] = this.showtrxno;
//     if (this.clients != null) {
//       data['clients'] = this.clients!.map((v) => v.toJson()).toList();
//     }
//     if (this.defaultClient != null) {
//       data['DefaultClient'] = this.defaultClient!.toJson();
//     }
//     data['saleByMinus'] = this.saleByMinus;
//     data['PrintInvAuto'] = this.printInvAuto;
//     data['SellingWithPricePolicy'] = this.sellingWithPricePolicy;
//     data['isSalesPerson'] = this.isSalesPerson;
//     data['isCashier'] = this.isCashier;
//     data['roundedToTwoNo'] = this.roundedToTwoNo;
//     if (this.stores != null) {
//       data['stores'] = this.stores!.map((v) => v.toJson()).toList();
//     }
//     data['PatchCode'] = this.patchCode;
//     data['DetailsColumns'] = this.detailsColumns;
//     data['BuyForceExpirationDate'] = this.buyForceExpirationDate;
//     data['IntegrateWithRsd'] = this.integrateWithRsd;
//     data['IsGold'] = this.isGold;
//     return data;
//   }
// }
//
// class BanksInvoiceInitModel {
//   dynamic? code;
//   num? bankId;
//   String? bankName;
//   dynamic? accountNo;
//   num? networkExpense;
//   num? visaExpense;
//   num? bankTransferExpense;
//   num? tBL025ID;
//   String? accountGuide;
//   num? id;
//   num? no;
//   String? guid;
//   dynamic? nameAr;
//   dynamic? nameEn;
//   num? branchId;
//   dynamic? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   dynamic? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   dynamic? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   BanksInvoiceInitModel(
//       {this.code,
//         this.bankId,
//         this.bankName,
//         this.accountNo,
//         this.networkExpense,
//         this.visaExpense,
//         this.bankTransferExpense,
//         this.tBL025ID,
//         this.accountGuide,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   BanksInvoiceInitModel.fromJson(Map<String, dynamic> json) {
//     code = json['Code'];
//     bankId = json['BankId'];
//     bankName = json['BankName'];
//     accountNo = json['AccountNo'];
//     networkExpense = json['NetworkExpense'];
//     visaExpense = json['VisaExpense'];
//     bankTransferExpense = json['BankTransferExpense'];
//     tBL025ID = json['TBL025ID'];
//     accountGuide = json['AccountGuide'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Code'] = this.code;
//     data['BankId'] = this.bankId;
//     data['BankName'] = this.bankName;
//     data['AccountNo'] = this.accountNo;
//     data['NetworkExpense'] = this.networkExpense;
//     data['VisaExpense'] = this.visaExpense;
//     data['BankTransferExpense'] = this.bankTransferExpense;
//     data['TBL025ID'] = this.tBL025ID;
//     data['AccountGuide'] = this.accountGuide;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }
//
// class DefaultClientInvoiceInitModel {
//   dynamic? taxNo;
//   String? clientCode;
//   String? docNo;
//   dynamic  commercialNo;
//   dynamic paymentType;
//   bool? vatClient;
//   bool? isDefault;
//   dynamic? phoneNo;
//   dynamic? address;
//   num? tBL016ID;
//   num? defaultDiscPer;
//   num? totalSales;
//   num? totalCash;
//   num? totalDebt;
//   num? debt;
//   dynamic? privateCoding;
//   num? priceType;
//   num? handlingCondition;
//   num? termSale;
//   num? delegate;
//   num? region;
//   num? customerRatings;
//   num? customerGroups;
//   String? customerGroupName;
//   dynamic? nationalID;
//   String? firstDate;
//   num? creditDays;
//   num? batchesNumber;
//   dynamic? creditNotes;
//   num? salesManId;
//   dynamic? salesManName;
//   num? pricePolicyId;
//   dynamic? pricePolicyName;
//   bool? isSubClient;
//   num? mainClientId;
//   String? mainClientName;
//   dynamic? nationalAddress;
//   dynamic? specialNumber;
//   dynamic? street;
//   dynamic? district;
//   dynamic? governorate;
//   dynamic? mainCode;
//   bool? excelflag;
//   bool? isCollectTypeByInvoice;
//   bool? clientAsSupplier;
//   num? supplierGroups;
//   dynamic? email;
//   dynamic? facebook;
//   dynamic? whatsapp;
//   dynamic? website;
//   dynamic? latitude;
//   dynamic? longitude;
//   bool? isMobile;
//   bool? isClient;
//   dynamic? citySubdivisionName;
//   dynamic? cityName;
//   dynamic? postalZone;
//   dynamic? countrySubentity;
//   dynamic? countryCode;
//   dynamic? buildingNumber;
//   dynamic? additionalStreetName;
//   dynamic? otherId;
//   dynamic? nat;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   dynamic? nameEn;
//   num? branchId;
//   String? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   String? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   dynamic? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   DefaultClientInvoiceInitModel(
//       {this.taxNo,
//         this.clientCode,
//         this.docNo,
//         this.commercialNo,
//         this.vatClient,
//         this.isDefault,
//         this.phoneNo,
//         this.address,
//         this.tBL016ID,
//         this.defaultDiscPer,
//         this.totalSales,
//         this.totalCash,
//         this.totalDebt,
//         this.debt,
//         this.privateCoding,
//         this.priceType,
//         this.paymentType
//         ,
//         this.handlingCondition,
//         this.termSale,
//         this.delegate,
//         this.region,
//         this.customerRatings,
//         this.customerGroups,
//         this.customerGroupName,
//         this.nationalID,
//         this.firstDate,
//         this.creditDays,
//         this.batchesNumber,
//         this.creditNotes,
//         this.salesManId,
//         this.salesManName,
//         this.pricePolicyId,
//         this.pricePolicyName,
//         this.isSubClient,
//         this.mainClientId,
//         this.mainClientName,
//         this.nationalAddress,
//         this.specialNumber,
//         this.street,
//         this.district,
//         this.governorate,
//         this.mainCode,
//         this.excelflag,
//         this.isCollectTypeByInvoice,
//         this.clientAsSupplier,
//         this.supplierGroups,
//         this.email,
//         this.facebook,
//         this.whatsapp,
//         this.website,
//         this.latitude,
//         this.longitude,
//         this.isMobile,
//         this.isClient,
//         this.citySubdivisionName,
//         this.cityName,
//         this.postalZone,
//         this.countrySubentity,
//         this.countryCode,
//         this.buildingNumber,
//         this.additionalStreetName,
//         this.otherId,
//         this.nat,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   DefaultClientInvoiceInitModel.fromJson(Map<String, dynamic> json) {
//     taxNo = json['TaxNo'];
//     clientCode = json['ClientCode'];
//     docNo = json['DocNo'];
//     commercialNo = json['CommercialNo'];
//     vatClient = json['VatClient'];
//     isDefault = json['IsDefault'];
//     phoneNo = json['PhoneNo'];
//     address = json['Address'];
//     tBL016ID = json['TBL016ID'];
//     defaultDiscPer = json['DefaultDiscPer'];
//     paymentType = json['PaymentType'];
//     totalSales = json['TotalSales'];
//     totalCash = json['TotalCash'];
//     totalDebt = json['TotalDebt'];
//     debt = json['Debt'];
//     privateCoding = json['privateCoding'];
//     priceType = json['priceType'];
//     handlingCondition = json['handlingCondition'];
//     termSale = json['TermSale'];
//     delegate = json['Delegate'];
//     region = json['Region'];
//     customerRatings = json['CustomerRatings'];
//     customerGroups = json['CustomerGroups'];
//     customerGroupName = json['CustomerGroupName'];
//     nationalID = json['NationalID'];
//     firstDate = json['FirstDate'];
//     creditDays = json['CreditDays'];
//     batchesNumber = json['BatchesNumber'];
//     creditNotes = json['CreditNotes'];
//     salesManId = json['SalesManId'];
//     salesManName = json['SalesManName'];
//     pricePolicyId = json['PricePolicyId'];
//     pricePolicyName = json['PricePolicyName'];
//     isSubClient = json['IsSubClient'];
//     mainClientId = json['MainClientId'];
//     mainClientName = json['MainClientName'];
//     nationalAddress = json['NationalAddress'];
//     specialNumber = json['SpecialNumber'];
//     street = json['Street'];
//     district = json['District'];
//     governorate = json['Governorate'];
//     mainCode = json['MainCode'];
//     excelflag = json['Excelflag'];
//     isCollectTypeByInvoice = json['IsCollectTypeByInvoice'];
//     clientAsSupplier = json['ClientAsSupplier'];
//     supplierGroups = json['SupplierGroups'];
//     email = json['Email'];
//     facebook = json['Facebook'];
//     whatsapp = json['Whatsapp'];
//     website = json['Website'];
//     latitude = json['Latitude'];
//     longitude = json['Longitude'];
//     isMobile = json['isMobile'];
//     isClient = json['IsClient'];
//     citySubdivisionName = json['CitySubdivisionName'];
//     cityName = json['CityName'];
//     postalZone = json['PostalZone'];
//     countrySubentity = json['CountrySubentity'];
//     countryCode = json['CountryCode'];
//     buildingNumber = json['BuildingNumber'];
//     additionalStreetName = json['AdditionalStreetName'];
//     otherId = json['OtherId'];
//     nat = json['Nat'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['TaxNo'] = this.taxNo;
//     data['ClientCode'] = this.clientCode;
//     data['DocNo'] = this.docNo;
//     data['PaymentType'] = this.paymentType;
//     data['CommercialNo'] = this.commercialNo;
//     data['VatClient'] = this.vatClient;
//     data['IsDefault'] = this.isDefault;
//     data['PhoneNo'] = this.phoneNo;
//     data['Address'] = this.address;
//     data['TBL016ID'] = this.tBL016ID;
//     data['DefaultDiscPer'] = this.defaultDiscPer;
//     data['TotalSales'] = this.totalSales;
//     data['TotalCash'] = this.totalCash;
//     data['TotalDebt'] = this.totalDebt;
//     data['Debt'] = this.debt;
//     data['privateCoding'] = this.privateCoding;
//     data['priceType'] = this.priceType;
//     data['handlingCondition'] = this.handlingCondition;
//     data['TermSale'] = this.termSale;
//     data['Delegate'] = this.delegate;
//     data['Region'] = this.region;
//     data['CustomerRatings'] = this.customerRatings;
//     data['CustomerGroups'] = this.customerGroups;
//     data['CustomerGroupName'] = this.customerGroupName;
//     data['NationalID'] = this.nationalID;
//     data['FirstDate'] = this.firstDate;
//     data['CreditDays'] = this.creditDays;
//     data['BatchesNumber'] = this.batchesNumber;
//     data['CreditNotes'] = this.creditNotes;
//     data['SalesManId'] = this.salesManId;
//     data['SalesManName'] = this.salesManName;
//     data['PricePolicyId'] = this.pricePolicyId;
//     data['PricePolicyName'] = this.pricePolicyName;
//     data['IsSubClient'] = this.isSubClient;
//     data['MainClientId'] = this.mainClientId;
//     data['MainClientName'] = this.mainClientName;
//     data['NationalAddress'] = this.nationalAddress;
//     data['SpecialNumber'] = this.specialNumber;
//     data['Street'] = this.street;
//     data['District'] = this.district;
//     data['Governorate'] = this.governorate;
//     data['MainCode'] = this.mainCode;
//     data['Excelflag'] = this.excelflag;
//     data['IsCollectTypeByInvoice'] = this.isCollectTypeByInvoice;
//     data['ClientAsSupplier'] = this.clientAsSupplier;
//     data['SupplierGroups'] = this.supplierGroups;
//     data['Email'] = this.email;
//     data['Facebook'] = this.facebook;
//     data['Whatsapp'] = this.whatsapp;
//     data['Website'] = this.website;
//     data['Latitude'] = this.latitude;
//     data['Longitude'] = this.longitude;
//     data['isMobile'] = this.isMobile;
//     data['IsClient'] = this.isClient;
//     data['CitySubdivisionName'] = this.citySubdivisionName;
//     data['CityName'] = this.cityName;
//     data['PostalZone'] = this.postalZone;
//     data['CountrySubentity'] = this.countrySubentity;
//     data['CountryCode'] = this.countryCode;
//     data['BuildingNumber'] = this.buildingNumber;
//     data['AdditionalStreetName'] = this.additionalStreetName;
//     data['OtherId'] = this.otherId;
//     data['Nat'] = this.nat;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }
//
// class Stores {
//   dynamic? code;
//   dynamic? employeeUserName;
//   dynamic? employeeName;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   dynamic? nameEn;
//   num? branchId;
//   dynamic? branchName;
//   num? companyId;
//   dynamic? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   dynamic? createdBy;
//   bool? isUpdated;
//   dynamic? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   dynamic? cancelBy;
//   dynamic? notes;
//   String? cancelDate;
//   dynamic? modifyById;
//   dynamic? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   dynamic? updateFlag;
//
//   Stores(
//       {this.code,
//         this.employeeUserName,
//         this.employeeName,
//         this.id,
//         this.no,
//         this.guid,
//         this.nameAr,
//         this.nameEn,
//         this.branchId,
//         this.branchName,
//         this.companyId,
//         this.companyName,
//         this.docRefGuid,
//         this.isActive,
//         this.createdDate,
//         this.createdBy,
//         this.isUpdated,
//         this.lastUpdatedBy,
//         this.lastUpdatedDate,
//         this.updatedCount,
//         this.isCanceled,
//         this.cancelById,
//         this.cancelBy,
//         this.notes,
//         this.cancelDate,
//         this.modifyById,
//         this.modifyByName,
//         this.lastModifiedDate,
//         this.modifyCount,
//         this.updateFlag});
//
//   Stores.fromJson(Map<String, dynamic> json) {
//     code = json['Code'];
//     employeeUserName = json['EmployeeUserName'];
//     employeeName = json['EmployeeName'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final Map<String, dynamic> data = new Map<String, dynamic>();
//     data['Code'] = this.code;
//     data['EmployeeUserName'] = this.employeeUserName;
//     data['EmployeeName'] = this.employeeName;
//     data['Id'] = this.id;
//     data['No'] = this.no;
//     data['Guid'] = this.guid;
//     data['NameAr'] = this.nameAr;
//     data['NameEn'] = this.nameEn;
//     data['BranchId'] = this.branchId;
//     data['BranchName'] = this.branchName;
//     data['CompanyId'] = this.companyId;
//     data['CompanyName'] = this.companyName;
//     data['DocRefGuid'] = this.docRefGuid;
//     data['IsActive'] = this.isActive;
//     data['CreatedDate'] = this.createdDate;
//     data['CreatedBy'] = this.createdBy;
//     data['IsUpdated'] = this.isUpdated;
//     data['LastUpdatedBy'] = this.lastUpdatedBy;
//     data['LastUpdatedDate'] = this.lastUpdatedDate;
//     data['UpdatedCount'] = this.updatedCount;
//     data['IsCanceled'] = this.isCanceled;
//     data['CancelById'] = this.cancelById;
//     data['CancelBy'] = this.cancelBy;
//     data['Notes'] = this.notes;
//     data['CancelDate'] = this.cancelDate;
//     data['ModifyById'] = this.modifyById;
//     data['ModifyByName'] = this.modifyByName;
//     data['LastModifiedDate'] = this.lastModifiedDate;
//     data['ModifyCount'] = this.modifyCount;
//     data['updateFlag'] = this.updateFlag;
//     return data;
//   }
// }
// class ScreenSetting {
//   num? chooseEntryScreen;
//   List<ScreenSettingsEmployee>? employees;
//   List<ScreenSettingsBranch>? branches;
//   String? buySymbole;
//   num? buyNumber;
//   bool? buyNotAffectStorage;
//   bool? hideBuyTall;
//   bool? hideBuyWide;
//   bool? hideBuySize;
//   bool? hideBuyColor;
//   bool? hideBuyWeight;
//   bool? buyOfferInBuysinRow;
//   bool? hideWeightColumnBuyInvoice;
//   bool? separateUnitBuys;
//   bool? mandatoryWeightBuy;
//   bool? hideStoreOnLevelBuyInvoice;
//   String? saleSymbole;
//   num? saleNumber;
//   bool? saleNotAffectStorage;
//   String? salePriceIncluded;
//   num? salesAccountID;
//   String? salesAccountCode;
//   String? salesAccountName;
//   num? buyAccountID;
//   String? buyAccountCode;
//   String? buyAccountName;
//   String? buyPriceIncluded;
//   String? generateGl;
//   String? receiptSymbole;
//   String? receiptNumber;
//   String? paymentSymbole;
//   String? paymentNumber;
//   String? chequeInSymbole;
//   String? chequeInNumber;
//   String? chequeOutSymbole;
//   String? chequeOutNumber;
//   String? chequeDefaultAccountID;
//   String? chequeDefaultAccountCode;
//   String? chequeDefaultAccountName;
//   String? collectionAccountAccountID;
//   String? collectionAccountAccountCode;
//   String? collectionAccountAccountName;
//   String? intermediaryAccountID;
//   String? intermediaryAccountCode;
//   String? intermediaryAccountName;
//   String? chequesReturnAccountID;
//   String? chequesReturnAccountCode;
//   String? chequesReturnAccountName;
//   num? id;
//   num? no;
//   String? guid;
//   String? nameAr;
//   String? nameEn;
//   num? branchId;
//   String? branchName;
//   num? companyId;
//   String? companyName;
//   String? docRefGuid;
//   bool? isActive;
//   String? createdDate;
//   String? createdBy;
//   bool? isUpdated;
//   String? lastUpdatedBy;
//   String? lastUpdatedDate;
//   num? updatedCount;
//   bool? isCanceled;
//   num? cancelById;
//   String? cancelBy;
//   String? notes;
//   String? cancelDate;
//   num? modifyById;
//   String? modifyByName;
//   String? lastModifiedDate;
//   num? modifyCount;
//   String? updateFlag;
//
//   ScreenSetting({
//     this.chooseEntryScreen,
//     this.employees,
//     this.branches,
//     this.buySymbole,
//     this.buyNumber,
//     this.buyNotAffectStorage,
//     this.hideBuyTall,
//     this.hideBuyWide,
//     this.hideBuySize,
//     this.hideBuyColor,
//     this.hideBuyWeight,
//     this.buyOfferInBuysinRow,
//     this.hideWeightColumnBuyInvoice,
//     this.separateUnitBuys,
//     this.mandatoryWeightBuy,
//     this.hideStoreOnLevelBuyInvoice,
//     this.saleSymbole,
//     this.saleNumber,
//     this.saleNotAffectStorage,
//     this.salePriceIncluded,
//     this.salesAccountID,
//     this.salesAccountCode,
//     this.salesAccountName,
//     this.buyAccountID,
//     this.buyAccountCode,
//     this.buyAccountName,
//     this.buyPriceIncluded,
//     this.generateGl,
//     this.receiptSymbole,
//     this.receiptNumber,
//     this.paymentSymbole,
//     this.paymentNumber,
//     this.chequeInSymbole,
//     this.chequeInNumber,
//     this.chequeOutSymbole,
//     this.chequeOutNumber,
//     this.chequeDefaultAccountID,
//     this.chequeDefaultAccountCode,
//     this.chequeDefaultAccountName,
//     this.collectionAccountAccountID,
//     this.collectionAccountAccountCode,
//     this.collectionAccountAccountName,
//     this.intermediaryAccountID,
//     this.intermediaryAccountCode,
//     this.intermediaryAccountName,
//     this.chequesReturnAccountID,
//     this.chequesReturnAccountCode,
//     this.chequesReturnAccountName,
//     this.id,
//     this.no,
//     this.guid,
//     this.nameAr,
//     this.nameEn,
//     this.branchId,
//     this.branchName,
//     this.companyId,
//     this.companyName,
//     this.docRefGuid,
//     this.isActive,
//     this.createdDate,
//     this.createdBy,
//     this.isUpdated,
//     this.lastUpdatedBy,
//     this.lastUpdatedDate,
//     this.updatedCount,
//     this.isCanceled,
//     this.cancelById,
//     this.cancelBy,
//     this.notes,
//     this.cancelDate,
//     this.modifyById,
//     this.modifyByName,
//     this.lastModifiedDate,
//     this.modifyCount,
//     this.updateFlag,
//   });
//
//   ScreenSetting.fromJson(Map<String, dynamic> json) {
//     chooseEntryScreen = json['ChooseEntryScreen'];
//     if (json['Employees'] != null) {
//       employees = <ScreenSettingsEmployee>[];
//       json['Employees'].forEach((v) {
//         employees!.add(ScreenSettingsEmployee.fromJson(v));
//       });
//     }
//     if (json['Branches'] != null) {
//       branches = <ScreenSettingsBranch>[];
//       json['Branches'].forEach((v) {
//         branches!.add(ScreenSettingsBranch.fromJson(v));
//       });
//     }
//     buySymbole = json['BuySymbole'];
//     buyNumber = json['BuyNumber'];
//     buyNotAffectStorage = json['BuyNotAffectStorage'];
//     hideBuyTall = json['HideBuyTall'];
//     hideBuyWide = json['HideBuyWide'];
//     hideBuySize = json['HideBuySize'];
//     hideBuyColor = json['HideBuyColor'];
//     hideBuyWeight = json['HideBuyWeight'];
//     buyOfferInBuysinRow = json['BuyOfferInBuysinRow'];
//     hideWeightColumnBuyInvoice = json['HideWeightColumnBuyInvoice'];
//     separateUnitBuys = json['SeparateUnitBuys'];
//     mandatoryWeightBuy = json['MandatoryWeightBuy'];
//     hideStoreOnLevelBuyInvoice = json['HideStoreOnLevelBuyInvoice'];
//     saleSymbole = json['SaleSymbole'];
//     saleNumber = json['SaleNumber'];
//     saleNotAffectStorage = json['SaleNotAffectStorage'];
//     salePriceIncluded = json['SalePriceIncluded'];
//     salesAccountID = json['SalesAccountID'];
//     salesAccountCode = json['SalesAccountCode'];
//     salesAccountName = json['SalesAccountName'];
//     buyAccountID = json['BuyAccountID'];
//     buyAccountCode = json['BuyAccountCode'];
//     buyAccountName = json['BuyAccountName'];
//     buyPriceIncluded = json['BuyPriceIncluded'];
//     generateGl = json['GenerateGl'];
//     receiptSymbole = json['ReceiptSymbole'];
//     receiptNumber = json['ReceiptNumber'];
//     paymentSymbole = json['paymentSymbole'];
//     paymentNumber = json['paymentNumber'];
//     chequeInSymbole = json['chequeInSymbole'];
//     chequeInNumber = json['chequeInNumber'];
//     chequeOutSymbole = json['chequeOutSymbole'];
//     chequeOutNumber = json['chequeOutNumber'];
//     chequeDefaultAccountID = json['ChequeDefaultAccountID'];
//     chequeDefaultAccountCode = json['ChequeDefaultAccountCode'];
//     chequeDefaultAccountName = json['ChequeDefaultAccountName'];
//     collectionAccountAccountID = json['CollectionAccountAccountID'];
//     collectionAccountAccountCode = json['CollectionAccountAccountCode'];
//     collectionAccountAccountName = json['CollectionAccountAccountName'];
//     intermediaryAccountID = json['IntermediaryAccountID'];
//     intermediaryAccountCode = json['IntermediaryAccountCode'];
//     intermediaryAccountName = json['IntermediaryAccountName'];
//     chequesReturnAccountID = json['ChequesReturnAccountID'];
//     chequesReturnAccountCode = json['ChequesReturnAccountCode'];
//     chequesReturnAccountName = json['ChequesReturnAccountName'];
//     id = json['Id'];
//     no = json['No'];
//     guid = json['Guid'];
//     nameAr = json['NameAr'];
//     nameEn = json['NameEn'];
//     branchId = json['BranchId'];
//     branchName = json['BranchName'];
//     companyId = json['CompanyId'];
//     companyName = json['CompanyName'];
//     docRefGuid = json['DocRefGuid'];
//     isActive = json['IsActive'];
//     createdDate = json['CreatedDate'];
//     createdBy = json['CreatedBy'];
//     isUpdated = json['IsUpdated'];
//     lastUpdatedBy = json['LastUpdatedBy'];
//     lastUpdatedDate = json['LastUpdatedDate'];
//     updatedCount = json['UpdatedCount'];
//     isCanceled = json['IsCanceled'];
//     cancelById = json['CancelById'];
//     cancelBy = json['CancelBy'];
//     notes = json['Notes'];
//     cancelDate = json['CancelDate'];
//     modifyById = json['ModifyById'];
//     modifyByName = json['ModifyByName'];
//     lastModifiedDate = json['LastModifiedDate'];
//     modifyCount = json['ModifyCount'];
//     updateFlag = json['updateFlag'];
//   }
//
//   Map<String, dynamic> toJson() {
//     final data = <String, dynamic>{};
//     data['ChooseEntryScreen'] = chooseEntryScreen;
//     if (employees != null) {
//       data['Employees'] = employees!.map((v) => v.toJson()).toList();
//     }
//     if (branches != null) {
//       data['Branches'] = branches!.map((v) => v.toJson()).toList();
//     }
//     data['BuySymbole'] = buySymbole;
//     data['BuyNumber'] = buyNumber;
//     data['BuyNotAffectStorage'] = buyNotAffectStorage;
//     data['HideBuyTall'] = hideBuyTall;
//     data['HideBuyWide'] = hideBuyWide;
//     data['HideBuySize'] = hideBuySize;
//     data['HideBuyColor'] = hideBuyColor;
//     data['HideBuyWeight'] = hideBuyWeight;
//     data['BuyOfferInBuysinRow'] = buyOfferInBuysinRow;
//     data['HideWeightColumnBuyInvoice'] = hideWeightColumnBuyInvoice;
//     data['SeparateUnitBuys'] = separateUnitBuys;
//     data['MandatoryWeightBuy'] = mandatoryWeightBuy;
//     data['HideStoreOnLevelBuyInvoice'] = hideStoreOnLevelBuyInvoice;
//     data['SaleSymbole'] = saleSymbole;
//     data['SaleNumber'] = saleNumber;
//     data['SaleNotAffectStorage'] = saleNotAffectStorage;
//     data['SalePriceIncluded'] = salePriceIncluded;
//     data['SalesAccountID'] = salesAccountID;
//     data['SalesAccountCode'] = salesAccountCode;
//     data['SalesAccountName'] = salesAccountName;
//     data['BuyAccountID'] = buyAccountID;
//     data['BuyAccountCode'] = buyAccountCode;
//     data['BuyAccountName'] = buyAccountName;
//     data['BuyPriceIncluded'] = buyPriceIncluded;
//     data['GenerateGl'] = generateGl;
//     data['ReceiptSymbole'] = receiptSymbole;
//     data['ReceiptNumber'] = receiptNumber;
//     data['paymentSymbole'] = paymentSymbole;
//     data['paymentNumber'] = paymentNumber;
//     data['chequeInSymbole'] = chequeInSymbole;
//     data['chequeInNumber'] = chequeInNumber;
//     data['chequeOutSymbole'] = chequeOutSymbole;
//     data['chequeOutNumber'] = chequeOutNumber;
//     data['ChequeDefaultAccountID'] = chequeDefaultAccountID;
//     data['ChequeDefaultAccountCode'] = chequeDefaultAccountCode;
//     data['ChequeDefaultAccountName'] = chequeDefaultAccountName;
//     data['CollectionAccountAccountID'] = collectionAccountAccountID;
//     data['CollectionAccountAccountCode'] = collectionAccountAccountCode;
//     data['CollectionAccountAccountName'] = collectionAccountAccountName;
//     data['IntermediaryAccountID'] = intermediaryAccountID;
//     data['IntermediaryAccountCode'] = intermediaryAccountCode;
//     data['IntermediaryAccountName'] = intermediaryAccountName;
//     data['ChequesReturnAccountID'] = chequesReturnAccountID;
//     data['ChequesReturnAccountCode'] = chequesReturnAccountCode;
//     data['ChequesReturnAccountName'] = chequesReturnAccountName;
//     data['Id'] = id;
//     data['No'] = no;
//     data['Guid'] = guid;
//     data['NameAr'] = nameAr;
//     data['NameEn'] = nameEn;
//     data['BranchId'] = branchId;
//     data['BranchName'] = branchName;
//     data['CompanyId'] = companyId;
//     data['CompanyName'] = companyName;
//     data['DocRefGuid'] = docRefGuid;
//     data['IsActive'] = isActive;
//     data['CreatedDate'] = createdDate;
//     data['CreatedBy'] = createdBy;
//     data['IsUpdated'] = isUpdated;
//     data['LastUpdatedBy'] = lastUpdatedBy;
//     data['LastUpdatedDate'] = lastUpdatedDate;
//     data['UpdatedCount'] = updatedCount;
//     data['IsCanceled'] = isCanceled;
//     data['CancelById'] = cancelById;
//     data['CancelBy'] = cancelBy;
//     data['Notes'] = notes;
//     data['CancelDate'] = cancelDate;
//     data['ModifyById'] = modifyById;
//     data['ModifyByName'] = modifyByName;
//     data['LastModifiedDate'] = lastModifiedDate;
//     data['ModifyCount'] = modifyCount;
//     data['updateFlag'] = updateFlag;
//     return data;
//   }
// }



class InvoiceInit {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  ObjInvoiceInitModel? obj;
  dynamic errorMessage;

  InvoiceInit(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  InvoiceInit.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ObjInvoiceInitModel.fromJson(json['Obj']) : null;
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

class ObjInvoiceInitModel {
  bool? allowToGiveDiscount;
  bool? allowToGiveBonus;
  bool? canChangePrice;
  bool? possibilityOfChangingPaymentType;
  num? paymentType;
  List<BanksInvoiceInitModel>? banks;
  List<Treasuries>? treasuries;
  bool? empHasAccount;
  num? empStore;
  num? empTreasury;
  bool? showtrxno;
  //List<Null>? clients;
  DefaultClientInvoiceInitModel? defaultClient;
  bool? saleByMinus;
  bool? printInvAuto;
  bool? sellingWithPricePolicy;
  bool? isSalesPerson;
  bool? isCashier;
  bool? roundedToTwoNo;
  List<Stores>? stores;
  bool? patchCode;
  List<String>? detailsColumns;
  bool? buyForceExpirationDate;
  bool? integrateWithRsd;
  bool? isGold;
  List<ScreenSetting>? screenSettings;
  bool? itemWithSmallUnit;
  num? invoiceThem;
  Employee? employee;
  dynamic showEmpAsSalesMan;
  bool? workWithRestaurants;
  bool? prescriptionGlasses;
  bool? priceIncludeVat;

  List<Currencies>? currencies;
  List<CurrancyExchange>? currancyExchange;
  ObjInvoiceInitModel(
      {this.allowToGiveDiscount,
        this.allowToGiveBonus,
        this.canChangePrice,
        this.possibilityOfChangingPaymentType,
        this.paymentType,
        this.banks,
        this.treasuries,
        this.empHasAccount,
        this.empStore,
        this.empTreasury,
        this.showtrxno,
        //this.clients,
        this.defaultClient,
        this.saleByMinus,

        this.printInvAuto,
        this.sellingWithPricePolicy,
        this.isSalesPerson,
        this.isCashier,
        this.roundedToTwoNo,
        this.stores,
        this.patchCode,
        this.detailsColumns,
        this.buyForceExpirationDate,
        this.integrateWithRsd,
        this.isGold,
        this.screenSettings,
        this.itemWithSmallUnit,
        this.invoiceThem,
        this.employee,
        this.showEmpAsSalesMan,
        this.workWithRestaurants,
        this.prescriptionGlasses,
        this.priceIncludeVat,
this.currencies,
this.currancyExchange,


});

  ObjInvoiceInitModel.fromJson(Map<String, dynamic> json) {
    allowToGiveDiscount = json['AllowToGiveDiscount'];
    allowToGiveBonus = json['AllowToGiveBonus'];
    canChangePrice = json['CanChangePrice'];
    possibilityOfChangingPaymentType = json['PossibilityOfChangingPaymentType'];
    paymentType = json['PaymentType'];
    if (json['banks'] != null) {
      banks = <BanksInvoiceInitModel>[];
      json['banks'].forEach((v) {
        banks!.add(new BanksInvoiceInitModel.fromJson(v));
      });
    }
    if (json['Currencies'] != null) {
      currencies = <Currencies>[];
      json['Currencies'].forEach((v) {
        currencies!.add(new Currencies.fromJson(v));
      });
    }
    if (json['CurrancyExchange'] != null) {
      currancyExchange = <CurrancyExchange>[];
      json['CurrancyExchange'].forEach((v) {
        currancyExchange!.add(new CurrancyExchange.fromJson(v));
      });
    }
    if (json['treasuries'] != null) {
      treasuries = <Treasuries>[];
      json['treasuries'].forEach((v) {
        treasuries!.add(new Treasuries.fromJson(v));
      });
    }
    empHasAccount = json['empHasAccount'];
    empStore = json['empStore'];
    empTreasury = json['empTreasury'];
    showtrxno = json['Showtrxno'];
    // if (json['clients'] != null) {
    //   clients = <Null>[];
    //   json['clients'].forEach((v) {
    //     clients!.add(new Null.fromJson(v));
    //   });
    // }
    defaultClient = json['DefaultClient'] != null
        ? new DefaultClientInvoiceInitModel.fromJson(json['DefaultClient'])
        : null;
    saleByMinus = json['saleByMinus'];
    printInvAuto = json['PrintInvAuto'];
    sellingWithPricePolicy = json['SellingWithPricePolicy'];
    isSalesPerson = json['isSalesPerson'];
    isCashier = json['isCashier'];
    roundedToTwoNo = json['roundedToTwoNo'];
    if (json['stores'] != null) {
      stores = <Stores>[];
      json['stores'].forEach((v) {
        stores!.add(new Stores.fromJson(v));
      });
    }
    patchCode = json['PatchCode'];
    detailsColumns = json['DetailsColumns'].cast<String>();
    buyForceExpirationDate = json['BuyForceExpirationDate'];
    integrateWithRsd = json['IntegrateWithRsd'];
    isGold = json['IsGold'];
    if (json['ScreenSettings'] != null) {
      screenSettings = <ScreenSetting>[];
      json['ScreenSettings'].forEach((v) {
        screenSettings!.add(new ScreenSetting.fromJson(v));
      });
    }
    itemWithSmallUnit = json['ItemWithSmallUnit'];
    invoiceThem = json['InvoiceThem'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    showEmpAsSalesMan = json['ShowEmpAsSalesMan'];
    workWithRestaurants = json['WorkWithRestaurants'];
    prescriptionGlasses = json['PrescriptionGlasses'];
    priceIncludeVat = json['PriceIncludeVat'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['AllowToGiveDiscount'] = this.allowToGiveDiscount;
    data['AllowToGiveBonus'] = this.allowToGiveBonus;
    data['CanChangePrice'] = this.canChangePrice;
    data['PossibilityOfChangingPaymentType'] =
        this.possibilityOfChangingPaymentType;
    data['PaymentType'] = this.paymentType;
    if (this.banks != null) {
      data['banks'] = this.banks!.map((v) => v.toJson()).toList();
    }
    if (this.treasuries != null) {
      data['treasuries'] = this.treasuries!.map((v) => v.toJson()).toList();
    }
    if (this.currencies != null) {
      data['Currencies'] = this.currencies!.map((v) => v.toJson()).toList();
    }
    if (this.currancyExchange != null) {
      data['CurrancyExchange'] =
          this.currancyExchange!.map((v) => v.toJson()).toList();
    }
    data['empHasAccount'] = this.empHasAccount;
    data['empStore'] = this.empStore;
    data['empTreasury'] = this.empTreasury;
    data['Showtrxno'] = this.showtrxno;
    // if (this.clients != null) {
    //   data['clients'] = this.clients!.map((v) => v.toJson()).toList();
    // }
    if (this.defaultClient != null) {
      data['DefaultClient'] = this.defaultClient!.toJson();
    }
    data['saleByMinus'] = this.saleByMinus;
    data['PrintInvAuto'] = this.printInvAuto;
    data['SellingWithPricePolicy'] = this.sellingWithPricePolicy;
    data['isSalesPerson'] = this.isSalesPerson;
    data['isCashier'] = this.isCashier;
    data['roundedToTwoNo'] = this.roundedToTwoNo;
    if (this.stores != null) {
      data['stores'] = this.stores!.map((v) => v.toJson()).toList();
    }
    data['PatchCode'] = this.patchCode;
    data['DetailsColumns'] = this.detailsColumns;
    data['BuyForceExpirationDate'] = this.buyForceExpirationDate;
    data['IntegrateWithRsd'] = this.integrateWithRsd;
    data['IsGold'] = this.isGold;
    if (this.screenSettings != null) {
      data['ScreenSettings'] =
          this.screenSettings!.map((v) => v.toJson()).toList();
    }
    data['ItemWithSmallUnit'] = this.itemWithSmallUnit;
    data['InvoiceThem'] = this.invoiceThem;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    data['ShowEmpAsSalesMan'] = this.showEmpAsSalesMan;
    data['WorkWithRestaurants'] = this.workWithRestaurants;
    data['PrescriptionGlasses'] = this.prescriptionGlasses;
    data['PriceIncludeVat'] = this.priceIncludeVat;
    return data;
  }
}

class Currencies {
  bool? isDefault;
  num? faka;
  dynamic code;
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

  Currencies(
      {this.isDefault,
        this.faka,
        this.code,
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

  Currencies.fromJson(Map<String, dynamic> json) {
    isDefault = json['IsDefault'];
    faka = json['Faka'];
    code = json['Code'];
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
    data['IsDefault'] = this.isDefault;
    data['Faka'] = this.faka;
    data['Code'] = this.code;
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

class CurrancyExchange {
  num? docNo;
  String? docDate;
  num? currencyId;
  String? currencyName;
  num? exchangeRate;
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
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  CurrancyExchange(
      {this.docNo,
        this.docDate,
        this.currencyId,
        this.currencyName,
        this.exchangeRate,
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

  CurrancyExchange.fromJson(Map<String, dynamic> json) {
    docNo = json['DocNo'];
    docDate = json['DocDate'];
    currencyId = json['CurrencyId'];
    currencyName = json['CurrencyName'];
    exchangeRate = json['ExchangeRate'];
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
    data['DocNo'] = this.docNo;
    data['DocDate'] = this.docDate;
    data['CurrencyId'] = this.currencyId;
    data['CurrencyName'] = this.currencyName;
    data['ExchangeRate'] = this.exchangeRate;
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
class BanksInvoiceInitModel {
  dynamic code;
  num? bankId;
  String? bankName;
  dynamic accountNo;
  num? networkExpense;
  num? visaExpense;
  num? bankTransferExpense;
  num? tBL025ID;
  String? accountGuide;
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

  BanksInvoiceInitModel(
      {this.code,
        this.bankId,
        this.bankName,
        this.accountNo,
        this.networkExpense,
        this.visaExpense,
        this.bankTransferExpense,
        this.tBL025ID,
        this.accountGuide,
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

  BanksInvoiceInitModel.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    bankId = json['BankId'];
    bankName = json['BankName'];
    accountNo = json['AccountNo'];
    networkExpense = json['NetworkExpense'];
    visaExpense = json['VisaExpense'];
    bankTransferExpense = json['BankTransferExpense'];
    tBL025ID = json['TBL025ID'];
    accountGuide = json['AccountGuide'];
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
    data['BankId'] = this.bankId;
    data['BankName'] = this.bankName;
    data['AccountNo'] = this.accountNo;
    data['NetworkExpense'] = this.networkExpense;
    data['VisaExpense'] = this.visaExpense;
    data['BankTransferExpense'] = this.bankTransferExpense;
    data['TBL025ID'] = this.tBL025ID;
    data['AccountGuide'] = this.accountGuide;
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

class Treasuries {
  num? accountId;
  String? accountGuid;
  dynamic accountName;
  bool? isTreasury;
  String? treasuryAccountCode;
  String? treasuryAccount;
  num? treasuryAccountID;
  String? treasuryAccountName;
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
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  Treasuries(
      {this.accountId,
        this.accountGuid,
        this.accountName,
        this.isTreasury,
        this.treasuryAccountCode,
        this.treasuryAccount,
        this.treasuryAccountID,
        this.treasuryAccountName,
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

  Treasuries.fromJson(Map<String, dynamic> json) {
    accountId = json['AccountId'];
    accountGuid = json['AccountGuid'];
    accountName = json['AccountName'];
    isTreasury = json['IsTreasury'];
    treasuryAccountCode = json['TreasuryAccountCode'];
    treasuryAccount = json['TreasuryAccount'];
    treasuryAccountID = json['TreasuryAccountID'];
    treasuryAccountName = json['TreasuryAccountName'];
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
    data['AccountId'] = this.accountId;
    data['AccountGuid'] = this.accountGuid;
    data['AccountName'] = this.accountName;
    data['IsTreasury'] = this.isTreasury;
    data['TreasuryAccountCode'] = this.treasuryAccountCode;
    data['TreasuryAccount'] = this.treasuryAccount;
    data['TreasuryAccountID'] = this.treasuryAccountID;
    data['TreasuryAccountName'] = this.treasuryAccountName;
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

class DefaultClientInvoiceInitModel {
  String? taxNo;
  String? clientCode;
  String? docNo;
  dynamic commercialNo;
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
  dynamic mainClientName;
  dynamic nationalAddress;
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

  DefaultClientInvoiceInitModel(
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

  DefaultClientInvoiceInitModel.fromJson(Map<String, dynamic> json) {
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
}

class Stores {
  dynamic code;
  dynamic employeeUserName;
  dynamic employeeName;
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

class ScreenSetting {
  num? chooseEntryScreen;
  List<Employees>? employees;
  List<Branches>? branches;
  dynamic buySymbole;
  num? buyNumber;
  bool? buyNotAffectStorage;
  bool? hideBuyTall;
  bool? hideBuyWide;
  bool? hideBuySize;
  bool? hideBuyColor;
  bool? hideBuyWeight;
  bool? buyOfferInBuysinRow;
  bool? hideWeightColumnBuyInvoice;
  bool? separateUnitBuys;
  bool? mandatoryWeightBuy;
  bool? hideStoreOnLevelBuyInvoice;
  String? saleSymbole;
  num? saleNumber;
  bool? saleNotAffectStorage;
  bool? salePriceIncluded;
  num? salesAccountID;
  String? salesAccountCode;
  String? salesAccountName;
  num? buyAccountID;
  dynamic buyAccountCode;
  dynamic buyAccountName;
  dynamic buyPriceIncluded;
  dynamic generateGl;
  dynamic receiptSymbole;
  dynamic receiptNumber;
  dynamic paymentSymbole;
  dynamic paymentNumber;
  dynamic chequeInSymbole;
  dynamic chequeInNumber;
  dynamic chequeOutSymbole;
  dynamic chequeOutNumber;
  dynamic chequeDefaultAccountID;
  dynamic chequeDefaultAccountCode;
  dynamic chequeDefaultAccountName;
  dynamic collectionAccountAccountID;
  dynamic collectionAccountAccountCode;
  dynamic collectionAccountAccountName;
  dynamic intermediaryAccountID;
  dynamic intermediaryAccountCode;
  dynamic intermediaryAccountName;
  dynamic chequesReturnAccountID;
  dynamic chequesReturnAccountCode;
  dynamic chequesReturnAccountName;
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
  dynamic updateFlag;

  ScreenSetting(
      {this.chooseEntryScreen,
        this.employees,
        this.branches,
        this.buySymbole,
        this.buyNumber,
        this.buyNotAffectStorage,
        this.hideBuyTall,
        this.hideBuyWide,
        this.hideBuySize,
        this.hideBuyColor,
        this.hideBuyWeight,
        this.buyOfferInBuysinRow,
        this.hideWeightColumnBuyInvoice,
        this.separateUnitBuys,
        this.mandatoryWeightBuy,
        this.hideStoreOnLevelBuyInvoice,
        this.saleSymbole,
        this.saleNumber,
        this.saleNotAffectStorage,
        this.salePriceIncluded,
        this.salesAccountID,
        this.salesAccountCode,
        this.salesAccountName,
        this.buyAccountID,
        this.buyAccountCode,
        this.buyAccountName,
        this.buyPriceIncluded,
        this.generateGl,
        this.receiptSymbole,
        this.receiptNumber,
        this.paymentSymbole,
        this.paymentNumber,
        this.chequeInSymbole,
        this.chequeInNumber,
        this.chequeOutSymbole,
        this.chequeOutNumber,
        this.chequeDefaultAccountID,
        this.chequeDefaultAccountCode,
        this.chequeDefaultAccountName,
        this.collectionAccountAccountID,
        this.collectionAccountAccountCode,
        this.collectionAccountAccountName,
        this.intermediaryAccountID,
        this.intermediaryAccountCode,
        this.intermediaryAccountName,
        this.chequesReturnAccountID,
        this.chequesReturnAccountCode,
        this.chequesReturnAccountName,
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

  ScreenSetting.fromJson(Map<String, dynamic> json) {
    chooseEntryScreen = json['ChooseEntryScreen'];
    if (json['Employees'] != null) {
      employees = <Employees>[];
      json['Employees'].forEach((v) {
        employees!.add(new Employees.fromJson(v));
      });
    }
    if (json['Branches'] != null) {
      branches = <Branches>[];
      json['Branches'].forEach((v) {
        branches!.add(new Branches.fromJson(v));
      });
    }
    buySymbole = json['BuySymbole'];
    buyNumber = json['BuyNumber'];
    buyNotAffectStorage = json['BuyNotAffectStorage'];
    hideBuyTall = json['HideBuyTall'];
    hideBuyWide = json['HideBuyWide'];
    hideBuySize = json['HideBuySize'];
    hideBuyColor = json['HideBuyColor'];
    hideBuyWeight = json['HideBuyWeight'];
    buyOfferInBuysinRow = json['BuyOfferInBuysinRow'];
    hideWeightColumnBuyInvoice = json['HideWeightColumnBuyInvoice'];
    separateUnitBuys = json['SeparateUnitBuys'];
    mandatoryWeightBuy = json['MandatoryWeightBuy'];
    hideStoreOnLevelBuyInvoice = json['HideStoreOnLevelBuyInvoice'];
    saleSymbole = json['SaleSymbole'];
    saleNumber = json['SaleNumber'];
    saleNotAffectStorage = json['SaleNotAffectStorage'];
    salePriceIncluded = json['SalePriceIncluded'];
    salesAccountID = json['SalesAccountID'];
    salesAccountCode = json['SalesAccountCode'];
    salesAccountName = json['SalesAccountName'];
    buyAccountID = json['BuyAccountID'];
    buyAccountCode = json['BuyAccountCode'];
    buyAccountName = json['BuyAccountName'];
    buyPriceIncluded = json['BuyPriceIncluded'];
    generateGl = json['GenerateGl'];
    receiptSymbole = json['ReceiptSymbole'];
    receiptNumber = json['ReceiptNumber'];
    paymentSymbole = json['paymentSymbole'];
    paymentNumber = json['paymentNumber'];
    chequeInSymbole = json['chequeInSymbole'];
    chequeInNumber = json['chequeInNumber'];
    chequeOutSymbole = json['chequeOutSymbole'];
    chequeOutNumber = json['chequeOutNumber'];
    chequeDefaultAccountID = json['ChequeDefaultAccountID'];
    chequeDefaultAccountCode = json['ChequeDefaultAccountCode'];
    chequeDefaultAccountName = json['ChequeDefaultAccountName'];
    collectionAccountAccountID = json['CollectionAccountAccountID'];
    collectionAccountAccountCode = json['CollectionAccountAccountCode'];
    collectionAccountAccountName = json['CollectionAccountAccountName'];
    intermediaryAccountID = json['IntermediaryAccountID'];
    intermediaryAccountCode = json['IntermediaryAccountCode'];
    intermediaryAccountName = json['IntermediaryAccountName'];
    chequesReturnAccountID = json['ChequesReturnAccountID'];
    chequesReturnAccountCode = json['ChequesReturnAccountCode'];
    chequesReturnAccountName = json['ChequesReturnAccountName'];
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
    data['ChooseEntryScreen'] = this.chooseEntryScreen;
    if (this.employees != null) {
      data['Employees'] = this.employees!.map((v) => v.toJson()).toList();
    }
    if (this.branches != null) {
      data['Branches'] = this.branches!.map((v) => v.toJson()).toList();
    }
    data['BuySymbole'] = this.buySymbole;
    data['BuyNumber'] = this.buyNumber;
    data['BuyNotAffectStorage'] = this.buyNotAffectStorage;
    data['HideBuyTall'] = this.hideBuyTall;
    data['HideBuyWide'] = this.hideBuyWide;
    data['HideBuySize'] = this.hideBuySize;
    data['HideBuyColor'] = this.hideBuyColor;
    data['HideBuyWeight'] = this.hideBuyWeight;
    data['BuyOfferInBuysinRow'] = this.buyOfferInBuysinRow;
    data['HideWeightColumnBuyInvoice'] = this.hideWeightColumnBuyInvoice;
    data['SeparateUnitBuys'] = this.separateUnitBuys;
    data['MandatoryWeightBuy'] = this.mandatoryWeightBuy;
    data['HideStoreOnLevelBuyInvoice'] = this.hideStoreOnLevelBuyInvoice;
    data['SaleSymbole'] = this.saleSymbole;
    data['SaleNumber'] = this.saleNumber;
    data['SaleNotAffectStorage'] = this.saleNotAffectStorage;
    data['SalePriceIncluded'] = this.salePriceIncluded;
    data['SalesAccountID'] = this.salesAccountID;
    data['SalesAccountCode'] = this.salesAccountCode;
    data['SalesAccountName'] = this.salesAccountName;
    data['BuyAccountID'] = this.buyAccountID;
    data['BuyAccountCode'] = this.buyAccountCode;
    data['BuyAccountName'] = this.buyAccountName;
    data['BuyPriceIncluded'] = this.buyPriceIncluded;
    data['GenerateGl'] = this.generateGl;
    data['ReceiptSymbole'] = this.receiptSymbole;
    data['ReceiptNumber'] = this.receiptNumber;
    data['paymentSymbole'] = this.paymentSymbole;
    data['paymentNumber'] = this.paymentNumber;
    data['chequeInSymbole'] = this.chequeInSymbole;
    data['chequeInNumber'] = this.chequeInNumber;
    data['chequeOutSymbole'] = this.chequeOutSymbole;
    data['chequeOutNumber'] = this.chequeOutNumber;
    data['ChequeDefaultAccountID'] = this.chequeDefaultAccountID;
    data['ChequeDefaultAccountCode'] = this.chequeDefaultAccountCode;
    data['ChequeDefaultAccountName'] = this.chequeDefaultAccountName;
    data['CollectionAccountAccountID'] = this.collectionAccountAccountID;
    data['CollectionAccountAccountCode'] = this.collectionAccountAccountCode;
    data['CollectionAccountAccountName'] = this.collectionAccountAccountName;
    data['IntermediaryAccountID'] = this.intermediaryAccountID;
    data['IntermediaryAccountCode'] = this.intermediaryAccountCode;
    data['IntermediaryAccountName'] = this.intermediaryAccountName;
    data['ChequesReturnAccountID'] = this.chequesReturnAccountID;
    data['ChequesReturnAccountCode'] = this.chequesReturnAccountCode;
    data['ChequesReturnAccountName'] = this.chequesReturnAccountName;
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

class Employees {
  num? employeeId;
  String? employeeName;
  num? screenSettingId;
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

  Employees(
      {this.employeeId,
        this.employeeName,
        this.screenSettingId,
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

  Employees.fromJson(Map<String, dynamic> json) {
    employeeId = json['EmployeeId'];
    employeeName = json['EmployeeName'];
    screenSettingId = json['ScreenSettingId'];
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
    data['EmployeeId'] = this.employeeId;
    data['EmployeeName'] = this.employeeName;
    data['ScreenSettingId'] = this.screenSettingId;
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

class Branches {
  num? screenSettingId;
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

  Branches(
      {this.screenSettingId,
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
    screenSettingId = json['ScreenSettingId'];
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
    data['ScreenSettingId'] = this.screenSettingId;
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

class Employee {
  num? nationalityId;
  String? userName;
  String? nationalityName;
  String? employeeNo;
  num? gender;
  num? jobId;
  dynamic jobName;
  dynamic jobTitle;
  dynamic sectoionName;
  num? sectoionId;
  num? employeefileId;
  String? dateOfStart;
  dynamic educationalStage;
  dynamic branch;
  dynamic treasury;
  num? treasuryId;
  dynamic storage;
  num? storageId;
  dynamic dealingWithCustomers;
  num? dealingWithCustomersId;
  dynamic bankAccount;
  num? bankAccountId;
  bool? isSalesRepresentative;
  bool? canShowLoans;
  bool? isCashier;
  bool? possibilityOfAddingDiscount;
  bool? possibilityOfChangingThePrice;
  bool? possibilityOfChangingPaymentType;
  dynamic possibilityOfGiveBonus;
  bool? possibilityOfSaleByMinus;
  bool? possibilityOfTransferByMinus;
  dynamic showEmpAsSalesMan;
  String? firstName;
  dynamic secoundName;
  dynamic lastName;
  num? sNO;
  dynamic title;
  dynamic maritalStatus;
  dynamic identityType;
  dynamic highestAcademicQualification;
  dynamic identityNumber;
  num? specializationId;
  String? identityCreationDate;
  String? identityEndDate;
  String? birthDate;
  String? date;
  dynamic email;
  dynamic mobile;
  dynamic phone;
  dynamic address;
  dynamic statusId;
  num? jobNameId;
  num? divisionId;
  dynamic contractStartDate;
  dynamic startDate;
  dynamic contractPeriod;
  num? currencyId;
  dynamic annualVacDays;
  dynamic iBAN;
  dynamic barcode;
  dynamic basicSalary;
  dynamic contractEndDate;
  dynamic fileDescription;
  dynamic fileName;
  num? fileSize;
  dynamic fileType;
  num? paymentType;
  dynamic isSuperVisor;
  dynamic superVisorId;
  dynamic superVisorName;
  dynamic employeefiles;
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
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  Employee(
      {this.nationalityId,
        this.userName,
        this.nationalityName,
        this.employeeNo,
        this.gender,
        this.jobId,
        this.jobName,
        this.jobTitle,
        this.sectoionName,
        this.sectoionId,
        this.employeefileId,
        this.dateOfStart,
        this.educationalStage,
        this.branch,
        this.treasury,
        this.treasuryId,
        this.storage,
        this.storageId,
        this.dealingWithCustomers,
        this.dealingWithCustomersId,
        this.bankAccount,
        this.bankAccountId,
        this.isSalesRepresentative,
        this.canShowLoans,
        this.isCashier,
        this.possibilityOfAddingDiscount,
        this.possibilityOfChangingThePrice,
        this.possibilityOfChangingPaymentType,
        this.possibilityOfGiveBonus,
        this.possibilityOfSaleByMinus,
        this.possibilityOfTransferByMinus,
        this.showEmpAsSalesMan,
        this.firstName,
        this.secoundName,
        this.lastName,
        this.sNO,
        this.title,
        this.maritalStatus,
        this.identityType,
        this.highestAcademicQualification,
        this.identityNumber,
        this.specializationId,
        this.identityCreationDate,
        this.identityEndDate,
        this.birthDate,
        this.date,
        this.email,
        this.mobile,
        this.phone,
        this.address,
        this.statusId,
        this.jobNameId,
        this.divisionId,
        this.contractStartDate,
        this.startDate,
        this.contractPeriod,
        this.currencyId,
        this.annualVacDays,
        this.iBAN,
        this.barcode,
        this.basicSalary,
        this.contractEndDate,
        this.fileDescription,
        this.fileName,
        this.fileSize,
        this.fileType,
        this.paymentType,
        this.isSuperVisor,
        this.superVisorId,
        this.superVisorName,
        this.employeefiles,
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

  Employee.fromJson(Map<String, dynamic> json) {
    nationalityId = json['NationalityId'];
    userName = json['UserName'];
    nationalityName = json['NationalityName'];
    employeeNo = json['EmployeeNo'];
    gender = json['Gender'];
    jobId = json['JobId'];
    jobName = json['JobName'];
    jobTitle = json['JobTitle'];
    sectoionName = json['SectoionName'];
    sectoionId = json['SectoionId'];
    employeefileId = json['EmployeefileId'];
    dateOfStart = json['DateOfStart'];
    educationalStage = json['EducationalStage'];
    branch = json['Branch'];
    treasury = json['Treasury'];
    treasuryId = json['TreasuryId'];
    storage = json['Storage'];
    storageId = json['StorageId'];
    dealingWithCustomers = json['DealingWithCustomers'];
    dealingWithCustomersId = json['DealingWithCustomersId'];
    bankAccount = json['BankAccount'];
    bankAccountId = json['BankAccountId'];
    isSalesRepresentative = json['IsSalesRepresentative'];
    canShowLoans = json['CanShowLoans'];
    isCashier = json['IsCashier'];
    possibilityOfAddingDiscount = json['PossibilityOfAddingDiscount'];
    possibilityOfChangingThePrice = json['PossibilityOfChangingThePrice'];
    possibilityOfChangingPaymentType = json['PossibilityOfChangingPaymentType'];
    possibilityOfGiveBonus = json['PossibilityOfGiveBonus'];
    possibilityOfSaleByMinus = json['PossibilityOfSaleByMinus'];
    possibilityOfTransferByMinus = json['PossibilityOfTransferByMinus'];
    showEmpAsSalesMan = json['ShowEmpAsSalesMan'];
    firstName = json['FirstName'];
    secoundName = json['SecoundName'];
    lastName = json['LastName'];
    sNO = json['SNO'];
    title = json['Title'];
    maritalStatus = json['MaritalStatus'];
    identityType = json['IdentityType'];
    highestAcademicQualification = json['HighestAcademicQualification'];
    identityNumber = json['IdentityNumber'];
    specializationId = json['SpecializationId'];
    identityCreationDate = json['IdentityCreationDate'];
    identityEndDate = json['IdentityEndDate'];
    birthDate = json['BirthDate'];
    date = json['Date'];
    email = json['Email'];
    mobile = json['Mobile'];
    phone = json['Phone'];
    address = json['Address'];
    statusId = json['StatusId'];
    jobNameId = json['JobNameId'];
    divisionId = json['DivisionId'];
    contractStartDate = json['ContractStartDate'];
    startDate = json['StartDate'];
    contractPeriod = json['ContractPeriod'];
    currencyId = json['CurrencyId'];
    annualVacDays = json['AnnualVacDays'];
    iBAN = json['IBAN'];
    barcode = json['Barcode'];
    basicSalary = json['BasicSalary'];
    contractEndDate = json['ContractEndDate'];
    fileDescription = json['FileDescription'];
    fileName = json['FileName'];
    fileSize = json['FileSize'];
    fileType = json['FileType'];
    paymentType = json['PaymentType'];
    isSuperVisor = json['IsSuperVisor'];
    superVisorId = json['SuperVisorId'];
    superVisorName = json['SuperVisorName'];
    employeefiles = json['employeefiles'];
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
    data['NationalityId'] = this.nationalityId;
    data['UserName'] = this.userName;
    data['NationalityName'] = this.nationalityName;
    data['EmployeeNo'] = this.employeeNo;
    data['Gender'] = this.gender;
    data['JobId'] = this.jobId;
    data['JobName'] = this.jobName;
    data['JobTitle'] = this.jobTitle;
    data['SectoionName'] = this.sectoionName;
    data['SectoionId'] = this.sectoionId;
    data['EmployeefileId'] = this.employeefileId;
    data['DateOfStart'] = this.dateOfStart;
    data['EducationalStage'] = this.educationalStage;
    data['Branch'] = this.branch;
    data['Treasury'] = this.treasury;
    data['TreasuryId'] = this.treasuryId;
    data['Storage'] = this.storage;
    data['StorageId'] = this.storageId;
    data['DealingWithCustomers'] = this.dealingWithCustomers;
    data['DealingWithCustomersId'] = this.dealingWithCustomersId;
    data['BankAccount'] = this.bankAccount;
    data['BankAccountId'] = this.bankAccountId;
    data['IsSalesRepresentative'] = this.isSalesRepresentative;
    data['CanShowLoans'] = this.canShowLoans;
    data['IsCashier'] = this.isCashier;
    data['PossibilityOfAddingDiscount'] = this.possibilityOfAddingDiscount;
    data['PossibilityOfChangingThePrice'] = this.possibilityOfChangingThePrice;
    data['PossibilityOfChangingPaymentType'] =
        this.possibilityOfChangingPaymentType;
    data['PossibilityOfGiveBonus'] = this.possibilityOfGiveBonus;
    data['PossibilityOfSaleByMinus'] = this.possibilityOfSaleByMinus;
    data['PossibilityOfTransferByMinus'] = this.possibilityOfTransferByMinus;
    data['ShowEmpAsSalesMan'] = this.showEmpAsSalesMan;
    data['FirstName'] = this.firstName;
    data['SecoundName'] = this.secoundName;
    data['LastName'] = this.lastName;
    data['SNO'] = this.sNO;
    data['Title'] = this.title;
    data['MaritalStatus'] = this.maritalStatus;
    data['IdentityType'] = this.identityType;
    data['HighestAcademicQualification'] = this.highestAcademicQualification;
    data['IdentityNumber'] = this.identityNumber;
    data['SpecializationId'] = this.specializationId;
    data['IdentityCreationDate'] = this.identityCreationDate;
    data['IdentityEndDate'] = this.identityEndDate;
    data['BirthDate'] = this.birthDate;
    data['Date'] = this.date;
    data['Email'] = this.email;
    data['Mobile'] = this.mobile;
    data['Phone'] = this.phone;
    data['Address'] = this.address;
    data['StatusId'] = this.statusId;
    data['JobNameId'] = this.jobNameId;
    data['DivisionId'] = this.divisionId;
    data['ContractStartDate'] = this.contractStartDate;
    data['StartDate'] = this.startDate;
    data['ContractPeriod'] = this.contractPeriod;
    data['CurrencyId'] = this.currencyId;
    data['AnnualVacDays'] = this.annualVacDays;
    data['IBAN'] = this.iBAN;
    data['Barcode'] = this.barcode;
    data['BasicSalary'] = this.basicSalary;
    data['ContractEndDate'] = this.contractEndDate;
    data['FileDescription'] = this.fileDescription;
    data['FileName'] = this.fileName;
    data['FileSize'] = this.fileSize;
    data['FileType'] = this.fileType;
    data['PaymentType'] = this.paymentType;
    data['IsSuperVisor'] = this.isSuperVisor;
    data['SuperVisorId'] = this.superVisorId;
    data['SuperVisorName'] = this.superVisorName;
    data['employeefiles'] = this.employeefiles;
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
