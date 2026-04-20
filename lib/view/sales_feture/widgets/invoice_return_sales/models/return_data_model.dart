class ReturnDataInvoice {
  num cash;
  num visa;
  num debt;
  num clientId;
  String notes;
  num saleInvoiceId;
  String docDate;
  bool isPendingPayment;
  num saleInvoiceNo;
  num treasuryId;
  num exchangePrice;
  List<Map<String, dynamic>> saleInvoiceReturnDetails;
  num clientType;
  num docType;
  num bankId;
  String visaTrxNo;
  num visaTrxType;
  num paymentType;
  num storeId;
  num totalDisc;
  num salesManId;
  String salesManName;

  ReturnDataInvoice({
    required this.cash,
    required this.visa,
    required this.debt,
    required this.clientId,
    required this.notes,
    required this.saleInvoiceId,
    required this.docDate,
    required this.isPendingPayment,
    required this.saleInvoiceNo,
    required this.treasuryId,
    required this.exchangePrice,
    required this.saleInvoiceReturnDetails,
    required this.clientType,
    required this.docType,
    required this.bankId,
    required this.visaTrxNo,
    required this.visaTrxType,
    required this.paymentType,
    required this.storeId,
    required this.totalDisc,
    required this.salesManId,
    required this.salesManName,
  });

  Map<String, dynamic> toJson() {
    return {
      "cash": cash,
      "visa": visa,
      "debt": debt,
      "clientId": clientId,
      "notes": notes,
      "saleInvoiceId": saleInvoiceId,
      "docDate": docDate,
      "isPendingPayment": isPendingPayment,
      "saleInvoiceNo": saleInvoiceNo,
      "treasuryId": treasuryId,
      "exchangePrice": exchangePrice,
      "saleInvoiceReturnDetails": saleInvoiceReturnDetails,
      "clientType": clientType,
      "docType": docType,
      "bankId": bankId,
      "visaTrxNo": visaTrxNo,
      "visaTrxType": visaTrxType,
      "paymentType": paymentType,
      "storeId": storeId,
      "totalDisc": totalDisc,
      "salesManId": salesManId,
      "salesManName": salesManName
    };
  }
}
class ReturnInvoiceDetail {
   num price;
   num discountPercent;
   num discount;
   num vat;
   num itemID;
    num quantity;
   num uniteId;
   num saleInvoiceDetailId;
   num productId;
   num returnedQty;
   num correctQty;
   String docDate;
   String productBarcode;
   num totalPriceAfterVat;
   num vatAmount;

  ReturnInvoiceDetail({
    required this.price,
    required this.discount,
     this.discountPercent=0,
    required this.vat,
    required this.itemID,
    required this.quantity,
    required this.uniteId,
    required this.saleInvoiceDetailId,
    required this.productId,
    required this.returnedQty,
    required this.correctQty,
    required this.docDate,
    required this.productBarcode,
    required this.totalPriceAfterVat,
    required this.vatAmount,

  });

  Map<String, dynamic> toJson() {
    return {
      'price': price,
      'discountPercent': discountPercent,
      'discount': discount,
      'vat': vat,
      'itemID': itemID,
      'quantity': quantity,
      'uniteId': uniteId,
      'saleInvoiceDetailId': saleInvoiceDetailId,
      'productId': productId,
      'returnedQty': returnedQty,
      'correctQty': correctQty,
      'docDate': docDate,
      'productBarcode': productBarcode,
      'totalPriceAfterVat': totalPriceAfterVat,
      'vatAmount': vatAmount,
    };
  }
}
