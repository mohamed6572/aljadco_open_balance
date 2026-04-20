class UpdateClientBody {
  num? id;
  String? docNo;
  String? nationalAddress;
  num? branchId;
  String? branchName; // Added
  bool? isMobile;
  bool? isClient;
  bool? vatClient;
  bool? isDefault;
  bool? excelflag;
  String? firstDate;
  String? clientCode;
  num? creditDays;
  num? salesManId; // Added
  String? salesManName; // Added
  bool? isSubClient;
  num? batchesNumber;
  num? defaultDiscPer;
  bool? clientAsSupplier;
  String? customerGroupName;
  String? nameAr;
  String? nameEn;
  String? latitude;
  String? longitude;
  bool? isCollectTypeByInvoice;
  num? customerGroups;
  num? statuesId; // Added
  String? phoneNo;
  String? address;
  String? taxNo;

  List<String>? clientBranches;
  List<ClientSalesmen>? clientSalesmen;
  List<ClientNotes>? clientNotes;
  List<dynamic>? attachments; // Added

  UpdateClientBody({
    this.id,
    this.docNo,
    this.branchId,
    this.branchName,
    this.taxNo,
    this.phoneNo,
    this.address,
    this.isMobile,
    this.latitude,
    this.nationalAddress,
    this.isClient,
    this.vatClient,
    this.isDefault,
    this.excelflag,
    this.firstDate,
    this.clientCode,
    this.creditDays,
    this.salesManId,
    this.salesManName,
    this.isSubClient,
    this.batchesNumber,
    this.defaultDiscPer,
    this.clientAsSupplier,
    this.customerGroupName,
    this.nameAr,
    this.nameEn,
    this.longitude,
    this.isCollectTypeByInvoice,
    this.customerGroups,
    this.statuesId,
    this.clientBranches,
    this.clientSalesmen,
    this.clientNotes,
    this.attachments,
  });

  // Simplified toJson helper to strip nulls and empty strings
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    // Helper: Only returns true if value is not null AND not an empty string
    bool _shouldInclude(dynamic value) {
      if (value == null) return false;
      if (value is String && value.trim().isEmpty) return false;
      return true;
    }

    // --- STRINGS & IDS (Omitted if null or "") ---
    if (_shouldInclude(id)) data['id'] = id;
    if (_shouldInclude(docNo)) data['docNo'] = docNo;
    if (_shouldInclude(nationalAddress)) data['NationalAddress'] = nationalAddress;
    if (_shouldInclude(taxNo)) data['TaxNo'] = taxNo;
    if (_shouldInclude(address)) data['Address'] = address;
    if (_shouldInclude(phoneNo)) data['PhoneNo'] = phoneNo;
    if (_shouldInclude(latitude)) data['Latitude'] = latitude;
    if (_shouldInclude(longitude)) data['Longitude'] = longitude;
    if (_shouldInclude(clientCode)) data['clientCode'] = clientCode;
    if (_shouldInclude(branchName)) data['branchName'] = branchName;
    if (_shouldInclude(salesManName)) data['salesManName'] = salesManName;
    if (_shouldInclude(nameAr)) data['nameAr'] = nameAr;
    if (_shouldInclude(nameEn)) data['nameEn'] = nameEn;
    if (_shouldInclude(customerGroupName)) data['customerGroupName'] = customerGroupName;
    if (_shouldInclude(firstDate)) data['firstDate'] = firstDate;

    // --- NUMBERS & BOOLS (Omitted only if null) ---
    if (branchId != null) data['branchId'] = branchId;
    if (salesManId != null) data['salesManId'] = salesManId;
    if (isMobile != null) data['isMobile'] = isMobile;
    if (isClient != null) data['isClient'] = isClient;
    if (vatClient != null) data['vatClient'] = vatClient;
    if (isDefault != null) data['isDefault'] = isDefault;
    if (excelflag != null) data['excelflag'] = excelflag;
    if (creditDays != null) data['creditDays'] = creditDays;
    if (isSubClient != null) data['isSubClient'] = isSubClient;
    if (batchesNumber != null) data['batchesNumber'] = batchesNumber;
    if (defaultDiscPer != null) data['defaultDiscPer'] = defaultDiscPer;
    if (clientAsSupplier != null) data['clientAsSupplier'] = clientAsSupplier;
    if (isCollectTypeByInvoice != null) data['isCollectTypeByInvoice'] = isCollectTypeByInvoice;
    if (customerGroups != null) data['customerGroups'] = customerGroups;
    if (statuesId != null) data['statuesId'] = statuesId;

    // --- LISTS (Always sent as [] if null or empty) ---
    data['clientBranches'] = clientBranches ?? [];
    data['clientSalesmen'] = clientSalesmen?.map((v) => v.toJson()).toList() ?? [];
    data['clientNotes'] = clientNotes?.map((v) => v.toJson()).toList() ?? [];
    data['Attachments'] = attachments ?? [];

    return data;
  }
  factory UpdateClientBody.fromJson(Map<String, dynamic> json) {
    return UpdateClientBody(
      id: json['id'],
      docNo: json['docNo']?.toString(),
      latitude: json['latitude'],
      longitude: json['longitude'],
      branchId: json['branchId'],
      branchName: json['branchName'],
      isMobile: json['isMobile'],
      isClient: json['isClient'],
      vatClient: json['vatClient'],
      excelflag: json['excelflag'],
      clientCode: json['clientCode']?.toString(),
      creditDays: json['creditDays'],
      salesManId: json['salesManId'],
      salesManName: json['salesManName'],
      isSubClient: json['isSubClient'],
      batchesNumber: json['batchesNumber'],
      defaultDiscPer: json['defaultDiscPer'],
      nationalAddress: json['nationalAddress'],
      clientAsSupplier: json['clientAsSupplier'],
      customerGroupName: json['customerGroupName'],
      nameAr: json['nameAr'],
      isCollectTypeByInvoice: json['isCollectTypeByInvoice'],
      customerGroups: json['customerGroups'],
      statuesId: json['statuesId'],
      clientBranches: json['clientBranches'] != null ? List<String>.from(json['clientBranches']) : [],
      attachments: json['Attachments'] ?? [],
    );
  }
}

