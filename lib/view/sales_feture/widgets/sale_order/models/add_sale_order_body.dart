class AddSaleOrderBody {
  num? id;
  String? docDate;
  num? saleOfferPriceId;
  String? saleOrderName;
  String? billDatereturn;
  num? docNo;
  num? docType;
  num? docProjectId;
  num? clientType;
  String? nameAr;
  String? notes;
  String? clientName;
  num? clientId;
  num? pricePolicyId;
  num? storeId;
  num? totalInvoice;
  num? totalDisc;
  num? extraDisc;
  num? totalDiscRate;
  num? totalInvoiceAfterDisc;
  num? totalInvoiceVatAmount;
  num? totalInvoiceAfterVat;
  num? cash;
  num? visa;
  num? debt;
  num? paymentType;
  num? bankId;
  num? treasuryId;
  num? costCenterId;
  num? totalInvoiceDu;
  num? exchangePrice;
  num? equalvment;
  bool? isStoreRow;
  List<SaleOrderDetailsDto>? saleOrderDetailsDto;

  AddSaleOrderBody({
    this.id,
    this.docDate,
    this.saleOfferPriceId,
    this.saleOrderName,
    this.billDatereturn,
    this.docNo,
    this.docType,
    this.docProjectId,
    this.clientType,
    this.nameAr,
    this.notes,
    this.clientName,
    this.clientId,
    this.pricePolicyId,
    this.storeId,
    this.totalInvoice,
    this.totalDisc,
    this.extraDisc,
    this.totalDiscRate,
    this.totalInvoiceAfterDisc,
    this.totalInvoiceVatAmount,
    this.totalInvoiceAfterVat,
    this.cash,
    this.visa,
    this.debt,
    this.paymentType,
    this.bankId,
    this.treasuryId,
    this.costCenterId,
    this.totalInvoiceDu,
    this.exchangePrice,
    this.equalvment,
    this.isStoreRow,
    this.saleOrderDetailsDto,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (id != null) data['id'] = id;
    if (docDate != null) data['docDate'] = docDate;
    if (saleOfferPriceId != null) data['saleOfferPriceId'] = saleOfferPriceId;
    if (saleOrderName != null) data['saleOrderName'] = saleOrderName;
    if (billDatereturn != null) data['billDatereturn'] = billDatereturn;
    if (docNo != null) data['docNo'] = docNo;
    if (docType != null) data['docType'] = docType;
    if (docProjectId != null) data['docProjectId'] = docProjectId;
    if (clientType != null) data['clientType'] = clientType;
    if (nameAr != null) data['nameAr'] = nameAr;
    if (notes != null) data['notes'] = notes;
    if (clientName != null) data['clientName'] = clientName;
    if (clientId != null) data['clientId'] = clientId;
    if (pricePolicyId != null) data['pricePolicyId'] = pricePolicyId;
    if (storeId != null) data['storeId'] = storeId;
    if (totalInvoice != null) data['totalInvoice'] = totalInvoice;
    if (totalDisc != null) data['totalDisc'] = totalDisc;
    if (extraDisc != null) data['extraDisc'] = extraDisc;
    if (totalDiscRate != null) data['totalDiscRate'] = totalDiscRate;
    if (totalInvoiceAfterDisc != null) data['totalInvoiceAfterDisc'] = totalInvoiceAfterDisc;
    if (totalInvoiceVatAmount != null) data['totalInvoiceVatAmount'] = totalInvoiceVatAmount;
    if (totalInvoiceAfterVat != null) data['totalInvoiceAfterVat'] = totalInvoiceAfterVat;
    if (cash != null) data['cash'] = cash;
    if (visa != null) data['visa'] = visa;
    if (debt != null) data['debt'] = debt;
    if (paymentType != null) data['paymentType'] = paymentType;
    if (bankId != null) data['bankId'] = bankId;
    if (treasuryId != null) data['treasuryId'] = treasuryId;
    if (costCenterId != null) data['costCenterId'] = costCenterId;
    if (totalInvoiceDu != null) data['totalInvoiceDu'] = totalInvoiceDu;
    if (exchangePrice != null) data['exchangePrice'] = exchangePrice;
    if (equalvment != null) data['equalvment'] = equalvment;
    if (isStoreRow != null) data['isStoreRow'] = isStoreRow;
    if (saleOrderDetailsDto != null) {
      data['saleOrderDetailsDto'] = saleOrderDetailsDto!.map((e) => e.toJson()).toList();
    }
    return data;
  }
}

class SaleOrderDetailsDto {
  num? id;
  String? docDate;
  num? productId;
  String? productCode;
  String? itemCode;
  String? productBarcode;
  String? productGtin;
  bool? bonus;
  num? offerDiscount;
  String? strofferDiscount;
  num? price;
  num? quantity;
  num? totalPrice;
  num? totalPriceAfterVat;
  num? totalPriceAfterDiscount;
  num? extraDiscountAmount;
  num? extraDiscountPer;
  num? discount;
  num? discountPercent;
  num? supplierDiscount;
  num? vat;
  num? vatAmount;
  num? totalDisc;
  num? returnedQty;
  num? clientDesc;
  num? correctWA;
  num? correctQty;
  num? itemID;
  num? uniteId;
  num? storeRowId;
  String? patchCode;
  String? expirationDate;
  String? notes;

  SaleOrderDetailsDto({
    this.id,
    this.docDate,
    this.productId,
    this.productCode,
    this.itemCode,
    this.productBarcode,
    this.productGtin,
    this.bonus,
    this.offerDiscount,
    this.strofferDiscount,
    this.price,
    this.quantity,
    this.totalPrice,
    this.totalPriceAfterVat,
    this.totalPriceAfterDiscount,
    this.extraDiscountAmount,
    this.extraDiscountPer,
    this.discount,
    this.discountPercent,
    this.supplierDiscount,
    this.vat,
    this.vatAmount,
    this.totalDisc,
    this.returnedQty,
    this.clientDesc,
    this.correctWA,
    this.correctQty,
    this.itemID,
    this.uniteId,
    this.storeRowId,
    this.patchCode,
    this.expirationDate,
    this.notes,
  });

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {};
    if (id != null) data['id'] = id;
    if (docDate != null) data['docDate'] = docDate;
    if (productId != null) data['productId'] = productId;
    if (productCode != null) data['productCode'] = productCode;
    if (itemCode != null) data['itemCode'] = itemCode;
    if (productBarcode != null) data['productBarcode'] = productBarcode;
    if (productGtin != null) data['productGtin'] = productGtin;
    if (bonus != null) data['bonus'] = bonus;
    if (offerDiscount != null) data['offerDiscount'] = offerDiscount;
    if (strofferDiscount != null) data['strofferDiscount'] = strofferDiscount;
    if (price != null) data['price'] = price;
    if (quantity != null) data['quantity'] = quantity;
    if (totalPrice != null) data['totalPrice'] = totalPrice;
    if (totalPriceAfterVat != null) data['totalPriceAfterVat'] = totalPriceAfterVat;
    if (totalPriceAfterDiscount != null) data['totalPriceAfterDiscount'] = totalPriceAfterDiscount;
    if (extraDiscountAmount != null) data['extraDiscountAmount'] = extraDiscountAmount;
    if (extraDiscountPer != null) data['extraDiscountPer'] = extraDiscountPer;
    if (discount != null) data['discount'] = discount;
    if (discountPercent != null) data['discountPercent'] = discountPercent;
    if (supplierDiscount != null) data['supplierDiscount'] = supplierDiscount;
    if (vat != null) data['vat'] = vat;
    if (vatAmount != null) data['vatAmount'] = vatAmount;
    if (totalDisc != null) data['totalDisc'] = totalDisc;
    if (returnedQty != null) data['returnedQty'] = returnedQty;
    if (clientDesc != null) data['clientDesc'] = clientDesc;
    if (correctWA != null) data['correctWA'] = correctWA;
    if (correctQty != null) data['correctQty'] = correctQty;
    if (itemID != null) data['itemID'] = itemID;
    if (uniteId != null) data['uniteId'] = uniteId;
    if (storeRowId != null) data['storeRowId'] = storeRowId;
    if (patchCode != null) data['patchCode'] = patchCode;
    if (expirationDate != null) data['expirationDate'] = expirationDate;
    if (notes != null) data['notes'] = notes;
    return data;
  }
}