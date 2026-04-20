class SalesPersonModel {
  bool? isSuccess;
  num? statusCode;
  dynamic message;
  List<SalesPersonObj>? obj;
  dynamic errorMessage;

  SalesPersonModel(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  SalesPersonModel.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    if (json['Obj'] != null) {
      obj = <SalesPersonObj>[];
      json['Obj'].forEach((v) {
        obj!.add(new SalesPersonObj.fromJson(v));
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

class SalesPersonObj {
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
  bool? isCashier;
  bool? possibilityOfAddingDiscount;
  bool? possibilityOfChangingThePrice;
  bool? possibilityOfChangingPaymentType;
  bool? possibilityOfGiveBonus;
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

  SalesPersonObj(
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
        this.isCashier,
        this.possibilityOfAddingDiscount,
        this.possibilityOfChangingThePrice,
        this.possibilityOfChangingPaymentType,
        this.possibilityOfGiveBonus,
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

  SalesPersonObj.fromJson(Map<String, dynamic> json) {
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
    isCashier = json['IsCashier'];
    possibilityOfAddingDiscount = json['PossibilityOfAddingDiscount'];
    possibilityOfChangingThePrice = json['PossibilityOfChangingThePrice'];
    possibilityOfChangingPaymentType = json['PossibilityOfChangingPaymentType'];
    possibilityOfGiveBonus = json['PossibilityOfGiveBonus'];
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
    data['IsCashier'] = this.isCashier;
    data['PossibilityOfAddingDiscount'] = this.possibilityOfAddingDiscount;
    data['PossibilityOfChangingThePrice'] = this.possibilityOfChangingThePrice;
    data['PossibilityOfChangingPaymentType'] =
        this.possibilityOfChangingPaymentType;
    data['PossibilityOfGiveBonus'] = this.possibilityOfGiveBonus;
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
