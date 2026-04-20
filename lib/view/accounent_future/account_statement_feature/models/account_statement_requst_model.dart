class AccountStatmentRequstModel {
  final num? accTreeId;
  final String? accTreeCode;
  final num? costCenterId;
  final num? branchId;
  final num? clientId;
  final num? treasuryId;
  final num? salesmanId;
  final String? fromDate;
  final String? toDate;
  final num? pageNumber;
  final num? pageSize;

  AccountStatmentRequstModel({
    this.accTreeId,
    this.accTreeCode,
    this.costCenterId,
    this.branchId,
    this.clientId,
    this.treasuryId,
    this.salesmanId,
    this.fromDate,
    this.toDate,
    this.pageNumber,
    this.pageSize,
  });

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    if (accTreeId != null) data['accTreeId'] = accTreeId;
    if (accTreeCode != null) data['accTreeCode'] = accTreeCode;
    if (costCenterId != null) data['costCenterId'] = costCenterId;
    if (branchId != null) data['branchId'] = branchId;
    if (clientId != null) data['clientId'] = clientId;
    if (treasuryId != null) data['treasuryId'] = treasuryId;
    if (salesmanId != null) data['salesmanId'] = salesmanId;
    if (fromDate != null) data['fromDate'] = fromDate;
    if (toDate != null) data['toDate'] = toDate;
    if (pageNumber != null) data['pageNumber'] = pageNumber;
    if (pageSize != null) data['pageSize'] = pageSize;
    return data;
  }

  AccountStatmentRequstModel copyWith({
    num? accTreeId,
    String? accTreeCode,
    num? costCenterId,
    num? branchId,
    num? clientId,
    num? treasuryId,
    num? salesmanId,
    String? fromDate,
    String? toDate,
    num? pageNumber,
    num? pageSize,
  }) {
    return AccountStatmentRequstModel(
      accTreeId: accTreeId ?? this.accTreeId,
      accTreeCode: accTreeCode ?? this.accTreeCode,
      costCenterId: costCenterId ?? this.costCenterId,
      branchId: branchId ?? this.branchId,
      clientId: clientId ?? this.clientId,
      treasuryId: treasuryId ?? this.treasuryId,
      salesmanId: salesmanId ?? this.salesmanId,
      fromDate: fromDate ?? this.fromDate,
      toDate: toDate ?? this.toDate,
      pageNumber: pageNumber ?? this.pageNumber,
      pageSize: pageSize ?? this.pageSize,
    );
  }
}
