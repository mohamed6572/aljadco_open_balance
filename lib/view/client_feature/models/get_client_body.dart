class GetClientBody {
  // String? fromDate;
  // String? toDate;
  int? pageNumber;
  int? pageSize;

  GetClientBody({
    //this.fromDate, this.toDate,
    this.pageNumber, this.pageSize});

  GetClientBody.fromJson(Map<String, dynamic> json) {
    // fromDate = json['fromDate'];
    // toDate = json['toDate'];
    pageNumber = json['pageNumber'];
    pageSize = json['pageSize'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = new Map<String, dynamic>();
   //fromDate!=null? data['fromDate'] = this.fromDate;
   // data['toDate'] = this.toDate;
    data['pageNumber'] = this.pageNumber;
    data['pageSize'] = this.pageSize;
    return data;
  }
}
