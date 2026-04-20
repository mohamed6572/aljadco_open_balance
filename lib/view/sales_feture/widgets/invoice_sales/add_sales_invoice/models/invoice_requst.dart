// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

/// يمكنك حذف حزمة intl إن لم تكن بحاجة للتنسيق
/// import 'package:intl/intl.dart';

/// =================================================
///                InvoiceRequest
/// =================================================
class InvoiceRequest {
  // ========== الحقول المنقوصة + القديمة ==========
  final int?      no;
  final int?      id;
  final int?      exchangePriceId;
  final int?      currencyId;
  final double?   otherDisc;
  final double?   equivalent;
  final double?   totalInvoiceAfterVatIncluded;
  final String?   serial;
  final String?   currencyName;
  final num?      screenSetingId;
  final bool?     saleNotAffectStorage;
  final double?   totalDisc;
  final double?   exchangePrice;
  final double?   totalInvoiceVatAmount;
  final double?   totalInvoiceAfterVat;
  final double?   totalInvoiceAfterDisc;
  final double?   totalDiscRate;
  final double?   tobagoVatAmount;
  final bool?     numberType;
  final List<dynamic>? saleInvoiceDiscountDtos;

  // ---------- الحقول الأصلية ----------
  final double? cash;
  final double? visa;
  final double? debt;
  final int?    treasuryId;
  final bool?   isPendingPayment;
  final int?    storeId;
  final int?    clientId;
  final String? notes;
  final bool?   isMobile;
  final bool?   saveAndPost;
  final List<SaleInvoiceDetail>? saleInvoiceDetails;
  final List<dynamic>? saleInvNotesDto;
  final String? docDate;     // ISO-8601
  final int?    paymentType;
  final String? salesManName;
  final String? salesAccountCode;
  final String? salesAccountName;     // ISO-8601
  final int?    salesManId;
  final int?    salesAccountID;
  // "salesManId": 0,
  // "salesManName": "string",
  InvoiceRequest({
    // الجديدة
    this.no,
    this.id,
    this.otherDisc,
    this.totalInvoiceAfterVatIncluded,
    this.salesManName,
    this.serial,
    this.screenSetingId,
    this.salesAccountCode,
    this.salesAccountID,
    this.salesAccountName,
    this.saleNotAffectStorage,
    this.exchangePriceId,
    this.exchangePrice,
    this.totalDisc,
    this.salesManId,
    this.totalInvoiceVatAmount,
    this.totalInvoiceAfterVat,
    this.totalInvoiceAfterDisc,
    this.totalDiscRate,
    this.tobagoVatAmount,
    this.numberType,
    this.saleInvoiceDiscountDtos,

    // القديمة
    this.cash,
    this.visa,
    this.debt,
    this.treasuryId,
    this.isPendingPayment,
    this.storeId,
    this.clientId,
    this.notes,
    this.isMobile,
    this.saleInvoiceDetails,
    this.saleInvNotesDto,
    this.docDate,
    this.currencyId,
    this.paymentType,
    this.saveAndPost,
    this.currencyName,
    this.equivalent,
  });

  /// --------- TO JSON ---------
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    // الجديدة
    if (id                          != null) data['id']                          = id;
    if (currencyId                          != null) data['currencyId']                          = currencyId;
    if (equivalent                          != null) data['equivalent']                          = equivalent;
    if (currencyName                          != null) data['currencyName']                          = currencyName;
    if (exchangePriceId                          != null) data['exchangePriceId']                          = exchangePriceId;
    if (salesAccountID                          != null) data['salesAccountID']                          = salesAccountID;
    if (salesAccountCode                          != null) data['salesAccountCode']                          = salesAccountCode;
    if (salesAccountName                          != null) data['salesAccountName']                          = salesAccountName;
    if (salesManName                          != null) data['salesManName']                          = salesManName;
    if (salesManId                          != null) data['salesManId']                          = salesManId;
    if (no                          != null) data['no']                          = no;
    if (otherDisc                   != null) data['otherDisc']                   = otherDisc;
    if (totalInvoiceAfterVatIncluded!= null) data['totalInvoiceAfterVatIncluded']= totalInvoiceAfterVatIncluded;
    if (serial                      != null) data['serial']                      = serial;
    if (screenSetingId              != null) data['screenSetingId']              = screenSetingId;
    if (saleNotAffectStorage        != null) data['saleNotAffectStorage']        = saleNotAffectStorage;
    if (totalDisc                   != null) data['totalDisc']                   = totalDisc;
    if (exchangePrice               != null) data['exchangePrice']               = exchangePrice;
    if (totalInvoiceVatAmount       != null) data['totalInvoiceVatAmount']       = totalInvoiceVatAmount;
    if (totalInvoiceAfterVat        != null) data['totalInvoiceAfterVat']        = totalInvoiceAfterVat;
    if (totalInvoiceAfterDisc       != null) data['totalInvoiceAfterDisc']       = totalInvoiceAfterDisc;
    if (totalDiscRate               != null) data['totalDiscRate']               = totalDiscRate;
    if (tobagoVatAmount             != null) data['tobagoVatAmount']             = tobagoVatAmount;
    if (numberType                  != null) data['numberType']                  = numberType;
    if (saleInvoiceDiscountDtos     != null) data['saleInvoiceDiscountDtos']     = saleInvoiceDiscountDtos;

