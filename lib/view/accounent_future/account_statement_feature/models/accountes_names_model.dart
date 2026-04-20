class AccountNamesModel {
  final bool? isSuccess;
  final int? statusCode;
  final String? message;
  final List<AccountName>? obj;
  final String? errorMessage;

  AccountNamesModel({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory AccountNamesModel.fromJson(Map<String, dynamic> json) {
    return AccountNamesModel(
      isSuccess: json['IsSuccess'] as bool?,
      statusCode: json['StatusCode'] as int?,
      message: json['Message'] as String?,
      obj: json['Obj'] != null
          ? (json['Obj'] as List)
          .map((e) => AccountName.fromJson(e as Map<String, dynamic>))
          .toList()
          : null,
      errorMessage: json['ErrorMessage'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (isSuccess != null) data['IsSuccess'] = isSuccess;
    if (statusCode != null) data['StatusCode'] = statusCode;
    if (message != null) data['Message'] = message;
    if (obj != null) data['Obj'] = obj!.map((e) => e.toJson()).toList();
    if (errorMessage != null) data['ErrorMessage'] = errorMessage;
    return data;
  }

  AccountNamesModel copyWith({
    bool? isSuccess,
    int? statusCode,
    String? message,
    List<AccountName>? obj,
    String? errorMessage,
  }) {
    return AccountNamesModel(
      isSuccess: isSuccess ?? this.isSuccess,
      statusCode: statusCode ?? this.statusCode,
      message: message ?? this.message,
      obj: obj ?? this.obj,
      errorMessage: errorMessage ?? this.errorMessage,
    );
  }
}

class AccountName {
  final String? accCode;
  final int? accClass;
  final int? endAcc;
  final String? endAccName;
  final String? parentName;
  final String? parentCode;
  final int? parentId;
  final String? accCodeManual;
  final int? drOrCr;
  final int? glType;
  final bool? isCostCenter;
  final int? customSort;
  final bool? isAcctree;
  final int? level;
  final int? tbl004Id;
  final bool? isCanNotUse;
  final int? id;
  final int? no;
  final String? guid;
  final String? nameAr;
  final String? nameEn;
  final int? branchId;
  final String? branchName;
  final int? companyId;
  final String? companyName;
  final String? docRefGuid;
  final bool? isActive;
  final String? createdDate;
  final String? createdBy;
  final bool? isUpdated;
  final String? lastUpdatedBy;
  final String? lastUpdatedDate;
  final int? updatedCount;
  final bool? isCanceled;
  final int? cancelById;
  final String? cancelBy;
  final String? notes;
  final String? cancelDate;
  final int? modifyById;
  final String? modifyByName;
  final String? lastModifiedDate;
  final int? modifyCount;
  final String? updateFlag;

  AccountName({
    this.accCode,
    this.accClass,
    this.endAcc,
    this.endAccName,
    this.parentName,
    this.parentCode,
    this.parentId,
    this.accCodeManual,
    this.drOrCr,
    this.glType,
    this.isCostCenter,
    this.customSort,
    this.isAcctree,
    this.level,
    this.tbl004Id,
    this.isCanNotUse,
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

  factory AccountName.fromJson(Map<String, dynamic> json) {
    return AccountName(
      accCode: json['AccCode'] as String?,
      accClass: json['AccClass'] as int?,
      endAcc: json['EndAcc'] as int?,
      endAccName: json['EndAccName'] as String?,
      parentName: json['ParentName'] as String?,
      parentCode: json['ParentCode'] as String?,
      parentId: json['ParentId'] as int?,
      accCodeManual: json['AccCodeManual'] as String?,
      drOrCr: json['DrOrCr'] as int?,
      glType: json['GLType'] as int?,
      isCostCenter: json['IsCostCenter'] as bool?,
      customSort: json['CustomSort'] as int?,
      isAcctree: json['IsAcctree'] as bool?,
      level: json['Level'] as int?,
      tbl004Id: json['TBL004ID'] as int?,
      isCanNotUse: json['IsCanNotUse'] as bool?,
      id: json['Id'] as int?,
      no: json['No'] as int?,
      guid: json['Guid'] as String?,
      nameAr: json['NameAr'] as String?,
      nameEn: json['NameEn'] as String?,
      branchId: json['BranchId'] as int?,
      branchName: json['BranchName'] as String?,
      companyId: json['CompanyId'] as int?,
      companyName: json['CompanyName'] as String?,
      docRefGuid: json['DocRefGuid'] as String?,
      isActive: json['IsActive'] as bool?,
      createdDate: json['CreatedDate'] as String?,
      createdBy: json['CreatedBy'] as String?,
      isUpdated: json['IsUpdated'] as bool?,
      lastUpdatedBy: json['LastUpdatedBy'] as String?,
      lastUpdatedDate: json['LastUpdatedDate'] as String?,
      updatedCount: json['UpdatedCount'] as int?,
      isCanceled: json['IsCanceled'] as bool?,
      cancelById: json['CancelById'] as int?,
      cancelBy: json['CancelBy'] as String?,
      notes: json['Notes'] as String?,
      cancelDate: json['CancelDate'] as String?,
      modifyById: json['ModifyById'] as int?,
      modifyByName: json['ModifyByName'] as String?,
      lastModifiedDate: json['LastModifiedDate'] as String?,
      modifyCount: json['ModifyCount'] as int?,
      updateFlag: json['updateFlag'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (accCode != null) data['AccCode'] = accCode;
    if (accClass != null) data['AccClass'] = accClass;
    if (endAcc != null) data['EndAcc'] = endAcc;
    if (endAccName != null) data['EndAccName'] = endAccName;
    if (parentName != null) data['ParentName'] = parentName;
    if (parentCode != null) data['ParentCode'] = parentCode;
    if (parentId != null) data['ParentId'] = parentId;
    if (accCodeManual != null) data['AccCodeManual'] = accCodeManual;
    if (drOrCr != null) data['DrOrCr'] = drOrCr;
    if (glType != null) data['GLType'] = glType;
    if (isCostCenter != null) data['IsCostCenter'] = isCostCenter;
    if (customSort != null) data['CustomSort'] = customSort;
    if (isAcctree != null) data['IsAcctree'] = isAcctree;
    if (level != null) data['Level'] = level;
    if (tbl004Id != null) data['TBL004ID'] = tbl004Id;
    if (isCanNotUse != null) data['IsCanNotUse'] = isCanNotUse;
    if (id != null) data['Id'] = id;
    if (no != null) data['No'] = no;
    if (guid != null) data['Guid'] = guid;
    if (nameAr != null) data['NameAr'] = nameAr;
    if (nameEn != null) data['NameEn'] = nameEn;
    if (branchId != null) data['BranchId'] = branchId;
    if (branchName != null) data['BranchName'] = branchName;
    if (companyId != null) data['CompanyId'] = companyId;
    if (companyName != null) data['CompanyName'] = companyName;
    if (docRefGuid != null) data['DocRefGuid'] = docRefGuid;
    if (isActive != null) data['IsActive'] = isActive;
    if (createdDate != null) data['CreatedDate'] = createdDate;
    if (createdBy != null) data['CreatedBy'] = createdBy;
    if (isUpdated != null) data['IsUpdated'] = isUpdated;
    if (lastUpdatedBy != null) data['LastUpdatedBy'] = lastUpdatedBy;
    if (lastUpdatedDate != null) data['LastUpdatedDate'] = lastUpdatedDate;
    if (updatedCount != null) data['UpdatedCount'] = updatedCount;
    if (isCanceled != null) data['IsCanceled'] = isCanceled;
    if (cancelById != null) data['CancelById'] = cancelById;
    if (cancelBy != null) data['CancelBy'] = cancelBy;
    if (notes != null) data['Notes'] = notes;
    if (cancelDate != null) data['CancelDate'] = cancelDate;
    if (modifyById != null) data['ModifyById'] = modifyById;
    if (modifyByName != null) data['ModifyByName'] = modifyByName;
    if (lastModifiedDate != null) data['LastModifiedDate'] = lastModifiedDate;
    if (modifyCount != null) data['ModifyCount'] = modifyCount;
    if (updateFlag != null) data['updateFlag'] = updateFlag;
    return data;
  }

  AccountName copyWith({
    String? accCode,
    int? accClass,
    int? endAcc,
    String? endAccName,
    String? parentName,
    String? parentCode,
    int? parentId,
    String? accCodeManual,
    int? drOrCr,
    int? glType,
    bool? isCostCenter,
    int? customSort,
    bool? isAcctree,
    int? level,
    int? tbl004Id,
    bool? isCanNotUse,
    int? id,
    int? no,
    String? guid,
    String? nameAr,
    String? nameEn,
    int? branchId,
    String? branchName,
    int? companyId,
    String? companyName,
    String? docRefGuid,
    bool? isActive,
    String? createdDate,
    String? createdBy,
    bool? isUpdated,
    String? lastUpdatedBy,
    String? lastUpdatedDate,
    int? updatedCount,
    bool? isCanceled,
    int? cancelById,
    String? cancelBy,
    String? notes,
    String? cancelDate,
    int? modifyById,
    String? modifyByName,
    String? lastModifiedDate,
    int? modifyCount,
    String? updateFlag,
  }) {
    return AccountName(
      accCode: accCode ?? this.accCode,
      accClass: accClass ?? this.accClass,
      endAcc: endAcc ?? this.endAcc,
      endAccName: endAccName ?? this.endAccName,
      parentName: parentName ?? this.parentName,
      parentCode: parentCode ?? this.parentCode,
      parentId: parentId ?? this.parentId,
      accCodeManual: accCodeManual ?? this.accCodeManual,
      drOrCr: drOrCr ?? this.drOrCr,
      glType: glType ?? this.glType,
      isCostCenter: isCostCenter ?? this.isCostCenter,
      customSort: customSort ?? this.customSort,
      isAcctree: isAcctree ?? this.isAcctree,
      level: level ?? this.level,
      tbl004Id: tbl004Id ?? this.tbl004Id,
      isCanNotUse: isCanNotUse ?? this.isCanNotUse,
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
