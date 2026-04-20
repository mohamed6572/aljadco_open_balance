

class ViewActions {
  int? roleScreenId;
  String? roleScreenName;
  int? parentNo;
  bool? visible;
  int? action;
  int? id;
  int? no;
  String? guid;
  String? nameAr;
  String? nameEn;
  int? branchId;
  Null? branchName;
  int? companyId;
  Null? companyName;
  String? docRefGuid;
  bool? isActive;
  String? createdDate;
  Null? createdBy;
  bool? isUpdated;
  Null? lastUpdatedBy;
  String? lastUpdatedDate;
  int? updatedCount;
  bool? isCanceled;
  int? cancelById;
  Null? cancelBy;
  String? notes;
  String? cancelDate;
  Null? modifyById;
  Null? modifyByName;
  String? lastModifiedDate;
  int? modifyCount;
  Null? updateFlag;

  ViewActions(
      {this.roleScreenId,
        this.roleScreenName,
        this.parentNo,
        this.visible,
        this.action,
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

  ViewActions.fromJson(Map<String, dynamic> json) {
    roleScreenId = json['RoleScreenId'];
    roleScreenName = json['RoleScreenName'];
    parentNo = json['ParentNo'];
    visible = json['Visible'];
    action = json['Action'];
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

}