    // القديمة
    if (cash                != null) data['cash']           = cash;
    if (visa                != null) data['visa']           = visa;
    if (debt                != null) data['debt']           = debt;
    if (treasuryId          != null) data['treasuryId']     = treasuryId;
    if (isPendingPayment    != null) data['isPendingPayment']= isPendingPayment;
    if (storeId             != null) data['storeId']        = storeId;
    if (clientId            != null) data['clientId']       = clientId;
    if (notes               != null) data['notes']          = notes;
    if (isMobile            != null) data['isMobile']       = isMobile;
    if (saleInvoiceDetails  != null) {
      data['saleInvoiceDetails'] =
          saleInvoiceDetails!.map((e) => e.toJson()).toList();
    }
    if (saleInvNotesDto     != null) data['saleInvNotesDto'] = saleInvNotesDto;
    if (docDate             != null) data['docDate']         = docDate;
    if (paymentType         != null) data['paymentType']     = paymentType;
    if (saveAndPost         != null) data['saveAndPost']     = saveAndPost;

    return data;
  }

  /// --------- FROM JSON (اختياري) ---------
  factory InvoiceRequest.fromJson(Map<String, dynamic> json) {
    return InvoiceRequest(
      // الجديدة
      no:                           json['no'],
      id:                           json['id'],
      currencyName:                           json['currencyName'],
      equivalent:                           json['equivalent'],
      currencyId:                           json['currencyId'],
      exchangePriceId:                           json['exchangePriceId'],
      salesAccountCode:                           json['salesAccountCode'],
      salesAccountID:                           json['salesAccountID'],
      salesAccountName:                           json['salesAccountName'],
      saveAndPost:                           json['saveAndPost'],
      salesManName:                           json['salesManName'],
      salesManId:                           json['salesManId'],
      otherDisc:                    (json['otherDisc'] as num?)?.toDouble(),
      totalInvoiceAfterVatIncluded: (json['totalInvoiceAfterVatIncluded'] as num?)?.toDouble(),
      serial:                       json['serial'],
      screenSetingId:               json['screenSetingId'],
      saleNotAffectStorage:         json['saleNotAffectStorage'],
      totalDisc:                    (json['totalDisc'] as num?)?.toDouble(),
      exchangePrice:                (json['exchangePrice'] as num?)?.toDouble(),
      totalInvoiceVatAmount:        (json['totalInvoiceVatAmount'] as num?)?.toDouble(),
      totalInvoiceAfterVat:         (json['totalInvoiceAfterVat'] as num?)?.toDouble(),
      totalInvoiceAfterDisc:        (json['totalInvoiceAfterDisc'] as num?)?.toDouble(),
      totalDiscRate:                (json['totalDiscRate'] as num?)?.toDouble(),
      tobagoVatAmount:              (json['tobagoVatAmount'] as num?)?.toDouble(),
      numberType:                   json['numberType'],
      saleInvoiceDiscountDtos:      json['saleInvoiceDiscountDtos'],

      // القديمة
      cash:         (json['cash'] as num?)?.toDouble(),
      visa:         (json['visa'] as num?)?.toDouble(),
      debt:         (json['debt'] as num?)?.toDouble(),
      treasuryId:   json['treasuryId'],
      isPendingPayment: json['isPendingPayment'],
      storeId:      json['storeId'],
      clientId:     json['clientId'],
      notes:        json['notes'],
      isMobile:     json['isMobile'],
      saleInvoiceDetails: (json['saleInvoiceDetails'] as List?)
          ?.map((e) => SaleInvoiceDetail.fromJson(e))
          .toList(),
      saleInvNotesDto: json['saleInvNotesDto'],
      docDate:      json['docDate'],
      paymentType:  json['paymentType'],
    );
  }

  String toJsonString() => jsonEncode(toJson());
}

