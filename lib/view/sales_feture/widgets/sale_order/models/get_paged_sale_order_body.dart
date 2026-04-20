class GetSaleOrderBody {
  int? pageNumber;
  int? pageSize;
  int? salesManId;
  int? paymentType;
  List<int>? branchIds;
  String? fromDate;
  String? toDate;
  int? docNo;
  int? screenSetingId;
  bool? ismobile;
  int? driverId;
  String? searchvalue;

  GetSaleOrderBody({
    this.pageNumber,
    this.pageSize,
    this.salesManId,
    this.paymentType,
    this.branchIds,
    this.fromDate,
    this.toDate,
    this.docNo,
    this.screenSetingId,
    this.ismobile,
    this.driverId,
    this.searchvalue,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};

    if (pageNumber != null) data['pageNumber'] = pageNumber;
    if (pageSize != null) data['pageSize'] = pageSize;
    if (salesManId != null) data['salesManId'] = salesManId;
    if (paymentType != null) data['paymentType'] = paymentType;
    if (branchIds != null) data['branchIds'] = branchIds;
    if (fromDate != null) data['fromDate'] = fromDate;
    if (toDate != null) data['toDate'] = toDate;
    if (docNo != null) data['docNo'] = docNo;
    if (screenSetingId != null) data['screenSetingId'] = screenSetingId;
    if (ismobile != null) data['ismobile'] = ismobile;
    if (driverId != null) data['driverId'] = driverId;
    if (searchvalue != null) data['searchvalue'] = searchvalue;

    return data;
  }
}