class ScreenSettingsEmployee {
  int? employeeId;
  String? employeeName;
  int? screenSettingId;
  int? id;
  int? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  int? branchId;
  String? branchName;
  int? companyId;
  String? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  String? createdBy;
  bool? isUpdated;
  String? lastUpdatedBy;
  String? lastUpdatedDate;
  int? updatedCount;
  bool? isCanceled;
  int? cancelById;
  String? cancelBy;
  String? notes;
  String? cancelDate;
  int? modifyById;
  String? modifyByName;
  String? lastModifiedDate;
  int? modifyCount;
  String? updateFlag;

  ScreenSettingsEmployee({
    this.employeeId,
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
    this.updateFlag,
  });

  ScreenSettingsEmployee.fromJson(Map<String, dynamic> json) {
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
    final data = <String, dynamic>{};
    data['EmployeeId'] = employeeId;
    data['EmployeeName'] = employeeName;
    data['ScreenSettingId'] = screenSettingId;
    data['Id'] = id;
    data['No'] = no;
    data['Guid'] = guid;
    data['NameAr'] = nameAr;
    data['NameEn'] = nameEn;
    data['BranchId'] = branchId;
    data['BranchName'] = branchName;
    data['CompanyId'] = companyId;
    data['CompanyName'] = companyName;
    data['DocRefGuid'] = docRefGuid;
    data['IsActive'] = isActive;
    data['CreatedDate'] = createdDate;
    data['CreatedBy'] = createdBy;
    data['IsUpdated'] = isUpdated;
    data['LastUpdatedBy'] = lastUpdatedBy;
    data['LastUpdatedDate'] = lastUpdatedDate;
    data['UpdatedCount'] = updatedCount;
    data['IsCanceled'] = isCanceled;
    data['CancelById'] = cancelById;
    data['CancelBy'] = cancelBy;
    data['Notes'] = notes;
    data['CancelDate'] = cancelDate;
    data['ModifyById'] = modifyById;
    data['ModifyByName'] = modifyByName;
    data['LastModifiedDate'] = lastModifiedDate;
    data['ModifyCount'] = modifyCount;
    data['updateFlag'] = updateFlag;
    return data;
  }
}