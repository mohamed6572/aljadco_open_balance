class ClientInitModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  ClientInitObj? obj;
  dynamic errorMessage;

  ClientInitModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  ClientInitModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new ClientInitObj.fromJson(json['Obj']) : null;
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

class ClientInitObj {
  List<PricePolicy>? pricePolicy;
  List<Sales>? sales;
  List<ClientGroupManagment>? clientGroupManagment;
  ClientGroup? clientGroup;
  List<SupplierGroupManagment>? supplierGroupManagment;
  num? docNo;
  String? code;
  bool? prescriptionGlasses;
  bool? wbRealState;

  ClientInitObj(
      {this.pricePolicy,
        this.sales,
        this.clientGroupManagment,
        this.clientGroup,
        this.supplierGroupManagment,
        this.docNo,
        this.code,
        this.prescriptionGlasses,
        this.wbRealState});

  ClientInitObj.fromJson(Map<String, dynamic> json) {
    if (json['pricePolicy'] != null) {
      pricePolicy = <PricePolicy>[];
      json['pricePolicy'].forEach((v) {
        pricePolicy!.add(new PricePolicy.fromJson(v));
      });
    }
    if (json['Sales'] != null) {
      sales = <Sales>[];
      json['Sales'].forEach((v) {
        sales!.add(new Sales.fromJson(v));
      });
    }
    if (json['clientGroupManagment'] != null) {
      clientGroupManagment = <ClientGroupManagment>[];
      json['clientGroupManagment'].forEach((v) {
        clientGroupManagment!.add(new ClientGroupManagment.fromJson(v));
      });
    }
    clientGroup = json['clientGroup'] != null
        ? new ClientGroup.fromJson(json['clientGroup'])
        : null;
    if (json['supplierGroupManagment'] != null) {
      supplierGroupManagment = <SupplierGroupManagment>[];
      json['supplierGroupManagment'].forEach((v) {
        supplierGroupManagment!.add(new SupplierGroupManagment.fromJson(v));
      });
    }
    docNo = json['docNo'];
    code = json['code'];
    prescriptionGlasses = json['PrescriptionGlasses'];
    wbRealState = json['WbRealState'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    if (this.pricePolicy != null) {
      data['pricePolicy'] = this.pricePolicy!.map((v) => v.toJson()).toList();
    }
    if (this.sales != null) {
      data['Sales'] = this.sales!.map((v) => v.toJson()).toList();
    }
    if (this.clientGroupManagment != null) {
      data['clientGroupManagment'] =
          this.clientGroupManagment!.map((v) => v.toJson()).toList();
    }
    if (this.clientGroup != null) {
      data['clientGroup'] = this.clientGroup!.toJson();
    }
    if (this.supplierGroupManagment != null) {
      data['supplierGroupManagment'] =
          this.supplierGroupManagment!.map((v) => v.toJson()).toList();
    }
    data['docNo'] = this.docNo;
    data['code'] = this.code;
    data['PrescriptionGlasses'] = this.prescriptionGlasses;
    data['WbRealState'] = this.wbRealState;
    return data;
  }
}

class PricePolicy {
  num? pricePolicyId;
  String? pricePolicyName;
  num? groupId;
  dynamic groupName;
  num? listTypeId;
  dynamic listType;
  num? discount;
  dynamic priceListDetail;
  dynamic branches;
  dynamic priceListItemsgroups;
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