/// =================================================
///              SaleInvoiceDetail
/// =================================================
class SaleInvoiceDetail {
  // ========== الحقول المنقوصة + القديمة ==========
  final double? wa;
  final int?    itemType;
  final bool?   isHasBonus;
  final bool?   isProductBonus;
  final double? balance;
  final int?    count;
  final String? productCode;
  final double? tobagoVat;
  final double? tobagoVatAmount;

  // ---------- الحقول الأصلية ----------
  final double? price;
  final double? discount;
  final double? discountPercent;
  final double? vat;
  final double? vatAmount;
  final double? totalDisc;
  final int?    itemID;
  final num?    quantity;
  final int?    uniteId;
  final int?    productId;
  final String? productBarcode;
  final double? totalPriceAfterVat;
  final double? totalPriceAfterDiscount;
  final bool?   isProductFree;

  SaleInvoiceDetail({
    // الجديدة
    this.wa,
    this.itemType,
    this.isHasBonus,
    this.isProductBonus,
    this.balance,
    this.count,
    this.productCode,
    this.tobagoVat,
    this.tobagoVatAmount,

    // القديمة
    this.price,
    this.discount,
    this.discountPercent,
    this.vat,
    this.vatAmount,
    this.totalDisc,
    this.itemID,
    this.quantity,
    this.uniteId,
    this.productId,
    this.productBarcode,
    this.totalPriceAfterVat,
    this.totalPriceAfterDiscount,
    this.isProductFree = false,
  });

  /// --------- TO JSON ---------
  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};

    // الجديدة
    if (wa            != null) data['wa']            = wa;
    if (itemType      != null) data['itemType']      = itemType;
    if (isHasBonus    != null) data['isHasBonus']    = isHasBonus;
    if (isProductBonus!= null) data['isProductBonus']= isProductBonus;
    if (balance       != null) data['balance']       = balance;
    if (count         != null) data['count']         = count;
    if (productCode   != null) data['productCode']   = productCode;
    if (tobagoVat     != null) data['tobagoVat']     = tobagoVat;
    if (tobagoVatAmount!= null)data['tobagoVatAmount']= tobagoVatAmount;

    // القديمة
    if (price              != null) data['price']              = price;
    if (discount           != null) data['discount']           = discount;
    if (discountPercent    != null) data['discountPercent']    = discountPercent;
    if (vat                != null) data['vat']                = vat;
    if (vatAmount          != null) data['vatAmount']          = vatAmount;
    if (totalDisc          != null) data['totalDisc']          = totalDisc;
    if (itemID             != null) data['itemID']             = itemID;
    if (quantity           != null) data['quantity']           = quantity;
    if (uniteId            != null) data['uniteId']            = uniteId;
    if (productId          != null) data['productId']          = productId;
    if (productBarcode     != null) data['productBarcode']     = productBarcode;
    if (totalPriceAfterVat != null) data['totalPriceAfterVat'] = totalPriceAfterVat;
    if (totalPriceAfterDiscount != null) data['totalPriceAfterDiscount'] = totalPriceAfterDiscount;
    if (isProductFree      != null) data['isProductFree']      = isProductFree;

    return data;
  }

  /// --------- FROM JSON (اختياري) ---------
  factory SaleInvoiceDetail.fromJson(Map<String, dynamic> json) {
    return SaleInvoiceDetail(
      // الجديدة
      wa:             (json['wa'] as num?)?.toDouble(),
      itemType:       json['itemType'],
      isHasBonus:     json['isHasBonus'],
      isProductBonus: json['isProductBonus'],
      balance:        (json['balance'] as num?)?.toDouble(),
      count:          json['count'],
      productCode:    json['productCode'],
      tobagoVat:      (json['tobagoVat'] as num?)?.toDouble(),
      tobagoVatAmount:(json['tobagoVatAmount'] as num?)?.toDouble(),

      // القديمة
      price:          (json['price'] as num?)?.toDouble(),
      discount:       (json['discount'] as num?)?.toDouble(),
      discountPercent:(json['discountPercent'] as num?)?.toDouble(),
      vat:            (json['vat'] as num?)?.toDouble(),
      vatAmount:      (json['vatAmount'] as num?)?.toDouble(),
      totalDisc:      (json['totalDisc'] as num?)?.toDouble(),
      itemID:         json['itemID'],
      quantity:       json['quantity'],
      uniteId:        json['uniteId'],
      productId:      json['productId'],
      productBarcode: json['productBarcode'],
      totalPriceAfterVat:      (json['totalPriceAfterVat'] as num?)?.toDouble(),
      totalPriceAfterDiscount: (json['totalPriceAfterDiscount'] as num?)?.toDouble(),
      isProductFree:  json['isProductFree'],
    );
  }
}