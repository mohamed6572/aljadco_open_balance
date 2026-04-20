class TransactionInitModel {
  bool? success;
  dynamic? message;
  TransactionInitData? data;

  TransactionInitModel({this.success, this.message, this.data});

  TransactionInitModel.fromJson(Map<String, dynamic> json) {
    success = json['Success'];
    message = json['Message'];
    data = json['Data'] != null ? new TransactionInitData.fromJson(json['Data']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['Success'] = this.success;
    data['Message'] = this.message;
    if (this.data != null) {
      data['Data'] = this.data!.toJson();
    }
    return data;
  }
}

class TransactionInitData {
  bool? isSuccess;
  num? statusCode;
  dynamic? message;
  TransactionInitObj? obj;
  dynamic? errorMessage;

  TransactionInitData(
      {this.isSuccess,
        this.statusCode,
        this.message,
        this.obj,
        this.errorMessage});

  TransactionInitData.fromJson(Map<String, dynamic> json) {
    isSuccess = json['IsSuccess'];
    statusCode = json['StatusCode'];
    message = json['Message'];
    obj = json['Obj'] != null ? new TransactionInitObj.fromJson(json['Obj']) : null;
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

class TransactionInitObj {
  num? docNo;
  Employee? employee;
  List<Treasuries>? treasuries;
  List<Banks>? banks;
  List<CostCenters>? costCenters;
  List<Currencyies>? currencyies;
  MaiBranch? maiBranch;
  List<BankInMainBranch>? bankInMainBranch;
  List<TreasuryInMainBranch>? treasuryInMainBranch;
  List<Suppliers>? suppliers;
  List<Clients>? clients;
  List<String>? detailsColumns;

  TransactionInitObj(
      {this.docNo,
        this.employee,
        this.treasuries,
        this.banks,
        this.costCenters,
        this.currencyies,
        this.maiBranch,
        this.bankInMainBranch,
        this.treasuryInMainBranch,
        this.suppliers,
        this.clients,
        this.detailsColumns});

  TransactionInitObj.fromJson(Map<String, dynamic> json) {
    docNo = json['docNo'];
    employee = json['employee'] != null
        ? new Employee.fromJson(json['employee'])
        : null;
    if (json['treasuries'] != null) {
      treasuries = <Treasuries>[];
      json['treasuries'].forEach((v) {
        treasuries!.add(new Treasuries.fromJson(v));
      });
    }
    if (json['Banks'] != null) {
      banks = <Banks>[];
      json['Banks'].forEach((v) {
        banks!.add(new Banks.fromJson(v));
      });
    }
    if (json['CostCenters'] != null) {
      costCenters = <CostCenters>[];
      json['CostCenters'].forEach((v) {
        costCenters!.add(new CostCenters.fromJson(v));
      });
    }
    if (json['Currencyies'] != null) {
      currencyies = <Currencyies>[];
      json['Currencyies'].forEach((v) {
        currencyies!.add(new Currencyies.fromJson(v));
      });
    }
    maiBranch = json['maiBranch'] != null
        ? new MaiBranch.fromJson(json['maiBranch'])
        : null;
    if (json['BankInMainBranch'] != null) {
      bankInMainBranch = <BankInMainBranch>[];
      json['BankInMainBranch'].forEach((v) {
        bankInMainBranch!.add(new BankInMainBranch.fromJson(v));
      });
    }
    if (json['TreasuryInMainBranch'] != null) {
      treasuryInMainBranch = <TreasuryInMainBranch>[];
      json['TreasuryInMainBranch'].forEach((v) {
        treasuryInMainBranch!.add(new TreasuryInMainBranch.fromJson(v));
      });
    }
    if (json['Suppliers'] != null) {
      suppliers = <Suppliers>[];
      json['Suppliers'].forEach((v) {
        suppliers!.add(new Suppliers.fromJson(v));
      });
    }
    if (json['Clients'] != null) {
      clients = <Clients>[];
      json['Clients'].forEach((v) {
        clients!.add(new Clients.fromJson(v));
      });
    }
    detailsColumns = json['DetailsColumns'].cast<String>();
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
    data['docNo'] = this.docNo;
    if (this.employee != null) {
      data['employee'] = this.employee!.toJson();
    }
    if (this.treasuries != null) {
      data['treasuries'] = this.treasuries!.map((v) => v.toJson()).toList();
    }
    if (this.banks != null) {
      data['Banks'] = this.banks!.map((v) => v.toJson()).toList();
    }
    if (this.costCenters != null) {
      data['CostCenters'] = this.costCenters!.map((v) => v.toJson()).toList();
    }
    if (this.currencyies != null) {
      data['Currencyies'] = this.currencyies!.map((v) => v.toJson()).toList();
    }
    if (this.maiBranch != null) {
      data['maiBranch'] = this.maiBranch!.toJson();
    }
    if (this.bankInMainBranch != null) {
      data['BankInMainBranch'] =
          this.bankInMainBranch!.map((v) => v.toJson()).toList();
    }
    if (this.treasuryInMainBranch != null) {
      data['TreasuryInMainBranch'] =
          this.treasuryInMainBranch!.map((v) => v.toJson()).toList();
    }
    if (this.suppliers != null) {
      data['Suppliers'] = this.suppliers!.map((v) => v.toJson()).toList();
    }
    if (this.clients != null) {
      data['Clients'] = this.clients!.map((v) => v.toJson()).toList();
    }
    data['DetailsColumns'] = this.detailsColumns;
    return data;
  }
}

class Employee {
  num? nationalityId;
  String? userName;
  dynamic? nationalityName;
  dynamic? employeeNo;
  num? gender;
  num? jobId;
  dynamic? jobName;
  dynamic? jobTitle;
  dynamic? sectoionName;
  num? sectoionId;
  num? employeefileId;
  dynamic? employeefiles;
  String? dateOfStart;
  dynamic? educationalStage;
  dynamic? branch;
  dynamic? treasury;
  num? treasuryId;
  dynamic? storage;
  num? storageId;
  String? dealingWithCustomers;
  num? dealingWithCustomersId;
  dynamic? bankAccount;
  num? bankAccountId;
  bool? isSalesRepresentative;
  bool? isCashier;
  bool? possibilityOfAddingDiscount;
  bool? possibilityOfChangingThePrice;
  dynamic? firstName;
  dynamic? secoundName;
  dynamic? lastName;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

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
        this.employeefiles,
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
        this.firstName,
        this.secoundName,
        this.lastName,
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
    employeefiles = json['employeefiles'];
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
    firstName = json['FirstName'];
    secoundName = json['SecoundName'];
    lastName = json['LastName'];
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
    data['employeefiles'] = this.employeefiles;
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
    data['FirstName'] = this.firstName;
    data['SecoundName'] = this.secoundName;
    data['LastName'] = this.lastName;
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
  dynamic? accountName;
  bool? isTreasury;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  Treasuries(
      {this.accountId,
        this.accountGuid,
        this.accountName,
        this.isTreasury,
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

class Banks {
  String? code;
  num? tBL025ID;
  String? accountGuide;
  dynamic? accountNo;
  bool? isBank;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  String? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  Banks(
      {this.code,
        this.tBL025ID,
        this.accountGuide,
        this.accountNo,
        this.isBank,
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

  Banks.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    tBL025ID = json['TBL025ID'];
    accountGuide = json['AccountGuide'];
    accountNo = json['AccountNo'];
    isBank = json['IsBank'];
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
    data['TBL025ID'] = this.tBL025ID;
    data['AccountGuide'] = this.accountGuide;
    data['AccountNo'] = this.accountNo;
    data['IsBank'] = this.isBank;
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

class CostCenters {
  num? classs;
  String? cardCode;
  num? tBL005ID;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  String? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  String? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  CostCenters(
      {this.classs,
        this.cardCode,
        this.tBL005ID,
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

  CostCenters.fromJson(Map<String, dynamic> json) {
    classs = json['Class'];
    cardCode = json['CardCode'];
    tBL005ID = json['TBL005ID'];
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
    data['Class'] = this.classs;
    data['CardCode'] = this.cardCode;
    data['TBL005ID'] = this.tBL005ID;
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

class Currencyies {
  bool? isDefault;
  num? faka;
  dynamic? code;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  Currencyies(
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

  Currencyies.fromJson(Map<String, dynamic> json) {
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

class MaiBranch {
  dynamic? branchLogo;
  dynamic? branchSignature;
  String? phoneNo;
  String? commercialNo;
  bool? roundToTwoNumbers;
  String? taxNo;
  String? roomNo;
  String? postalZone;
  String? postalBox;
  String? nationalAddress;
  dynamic? address;
  num? invoiceThem;
  dynamic? invoiceThemList;
  num? tBL005ID;
  num? barCodeStart;
  num? barCodeLength;
  num? qtyStart;
  num? qtyLength;
  num? qtySeparator;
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
  dynamic? industry;
  num? environmentMode;
  dynamic? oTP;
  bool? sellingWithPricePolicy;
  num? pricePolicyId;
  dynamic? pricePolicyName;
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
  dynamic? licenseNo;
  bool? hideNotesSale;
  bool? hideBalanceBuyOffer;
  bool? hideBalanceBuyOffer2;
  bool? hideDateArrivalBuyOffer;
  num? activityType;
  dynamic? saleSymbole;
  num? saleNumber;
  dynamic? buySymbole;
  num? buyNumber;
  dynamic? transferSymbole;
  num? transferNumber;
  dynamic? treasurInSymbole;
  num? treasurInNumber;
  dynamic? treasurOutSymbole;
  num? treasurOutNumber;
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
  dynamic? sealUrl;
  dynamic? signatureUrl;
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
  dynamic? approvalBasedEmployees;
  dynamic? approvalMangers;
  bool? cycleItemOutApprovalSaleInvoiceS;
  num? approvalItemOutTypeManngerSales;
  bool? cycleItemOutApprovalBuyInvoice;
  num? approvalItemOutTypeManngerBuys;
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
  dynamic? printNotesSaleInv;
  dynamic? printAdressSaleInv;
  bool? printItemColSaleInv;
  bool? printColumSaleInv;
  bool? printUnitColSaleInv;
  bool? printSQColSaleInv;
  bool? printDiscountColSaleInv;
  bool? printVatColSaleInv;
  bool? printItemUnitSeprationColSaleInv;
  bool? contousInventory;
  bool? showStoreOnLevelReturnSales;
  num? actTreeTo;
  num? actTreeFrom;
  dynamic? columns;
  dynamic? branchColumns;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  String? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  String? notes;
  String? cancelDate;
  dynamic? modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  MaiBranch(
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

  MaiBranch.fromJson(Map<String, dynamic> json) {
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

class Suppliers {
  dynamic? priceType;
  dynamic? docNo;
  dynamic? supplierCode;
  num? priceTypeId;
  dynamic? handlingStatus;
  bool? vatClient;
  num? handlingStatusId;
  num? forwardSaleId;
  dynamic? whatsApp;
  dynamic? forwardSale;
  num? discountPercentage;
  dynamic? privateCoding;
  dynamic? branch;
  num? branchId;
  dynamic? representative;
  num? representativeId;
  dynamic? email;
  dynamic? address;
  dynamic? area;
  num? areaId;
  dynamic? suppliersClassification;
  num? suppliersClassificationId;
  dynamic? suppliersGroup;
  num? suppliersGroupId;
  dynamic? webSite;
  dynamic? faceBook;
  dynamic? phone1;
  dynamic? phone2;
  dynamic? phone3;
  dynamic? phone4;
  dynamic? mobile1;
  dynamic? mobile2;
  dynamic? mobile3;
  dynamic? mobile4;
  String? firstTransaction;
  num? nationalId;
  num? numberOfCritedDayes;
  dynamic? notesOfCritedConditions;
  num? paymentCount;
  dynamic? taxNo;
  dynamic? commercialNo;
  dynamic? phoneNo;
  num? tBL016ID;
  num? defaultDiscPer;
  num? totalSales;
  num? totalCash;
  num? totalDebt;
  num? debt;
  bool? isSubSupplier;
  num? mainSupplierId;
  dynamic? mainSupplier;
  dynamic? nationalAddress;
  dynamic? specialNumber;
  dynamic? street;
  dynamic? district;
  dynamic? governorate;
  bool? supplierAsClient;
  num? clientGroups;
  num? clientIdRef;
  bool? isSupplier;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  Suppliers(
      {this.priceType,
        this.docNo,
        this.supplierCode,
        this.priceTypeId,
        this.handlingStatus,
        this.vatClient,
        this.handlingStatusId,
        this.forwardSaleId,
        this.whatsApp,
        this.forwardSale,
        this.discountPercentage,
        this.privateCoding,
        this.branch,
        this.branchId,
        this.representative,
        this.representativeId,
        this.email,
        this.address,
        this.area,
        this.areaId,
        this.suppliersClassification,
        this.suppliersClassificationId,
        this.suppliersGroup,
        this.suppliersGroupId,
        this.webSite,
        this.faceBook,
        this.phone1,
        this.phone2,
        this.phone3,
        this.phone4,
        this.mobile1,
        this.mobile2,
        this.mobile3,
        this.mobile4,
        this.firstTransaction,
        this.nationalId,
        this.numberOfCritedDayes,
        this.notesOfCritedConditions,
        this.paymentCount,
        this.taxNo,
        this.commercialNo,
        this.phoneNo,
        this.tBL016ID,
        this.defaultDiscPer,
        this.totalSales,
        this.totalCash,
        this.totalDebt,
        this.debt,
        this.isSubSupplier,
        this.mainSupplierId,
        this.mainSupplier,
        this.nationalAddress,
        this.specialNumber,
        this.street,
        this.district,
        this.governorate,
        this.supplierAsClient,
        this.clientGroups,
        this.clientIdRef,
        this.isSupplier,
        this.id,
        this.no,
        this.guid,
        this.nameAr,
        this.nameEn,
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

  Suppliers.fromJson(Map<String, dynamic> json) {
    priceType = json['PriceType'];
    docNo = json['DocNo'];
    supplierCode = json['SupplierCode'];
    priceTypeId = json['PriceTypeId'];
    handlingStatus = json['handlingStatus'];
    vatClient = json['VatClient'];
    handlingStatusId = json['handlingStatusId'];
    forwardSaleId = json['ForwardSaleId'];
    whatsApp = json['WhatsApp'];
    forwardSale = json['ForwardSale'];
    discountPercentage = json['DiscountPercentage'];
    privateCoding = json['PrivateCoding'];
    branch = json['Branch'];
    branchId = json['BranchId'];
    representative = json['Representative'];
    representativeId = json['RepresentativeId'];
    email = json['Email'];
    address = json['Address'];
    area = json['Area'];
    areaId = json['AreaId'];
    suppliersClassification = json['SuppliersClassification'];
    suppliersClassificationId = json['SuppliersClassificationId'];
    suppliersGroup = json['SuppliersGroup'];
    suppliersGroupId = json['SuppliersGroupId'];
    webSite = json['WebSite'];
    faceBook = json['FaceBook'];
    phone1 = json['Phone1'];
    phone2 = json['Phone2'];
    phone3 = json['Phone3'];
    phone4 = json['Phone4'];
    mobile1 = json['Mobile1'];
    mobile2 = json['Mobile2'];
    mobile3 = json['Mobile3'];
    mobile4 = json['Mobile4'];
    firstTransaction = json['FirstTransaction'];
    nationalId = json['NationalId'];
    numberOfCritedDayes = json['NumberOfCritedDayes'];
    notesOfCritedConditions = json['NotesOfCritedConditions'];
    paymentCount = json['PaymentCount'];
    taxNo = json['TaxNo'];
    commercialNo = json['CommercialNo'];
    phoneNo = json['PhoneNo'];
    tBL016ID = json['TBL016ID'];
    defaultDiscPer = json['DefaultDiscPer'];
    totalSales = json['TotalSales'];
    totalCash = json['TotalCash'];
    totalDebt = json['TotalDebt'];
    debt = json['Debt'];
    isSubSupplier = json['IsSubSupplier'];
    mainSupplierId = json['MainSupplierId'];
    mainSupplier = json['MainSupplier'];
    nationalAddress = json['NationalAddress'];
    specialNumber = json['SpecialNumber'];
    street = json['Street'];
    district = json['District'];
    governorate = json['Governorate'];
    supplierAsClient = json['SupplierAsClient'];
    clientGroups = json['ClientGroups'];
    clientIdRef = json['ClientIdRef'];
    isSupplier = json['IsSupplier'];
    id = json['Id'];
    no = json['No'];
    guid = json['Guid'];
    nameAr = json['NameAr'];
    nameEn = json['NameEn'];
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
    data['PriceType'] = this.priceType;
    data['DocNo'] = this.docNo;
    data['SupplierCode'] = this.supplierCode;
    data['PriceTypeId'] = this.priceTypeId;
    data['handlingStatus'] = this.handlingStatus;
    data['VatClient'] = this.vatClient;
    data['handlingStatusId'] = this.handlingStatusId;
    data['ForwardSaleId'] = this.forwardSaleId;
    data['WhatsApp'] = this.whatsApp;
    data['ForwardSale'] = this.forwardSale;
    data['DiscountPercentage'] = this.discountPercentage;
    data['PrivateCoding'] = this.privateCoding;
    data['Branch'] = this.branch;
    data['BranchId'] = this.branchId;
    data['Representative'] = this.representative;
    data['RepresentativeId'] = this.representativeId;
    data['Email'] = this.email;
    data['Address'] = this.address;
    data['Area'] = this.area;
    data['AreaId'] = this.areaId;
    data['SuppliersClassification'] = this.suppliersClassification;
    data['SuppliersClassificationId'] = this.suppliersClassificationId;
    data['SuppliersGroup'] = this.suppliersGroup;
    data['SuppliersGroupId'] = this.suppliersGroupId;
    data['WebSite'] = this.webSite;
    data['FaceBook'] = this.faceBook;
    data['Phone1'] = this.phone1;
    data['Phone2'] = this.phone2;
    data['Phone3'] = this.phone3;
    data['Phone4'] = this.phone4;
    data['Mobile1'] = this.mobile1;
    data['Mobile2'] = this.mobile2;
    data['Mobile3'] = this.mobile3;
    data['Mobile4'] = this.mobile4;
    data['FirstTransaction'] = this.firstTransaction;
    data['NationalId'] = this.nationalId;
    data['NumberOfCritedDayes'] = this.numberOfCritedDayes;
    data['NotesOfCritedConditions'] = this.notesOfCritedConditions;
    data['PaymentCount'] = this.paymentCount;
    data['TaxNo'] = this.taxNo;
    data['CommercialNo'] = this.commercialNo;
    data['PhoneNo'] = this.phoneNo;
    data['TBL016ID'] = this.tBL016ID;
    data['DefaultDiscPer'] = this.defaultDiscPer;
    data['TotalSales'] = this.totalSales;
    data['TotalCash'] = this.totalCash;
    data['TotalDebt'] = this.totalDebt;
    data['Debt'] = this.debt;
    data['IsSubSupplier'] = this.isSubSupplier;
    data['MainSupplierId'] = this.mainSupplierId;
    data['MainSupplier'] = this.mainSupplier;
    data['NationalAddress'] = this.nationalAddress;
    data['SpecialNumber'] = this.specialNumber;
    data['Street'] = this.street;
    data['District'] = this.district;
    data['Governorate'] = this.governorate;
    data['SupplierAsClient'] = this.supplierAsClient;
    data['ClientGroups'] = this.clientGroups;
    data['ClientIdRef'] = this.clientIdRef;
    data['IsSupplier'] = this.isSupplier;
    data['Id'] = this.id;
    data['No'] = this.no;
    data['Guid'] = this.guid;
    data['NameAr'] = this.nameAr;
    data['NameEn'] = this.nameEn;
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

class Clients {
  dynamic? taxNo;
  dynamic? clientCode;
  dynamic? docNo;
  dynamic? commercialNo;
  bool? vatClient;
  dynamic? isDefault;
  dynamic? phoneNo;
  dynamic? address;
  num? tBL016ID;
  num? defaultDiscPer;
  num? totalSales;
  num? totalCash;
  num? totalDebt;
  num? debt;
  dynamic? privateCoding;
  num? priceType;
  num? handlingCondition;
  num? termSale;
  num? delegate;
  num? region;
  num? customerRatings;
  num? customerGroups;
  dynamic? customerGroupName;
  dynamic? nationalID;
  String? firstDate;
  num? creditDays;
  num? batchesNumber;
  dynamic? creditNotes;
  num? salesManId;
  dynamic? salesManName;
  num? pricePolicyId;
  dynamic? pricePolicyName;
  bool? isSubClient;
  num? mainClientId;
  dynamic? mainClientName;
  dynamic? nationalAddress;
  dynamic? specialNumber;
  dynamic? street;
  dynamic? district;
  dynamic? governorate;
  dynamic? mainCode;
  bool? excelflag;
  bool? isCollectTypeByInvoice;
  bool? clientAsSupplier;
  num? supplierGroups;
  dynamic? email;
  dynamic? facebook;
  dynamic? whatsapp;
  dynamic? website;
  dynamic? latitude;
  dynamic? longitude;
  bool? isMobile;
  bool? isClient;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  Clients(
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

  Clients.fromJson(Map<String, dynamic> json) {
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
}

class BankInMainBranch {
  String? code;
  num? tBL025ID;
  String? accountGuide;
  dynamic? accountNo;
  bool? isBank;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  num? branchId;
  String? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  BankInMainBranch(
      {this.code,
        this.tBL025ID,
        this.accountGuide,
        this.accountNo,
        this.isBank,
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

  BankInMainBranch.fromJson(Map<String, dynamic> json) {
    code = json['Code'];
    tBL025ID = json['TBL025ID'];
    accountGuide = json['AccountGuide'];
    accountNo = json['AccountNo'];
    isBank = json['IsBank'];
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
    data['TBL025ID'] = this.tBL025ID;
    data['AccountGuide'] = this.accountGuide;
    data['AccountNo'] = this.accountNo;
    data['IsBank'] = this.isBank;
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

class TreasuryInMainBranch {
  num? accountId;
  String? accountGuid;
  dynamic? accountName;
  bool? isTreasury;
  num? id;
  num? no;
  String? guid;
  String? nameAr;
  dynamic? nameEn;
  num? branchId;
  dynamic? branchName;
  num? companyId;
  dynamic? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  dynamic? createdBy;
  bool? isUpdated;
  dynamic? lastUpdatedBy;
  String? lastUpdatedDate;
  num? updatedCount;
  bool? isCanceled;
  num? cancelById;
  dynamic? cancelBy;
  dynamic? notes;
  String? cancelDate;
  dynamic? modifyById;
  dynamic? modifyByName;
  String? lastModifiedDate;
  num? modifyCount;
  dynamic? updateFlag;

  TreasuryInMainBranch(
      {this.accountId,
        this.accountGuid,
        this.accountName,
        this.isTreasury,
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

  TreasuryInMainBranch.fromJson(Map<String, dynamic> json) {
    accountId = json['AccountId'];
    accountGuid = json['AccountGuid'];
    accountName = json['AccountName'];
    isTreasury = json['IsTreasury'];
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