class ClientSalesmen {
  num? id;
  num? clientId;
  num? salesManId;

  ClientSalesmen({this.id, this.clientId, this.salesManId});

  ClientSalesmen copyWith({
    num? id,
    num? clientId,
    num? salesManId,
  }) {
    return ClientSalesmen(
      id: id ?? this.id,
      clientId: clientId ?? this.clientId,
      salesManId: salesManId ?? this.salesManId,
    );
  }

  factory ClientSalesmen.fromJson(Map<String, dynamic> json) {
    return ClientSalesmen(
      id: json['id'],
      clientId: json['clientId'],
      salesManId: json['salesManId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'clientId': clientId,
      'salesManId': salesManId,
    };
  }
}

class ClientNotes {
  num? id;
  String? nameAr;
  String? nameEn;
  num? branchId;
  String? code;
  String? notes;
  num? clientId;

  ClientNotes({
    this.id,
    this.nameAr,
    this.nameEn,
    this.branchId,
    this.code,
    this.notes,
    this.clientId,
  });

  ClientNotes copyWith({
    num? id,
    String? nameAr,
    String? nameEn,
    num? branchId,
    String? code,
    String? notes,
    num? clientId,
  }) {
    return ClientNotes(
      id: id ?? this.id,
      nameAr: nameAr ?? this.nameAr,
      nameEn: nameEn ?? this.nameEn,
      branchId: branchId ?? this.branchId,
      code: code ?? this.code,
      notes: notes ?? this.notes,
      clientId: clientId ?? this.clientId,
    );
  }

  factory ClientNotes.fromJson(Map<String, dynamic> json) {
    return ClientNotes(
      id: json['id'],
      nameAr: json['nameAr'],
      nameEn: json['nameEn'],
      branchId: json['branchId'],
      code: json['code'],
      notes: json['notes'],
      clientId: json['clientId'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'nameAr': nameAr,
      'nameEn': nameEn,
      'branchId': branchId,
      'code': code,
      'notes': notes,
      'clientId': clientId,
    };
  }
}