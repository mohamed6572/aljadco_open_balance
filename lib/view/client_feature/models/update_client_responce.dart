class UpdateClientResponce {
  final bool? isSuccess;
  final int? statusCode;
  final String? message;
  final UpdateClientObj? obj;
  final String? errorMessage;

  UpdateClientResponce({
    this.isSuccess,
    this.statusCode,
    this.message,
    this.obj,
    this.errorMessage,
  });

  factory UpdateClientResponce.fromJson(Map<String, dynamic> json) {
    return UpdateClientResponce(
      isSuccess: json['IsSuccess'] as bool?,
      statusCode: json['StatusCode'] as int?,
      message: json['Message'] as String?,
      obj: json['Obj'] != null ? UpdateClientObj.fromJson(json['Obj']) : null,
      errorMessage: json['ErrorMessage'] as String?,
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
}

class UpdateClientObj {
  final UpdateClientModel? model;
  final List<UpdateClientModel>? list;

  UpdateClientObj({this.model, this.list});

  factory UpdateClientObj.fromJson(Map<String, dynamic> json) {
    return UpdateClientObj(
      model: json['model'] != null ? UpdateClientModel.fromJson(json['model']) : null,
      list: (json['list'] as List<dynamic>?)
          ?.map((e) => UpdateClientModel.fromJson(e))
          .toList(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'model': model?.toJson(),
      'list': list?.map((e) => e.toJson()).toList(),
    };
  }
}

class UpdateClientModel {
  final int? id;
  final String? no;
  final String? nameAr;
  final String? nameEn;
  final String? notes;
  final int? branchId;
  final String? taxNo;
  final String? clientCode;
  final String? docNo;
  final bool? vatClient;
  final bool? isDefault;
  final String? phoneNo;
  final String? address;
  final double? defaultDiscPer;
  final double? totalSales;
  final double? totalCash;
  final double? totalDebt;
  final double? debt;
  final int? customerGroups;
  final String? customerGroupName;
  final String? firstDate;
  final int? creditDays;
  final int? batchesNumber;
  final int? statuesId;
  final bool? excelflag;
  final bool? isCollectTypeByInvoice;
  final bool? clientAsSupplier;
  final String? latitude;
  final String? longitude;
  final bool? isMobile;
  final bool? isClient;

  // تقدر تزود باقي الفيلدز بنفس الأسلوب

  UpdateClientModel({
    this.id,
    this.no,
    this.nameAr,
    this.nameEn,
    this.notes,
    this.branchId,
    this.taxNo,
    this.clientCode,
    this.docNo,
    this.vatClient,
    this.isDefault,
    this.phoneNo,
    this.address,
    this.defaultDiscPer,
    this.totalSales,
    this.totalCash,
    this.totalDebt,
    this.debt,
    this.customerGroups,
    this.customerGroupName,
    this.firstDate,
    this.creditDays,
    this.batchesNumber,
    this.statuesId,
    this.excelflag,
    this.isCollectTypeByInvoice,
    this.clientAsSupplier,
    this.latitude,
    this.longitude,
    this.isMobile,
    this.isClient,
  });

  factory UpdateClientModel.fromJson(Map<String, dynamic> json) {
    return UpdateClientModel(
      id: json['Id'] as int?,
      no: json['No']?.toString(),
      nameAr: json['NameAr'] as String?,
      nameEn: json['NameEn'] as String?,
      notes: json['Notes'] as String?,
      branchId: json['BranchId'] as int?,
      taxNo: json['TaxNo'] as String?,
      clientCode: json['ClientCode'] as String?,
      docNo: json['DocNo'] as String?,
      vatClient: json['VatClient'] as bool?,
      isDefault: json['IsDefault'] as bool?,
      phoneNo: json['PhoneNo'] as String?,
      address: json['Address'] as String?,
      defaultDiscPer: (json['DefaultDiscPer'] as num?)?.toDouble(),
      totalSales: (json['TotalSales'] as num?)?.toDouble(),
      totalCash: (json['TotalCash'] as num?)?.toDouble(),
      totalDebt: (json['TotalDebt'] as num?)?.toDouble(),
      debt: (json['Debt'] as num?)?.toDouble(),
      customerGroups: json['CustomerGroups'] as int?,
      customerGroupName: json['CustomerGroupName'] as String?,
      firstDate: json['FirstDate'] as String?,
      creditDays: json['CreditDays'] as int?,
      batchesNumber: json['BatchesNumber'] as int?,
      statuesId: json['StatuesId'] as int?,
      excelflag: json['Excelflag'] as bool?,
      isCollectTypeByInvoice: json['IsCollectTypeByInvoice'] as bool?,
      clientAsSupplier: json['ClientAsSupplier'] as bool?,
      latitude: json['Latitude'] as String?,
      longitude: json['Longitude'] as String?,
      isMobile: json['isMobile'] as bool?,
      isClient: json['IsClient'] as bool?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'Id': id,
      'No': no,
      'NameAr': nameAr,
      'NameEn': nameEn,
      'Notes': notes,
      'BranchId': branchId,
      'TaxNo': taxNo,
      'ClientCode': clientCode,
      'DocNo': docNo,
      'VatClient': vatClient,
      'IsDefault': isDefault,
      'PhoneNo': phoneNo,
      'Address': address,
      'DefaultDiscPer': defaultDiscPer,
      'TotalSales': totalSales,
      'TotalCash': totalCash,
      'TotalDebt': totalDebt,
      'Debt': debt,
      'CustomerGroups': customerGroups,
      'CustomerGroupName': customerGroupName,
      'FirstDate': firstDate,
      'CreditDays': creditDays,
      'BatchesNumber': batchesNumber,
      'StatuesId': statuesId,
      'Excelflag': excelflag,
      'IsCollectTypeByInvoice': isCollectTypeByInvoice,
      'ClientAsSupplier': clientAsSupplier,
      'Latitude': latitude,
      'Longitude': longitude,
      'isMobile': isMobile,
      'IsClient': isClient,
    };
  }
}