  PricePolicy(
      {this.pricePolicyId,
        this.pricePolicyName,
        this.groupId,
        this.groupName,
        this.listTypeId,
        this.listType,
        this.discount,
        this.priceListDetail,
        this.branches,
        this.priceListItemsgroups,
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

  PricePolicy.fromJson(Map<String, dynamic> json) {
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
    groupId = json['GroupId'];
    groupName = json['GroupName'];
    listTypeId = json['ListTypeId'];
    listType = json['ListType'];
    discount = json['Discount'];
    priceListDetail = json['PriceListDetail'];
    branches = json['Branches'];
    priceListItemsgroups = json['PriceListItemsgroups'];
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
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
    data['GroupId'] = this.groupId;
    data['GroupName'] = this.groupName;
    data['ListTypeId'] = this.listTypeId;
    data['ListType'] = this.listType;
    data['Discount'] = this.discount;
    data['PriceListDetail'] = this.priceListDetail;
    data['Branches'] = this.branches;
    data['PriceListItemsgroups'] = this.priceListItemsgroups;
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

class Sales {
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
  String? dealingWithCustomers;
  num? dealingWithCustomersId;
  dynamic bankAccount;
  num? bankAccountId;
  bool? isSalesRepresentative;
  bool? canShowLoans;
  bool? isCashier;
  bool? possibilityOfAddingDiscount;
  bool? possibilityOfChangingThePrice;
  bool? possibilityOfChangingPaymentType;
  bool? possibilityOfGiveBonus;
  bool? possibilityOfSaleByMinus;
  bool? possibilityOfTransferByMinus;
  bool? showEmpAsSalesMan;
  String? firstName;
  String? secoundName;
  dynamic lastName;
  num? sNO;
  dynamic title;
  num? maritalStatus;
  num? identityType;
  num? highestAcademicQualification;
  String? identityNumber;
  num? specializationId;
  String? identityCreationDate;
  String? identityEndDate;
  String? birthDate;
  String? date;
  dynamic email;
  String? mobile;
  dynamic phone;
  dynamic address;
  num? statusId;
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
  bool? isSuperVisor;
  num? superVisorId;
  String? superVisorName;
  dynamic employeefiles;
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

  Sales(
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

  Sales.fromJson(Map<String, dynamic> json) {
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

class ClientGroupManagment {
  String? parentName;
  String? groupCode;
  dynamic parentCode;
  num? parentId;
  num? pricePolicyId;
  dynamic pricePolicyName;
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

  ClientGroupManagment(
      {this.parentName,
        this.groupCode,
        this.parentCode,
        this.parentId,
        this.pricePolicyId,
        this.pricePolicyName,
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

  ClientGroupManagment.fromJson(Map<String, dynamic> json) {
    parentName = json['ParentName'];
    groupCode = json['GroupCode'];
    parentCode = json['ParentCode'];
    parentId = json['ParentId'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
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
    data['ParentName'] = this.parentName;
    data['GroupCode'] = this.groupCode;
    data['ParentCode'] = this.parentCode;
    data['ParentId'] = this.parentId;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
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

class ClientGroup {
  String? parentName;
  dynamic groupCode;
  dynamic parentCode;
  num? parentId;
  num? pricePolicyId;
  dynamic pricePolicyName;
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
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  ClientGroup(
      {this.parentName,
        this.groupCode,
        this.parentCode,
        this.parentId,
        this.pricePolicyId,
        this.pricePolicyName,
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

  ClientGroup.fromJson(Map<String, dynamic> json) {
    parentName = json['ParentName'];
    groupCode = json['GroupCode'];
    parentCode = json['ParentCode'];
    parentId = json['ParentId'];
    pricePolicyId = json['PricePolicyId'];
    pricePolicyName = json['PricePolicyName'];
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
    data['ParentName'] = this.parentName;
    data['GroupCode'] = this.groupCode;
    data['ParentCode'] = this.parentCode;
    data['ParentId'] = this.parentId;
    data['PricePolicyId'] = this.pricePolicyId;
    data['PricePolicyName'] = this.pricePolicyName;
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

class SupplierGroupManagment {
  String? parentName;
  dynamic parentCode;
  String? groupCode;
  num? parentId;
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
  dynamic notes;
  String? cancelDate;
  dynamic modifyById;
  dynamic modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic updateFlag;

  SupplierGroupManagment(
      {this.parentName,
        this.parentCode,
        this.groupCode,
        this.parentId,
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

  SupplierGroupManagment.fromJson(Map<String, dynamic> json) {
    parentName = json['ParentName'];
    parentCode = json['ParentCode'];
    groupCode = json['GroupCode'];
    parentId = json['ParentId'];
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
    data['ParentName'] = this.parentName;
    data['ParentCode'] = this.parentCode;
    data['GroupCode'] = this.groupCode;
    data['ParentId'] = this.parentId;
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
