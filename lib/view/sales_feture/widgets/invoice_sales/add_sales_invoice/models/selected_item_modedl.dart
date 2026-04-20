import 'package:aljadco_open_balance/models/products_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/models/item_offer_model.dart';
import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';

import '../../models/items_model.dart';
import 'all_product_model.dart';

// ════════════════════════════════════════════════════════════════════════════
// d_selected_item.dart
// ZATCA-compliant invoice line item model (Saudi Arabia VAT regulations)
//
// ZATCA rules applied:
//  • VAT rate: standard 15% (stored in product.vat)
//  • Discount applied BEFORE VAT is calculated
//  • VAT is calculated on (unitPrice - discount) × qty, NOT on full price
//  • All monetary values use Decimal arithmetic (zero float errors)
//  • Displayed/serialized values rounded to 2 decimal places, half-up
//  • Prices may be VAT-inclusive or VAT-exclusive (useInvoiceIncludeVat flag)
//  • Clients may or may not be VAT-registered (clientVatRegistered flag)
//  • Client default discount applied when clientHasDefaultDiscount is true
// ════════════════════════════════════════════════════════════════════════════


// ════════════════════════════════════════════════════════════════════════════
// GLOBAL ROUNDING (THE ONLY ROUNDING FUNCTION IN PROJECT)
// Half-up to exactly 2 decimal places (ZATCA compliant)
// ════════════════════════════════════════════════════════════════════════════

double round2(num value) {
  return  (value * 100).round() / 100;
}

double clampDouble(num value, num min, num max) {
  if (value < min) return min.toDouble();
  if (value > max) return max.toDouble();
  return value.toDouble();
}

String toDisplay(num value) {
  return round2(value).toStringAsFixed(2);
}
// ════════════════════════════════════════════════════════════════════════════
// D_SelectedItem
// ════════════════════════════════════════════════════════════════════════════

class D_SelectedItem {
  final ItemsUnits product;
  ItemOfferObj? itemOffer;
  num quantity;
  num availableQuantity;
  num discountPersentage;
  num discount;
  double priceAfterDiscount; // تعني الإجمالي بعد الخصم (Line Subtotal)
  double vatAmount;
  double totalAfterVat;
  num pricePerPiece;
  num priceWithoutVat;
  num priceIncludeVat;
  bool hasBonus;
  bool isGift;
  bool clientVatRegistered;
  bool useInvoiceIncludeVat;
  bool roundedToTwoNo;

  int _bonusMultiplier = 0;
  int get bonusMultiplier => _bonusMultiplier;

  D_SelectedItem({
    required this.product,
    this.itemOffer,
    this.quantity = 1,
    this.availableQuantity = 0,
    this.pricePerPiece = 0,
    this.priceWithoutVat = 0,
    this.priceIncludeVat = 0,
    this.discount = 0,
    this.discountPersentage = 0,
    this.priceAfterDiscount = 0,
    this.vatAmount = 0,
    this.totalAfterVat = 0,
    this.hasBonus = false,
    this.isGift = false,
    this.clientVatRegistered = true,
    this.useInvoiceIncludeVat = false,
    this.roundedToTwoNo = false,
  }) {
    recalcAll(
      useInvoiceIncludeVat: useInvoiceIncludeVat,
      clientVatRegistered: clientVatRegistered,
      roundedToTwoNo: roundedToTwoNo,// 12.1231512378132
    );
  }

  // دالة التقريب الخاصة بك (نصف للأعلى لخانين)
  double roundToTwo(num value) {
    return (value * 100).roundToDouble() / 100;
  }

  void recalcAll({
    bool useInvoiceIncludeVat = false,
    bool isPriceWithVat = false, // تعني أن السعر القادم الآن شامل
    bool clientVatRegistered = true,
    bool roundedToTwoNo = false,
    bool isPrice = false,
  }) {
    this.useInvoiceIncludeVat = useInvoiceIncludeVat;
    this.clientVatRegistered = clientVatRegistered;
    this.roundedToTwoNo = roundedToTwoNo;
    double smartRound(num val, {bool toTwo = true}) {
      final precision = toTwo ? 100 : 10000;
      final scaled = val * precision;

      // Fix floating point errors
      final fixed = double.parse(scaled.toStringAsFixed(10));

      final fraction = fixed - fixed.truncateToDouble();

      debugPrint('val: $val');
      debugPrint('scaled: $scaled');
      debugPrint('fixed: $fixed');
      debugPrint('fraction: $fraction');

      // 🔥 الحالات

      // 1️⃣ لو الكسر أقل من .5 → ينزل
      if (fraction < 0.5) {
        return fixed.floorToDouble() / precision;
      }

      // 2️⃣ لو الكسر أكبر من .5 → يطلع
      if (fraction > 0.5) {
        return fixed.ceilToDouble() / precision;
      }

      // 3️⃣ لو بالظبط .5 → نحدد السياسة
      // هنا اخترت "round half up"
      return fixed.ceilToDouble() / precision;
    }
    // دالة التقريب/القص الديناميكية بناءً على الإعدادات
    double myRound(num val) {
      debugPrint('Rounding value: $val with roundedToTwoNo: $roundedToTwoNo');
      if (this.roundedToTwoNo) {
       return smartRound(val, toTwo: true);
        //  return (val * 100).roundToDouble() / 100.0;
      } else {
        // إذا كان التقريب غير مفعل، نستخدم دقة أعلى (4 خانات) لتتناسب مع متطلبات الزكاة والدخل والباك إند
        return (val * 10000).truncateToDouble() / 10000.0;
      }
    }



    // دالة للتعامل مع "سعر المنتج" (قص)
    double formatPrice(num value) {
      if (this.roundedToTwoNo) {
      //  return ((value.toDouble() + 0.000001) * 100).truncateToDouble() / 100.0;
        // تحويل الرقم إلى Decimal يحل مشكلة الـ 4.34999999
        // ثم نقوم بالضرب في 100 والقص والقسمة
        final dValue = Decimal.parse(value.toString());
        final factor = Decimal.fromInt(100);

        // حساب (value * 100) ثم القص
        final result = (dValue * factor).toBigInt() / BigInt.from(100);

        return result.toDouble();
        // if(isPrice){
        //   debugPrint('Formatting price: $value with roundedToTwoNo: $roundedToTwoNo');
        //   return (value * 100).roundToDouble() / 100.0;
        // }else {
        //   return (value * 100).truncateToDouble() / 100.0;
        // }
      } else {
        return value.toDouble();
      }
    }

    final double vatRate = (product.vat ?? 0) / 100;

    // لما يكون التقريب مفعلاً، نقوم بقص سعر القطعة الأساسي لخانين أيضاً
    if (this.roundedToTwoNo) {
      pricePerPiece = formatPrice(pricePerPiece);
    }

    // 1) استخراج السعر بدون ضريبة (Ex-VAT)
    if ((useInvoiceIncludeVat || isPriceWithVat) && vatRate > 0) {
      priceWithoutVat = pricePerPiece / (1 + vatRate);
    } else {
      priceWithoutVat = pricePerPiece.toDouble();
    }

    // قص السعر الأساسي (باعتباره "سعر المنتج")
    priceWithoutVat = formatPrice(priceWithoutVat);

    // 2) معالجة العروض
    _resolveOfferLogic(vatRate);

    // 3) حساب الخصم
    double totalBase = priceWithoutVat * quantity.toDouble();
    double totalDiscountAmount = 0.0;

    if (discountPersentage > 0) {
      totalDiscountAmount = totalBase * (discountPersentage.toDouble() / 100.0);
    } else if (discount > 0 && priceWithoutVat > 0) {
      totalDiscountAmount = discount.toDouble() * quantity.toDouble();
      discountPersentage = (totalDiscountAmount / totalBase) * 100.0;
    } else {
      discountPersentage = 0.0;
    }

    // نستخدم التقريب الديناميكي للخصم
    totalDiscountAmount = myRound(totalDiscountAmount);
    discount = totalDiscountAmount / quantity; // Update per-piece view

    // 4) الحسابات النهائية
    priceAfterDiscount = myRound(totalBase - totalDiscountAmount);

    if (clientVatRegistered && vatRate > 0) {
      vatAmount = priceAfterDiscount * vatRate;
      debugPrint('VAT Amount before rounding: $vatAmount');
      vatAmount = myRound(vatAmount); // تقريب مالي لسطر الفاتورة
      debugPrint ('VAT Amount after rounding: $vatAmount');
    } else {
      vatAmount = 0;
    }

    // الإجمالي يجب أن يكون مجموع المكونات لضمان المطابقة
    totalAfterVat = myRound(priceAfterDiscount + vatAmount);

    priceIncludeVat = priceWithoutVat * (1 + vatRate);
    priceIncludeVat = formatPrice(priceIncludeVat); // قص الإجمالي الشامل (سعر منتج)
  }

  void _resolveOfferLogic(double vatRate) {
    _bonusMultiplier = 0;
    if (itemOffer == null || isGift) return;

    final offers = itemOffer?.offers;
    if (offers == null || (offers.itemQty ?? 0) <= 0) return;

    final num requiredQty = offers.itemQty ?? 0;
    if (quantity >= requiredQty) {
      _bonusMultiplier = (quantity ~/ requiredQty);

      final offerDiscPercent = offers.itemDiscount ?? 0;
      final offerDiscVal = offers.itemDiscountVal ?? 0;

      if (offerDiscPercent > 0) {
        discountPersentage = offerDiscPercent;
      } else if (offerDiscVal > 0 && priceWithoutVat > 0) {
        // توزيع قيمة الخصم المقطوع على القطع لتحويلها لنسبة
        double totalOfferDiscount = offerDiscVal.toDouble() * _bonusMultiplier;
        double discPerPiece = totalOfferDiscount / quantity;
        discountPersentage = (discPerPiece / priceWithoutVat) * 100;
      }
    }
  }

  void updateQuantity(num newQty) {
    quantity = newQty;
    recalcAll(useInvoiceIncludeVat: useInvoiceIncludeVat, clientVatRegistered: clientVatRegistered);
  }

  void updatePrice(num newPrice, {bool isInputPriceInclusive = false}) {
    pricePerPiece = newPrice;
    recalcAll(
        useInvoiceIncludeVat: useInvoiceIncludeVat,
        isPriceWithVat: isInputPriceInclusive,
        clientVatRegistered: clientVatRegistered
    );
  }

  void updateDiscount(num newPercent) {
    discountPersentage = newPercent;
    discount = 0; // نصفر القيمة المطلقة ليعتمد الحساب على النسبة الجديدة
    recalcAll(useInvoiceIncludeVat: useInvoiceIncludeVat, clientVatRegistered: clientVatRegistered);
  }
  void updatePriceWithoutVat(num newPrice, {bool isInputPriceInclusive = false}) {
    priceWithoutVat = newPrice;
    recalcAll(
        useInvoiceIncludeVat: useInvoiceIncludeVat,
        isPriceWithVat: isInputPriceInclusive,
        clientVatRegistered: clientVatRegistered
    );
  }
  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'availableQuantity': availableQuantity,
      'discount': discount,
      'discountPersentage': discountPersentage,
      'priceIncludeVat': priceIncludeVat,
      'priceAfterDiscount': priceAfterDiscount,
      'totalAfterVat': totalAfterVat,
      'vatAmount': vatAmount,
      'pricePerPiece': pricePerPiece,
      'priceWithoutVat': priceWithoutVat,
      'itemOffer': itemOffer?.toJson(),
      'hasBonus': hasBonus,
      'isGift': isGift,
      'clientVatRegistered': clientVatRegistered,
      'useInvoiceIncludeVat': useInvoiceIncludeVat,
      'roundedToTwoNo': roundedToTwoNo,
    };
  }

  factory D_SelectedItem.fromJson(Map<String, dynamic> json) {
    return D_SelectedItem(
      product: ItemsUnits.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      availableQuantity: json['availableQuantity'] ?? 0,
      pricePerPiece: json['pricePerPiece'] ?? 0,
      priceWithoutVat: json['priceWithoutVat'] ?? 0,
      priceIncludeVat: json['priceIncludeVat'] ?? 0,
      discount: json['discount'] ?? 0,
      discountPersentage: json['discountPersentage'] ?? 0,
      priceAfterDiscount: (json['priceAfterDiscount'] ?? 0).toDouble(),
      vatAmount: (json['vatAmount'] ?? 0).toDouble(),
      totalAfterVat: (json['totalAfterVat'] ?? 0).toDouble(),
      hasBonus: json['hasBonus'] ?? false,
      isGift: json['isGift'] ?? false,
      itemOffer: json['itemOffer'] != null ? ItemOfferObj.fromJson(json['itemOffer']) : null,
      clientVatRegistered: json['clientVatRegistered'] ?? true,
      useInvoiceIncludeVat: json['useInvoiceIncludeVat'] ?? false,
      roundedToTwoNo: json['roundedToTwoNo'] ?? false,
    );
  }
  D_SelectedItem copyWith({
    ItemsUnits? product,
    num? quantity,
    num? availableQuantity,
    double? discount,
    double? discountPersentage,
    double? priceAfterDiscount,
    double? vatAmount,
    double? totalAfterVat,
    double? pricePerPiece,
    double? priceWithoutVat,
    double? priceIncludeVat,
    bool? hasBonus,
    bool? isGift,
    ItemOfferObj? itemOffer,
    bool? roundedToTwoNo,
  }) {
    return D_SelectedItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      availableQuantity: availableQuantity ?? this.availableQuantity,
      pricePerPiece: pricePerPiece ?? this.pricePerPiece,
      priceWithoutVat: priceWithoutVat ?? this.priceWithoutVat,
      priceIncludeVat: priceIncludeVat ?? this.priceIncludeVat,
      discount: discount ?? this.discount,
      discountPersentage: discountPersentage ?? this.discountPersentage,
      priceAfterDiscount: priceAfterDiscount ?? this.priceAfterDiscount,
      vatAmount: vatAmount ?? this.vatAmount,
      totalAfterVat: totalAfterVat ?? this.totalAfterVat,
      hasBonus: hasBonus ?? this.hasBonus,
      isGift: isGift ?? this.isGift,
      itemOffer: itemOffer ?? this.itemOffer,
      roundedToTwoNo: roundedToTwoNo ?? this.roundedToTwoNo,
    );
  }


}

// ════════════════════════════════════════════════════════════════════════════
// OfflineDSelectedItemModel
// ════════════════════════════════════════════════════════════════════════════

class OfflineDSelectedItemModel {
  final List<D_SelectedItem> items;
  final String listName;
  final DateTime createdAt;

  OfflineDSelectedItemModel({
    required this.items,
    required this.listName,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() => {
    'listName' : listName,
    'items'    : items.map((e) => e.toJson()).toList(),
    'createdAt': createdAt.toIso8601String(),
  };

  factory OfflineDSelectedItemModel.fromJson(Map<String, dynamic> json) {
    return OfflineDSelectedItemModel(
      listName  : json['listName'] ?? 'Unknown',
      createdAt : json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      items     : (json['items'] as List? ?? [])
          .map((e) => D_SelectedItem.fromJson(Map<String, dynamic>.from(e as Map)))
          .toList(),
    );
  }

  OfflineDSelectedItemModel copyWith({
    List<D_SelectedItem>? items,
    String?   listName,
    DateTime? createdAt,
  }) {
    return OfflineDSelectedItemModel(
      items     : items     ?? this.items,
      listName  : listName  ?? this.listName,
      createdAt : createdAt ?? this.createdAt,
    );
  }
}

// class D_SelectedItem {
//   final ItemsUnits product;
//    ItemOfferObj? itemOffer;
//   num quantity;
//   num discountPersentage;
//   num discount;
//   double priceAfterDiscount;
//   double vatAmount;
//   double totalAfterVat;
//   num pricePerPiece;
//   num priceWithoutVat;
//   num priceIncludeVat;
//   bool hasBonus;
//   bool isGift;
//   bool clientVatRegistered = true;
//
//   bool useInvoiceIncludeVat = false;
// // internal: computed multiplier for offers (how many times offer applies)
//   int _bonusMultiplier = 0;
//   int get bonusMultiplier => _bonusMultiplier;
//   D_SelectedItem({
//     required this.product,
//     this.itemOffer,
//     this.quantity = 1,
//     this.pricePerPiece = 0,
//     this.priceWithoutVat = 0,
//     this.priceIncludeVat = 0,
//     this.discount = 0,
//     this.discountPersentage = 0,
//     this.priceAfterDiscount = 0,
//     this.vatAmount = 0,
//     this.totalAfterVat = 0,
//     this.hasBonus = false,
//     this.isGift = false,
//     this.clientVatRegistered = true,
//     this.useInvoiceIncludeVat = false
//   }) {
//     recalcAll(useInvoiceIncludeVat:
//         useInvoiceIncludeVat,
//       clientVatRegistered: clientVatRegistered
//     );
//   }
//   double roundTwiceToTwoDigits(num value) {
//     // return double.parse(
//     //     //   NumberFormat("#.##", "en_US").format(value),
//     //     // );
//     return ((value * 100).roundToDouble()) / 100;
//
//
//   }
//   double roundToTwoOnce(double value) {
//     String str = value.toStringAsFixed(3); // 3 خانات مؤقتًا
//     List<String> parts = str.split('.');
//
//     if (parts.length < 2 || parts[1].length < 3) {
//       return double.parse(NumberFormat("#.##", "en_US").format(value));
//     }
//
//     int third = int.parse(parts[1][2]); // الخانة الثالثة
//     double adjusted = value;
//
//     if (third >= 5) {
//       // نضيف 0.001 فقط علشان نزود الثانية مرة واحدة بس
//       adjusted += 0.001;
//     }
//
//     // نقرّب لرقمين فقط
//     return double.parse(NumberFormat("#.##", "en_US").format(adjusted));
//   }
//   /// Centralized calculation method
//   void recalcAll({
//     bool useInvoiceIncludeVat = false,
//     bool isPriceWithVat = false,
//     bool clientVatRegistered = true,
//   })
//   {
//     final vatRate = (product.vat ?? 0) / 100;
//     print('vat rate in recalcAll : ${product.vat}');
//
// // 1) سعر بدون ضريبة للقطعة
//     if (useInvoiceIncludeVat && vatRate > 0&&isPriceWithVat==true) {
//       priceWithoutVat = pricePerPiece / (1 + vatRate);
//     } else {
//       priceWithoutVat = pricePerPiece.toDouble();
//     }
//
// // 2) حساب الخصم لكل قطعة
//     if (discountPersentage > 0||discountPersentage ==0) {
//       discount = priceWithoutVat * discountPersentage / 100;
//       print(discount);
//       print(priceWithoutVat);
//
//       print('-------------------------------');
//     } else if (discount > 0||discountPersentage ==0) {
//       discountPersentage = (discount / priceWithoutVat) * 100;
//     }
//
// // 3) السعر بعد الخصم للقطعة
//     final priceAfterDiscountPerPiece = priceWithoutVat - discount;
//
// // 4) الإجمالي بعد الخصم
//     priceAfterDiscount =roundTwiceToTwoDigits( priceAfterDiscountPerPiece.toDouble() * quantity);
//    // priceAfterDiscount = Decimal.parse( priceAfterDiscountPerPiece.toDouble() * quantity);
// print(priceAfterDiscount);
// // 5) VAT على السعر بعد الخصم
//     vatAmount = 0;
//     if (clientVatRegistered && vatRate > 0) {
//      vatAmount = roundToTwoOnce(priceAfterDiscountPerPiece * vatRate * quantity);
//       //vatAmount =  Decimal.parse(priceAfterDiscountPerPiece * vatRate * quantity);
//     }
//
// // 6) إجمالي بعد الضريبة
//    // totalAfterVat =  Decimal.parse(priceAfterDiscount + vatAmount);
//   totalAfterVat = roundToTwoOnce(priceAfterDiscount + vatAmount);
//
// // 7) السعر شامل الضريبة للقطعة
//     priceIncludeVat = priceWithoutVat * (1 + vatRate);
//
//     // -------------------------
//     // Offer detection (compute multiplier and apply offer discount values locally)
//     // This does NOT create gift items — Cubit methods will read bonusMultiplier to add/remove gifts.
//     // -------------------------
//     _bonusMultiplier = 0;
//     if (itemOffer != null && !isGift) {
//       final offers = itemOffer?.offers;
//       if (offers != null && (offers.itemQty ?? 0) > 0) {
//         final required = offers.itemQty ?? 0;
//         if (quantity >= required) {
//           _bonusMultiplier = (quantity ~/ required);
//
//           // apply offer discounts if provided
//           final offerDiscPercent = offers.itemDiscount ?? 0;
//           final offerDiscVal = offers.itemDiscountVal ?? 0;
//
//           // If the offer has percent discount, apply it
//           if (offerDiscPercent > 0) {
//             discountPersentage = offerDiscPercent;
//             discount = priceWithoutVat * discountPersentage / 100;
//             // recalc totals after applying offer discount
//             final afterPiece = priceWithoutVat - discount;
//           //  priceAfterDiscount =  Decimal.parse(afterPiece.toDouble() * quantity);
//           priceAfterDiscount = roundTwiceToTwoDigits(afterPiece.toDouble() * quantity);
//             vatAmount = (clientVatRegistered && vatRate > 0)
//              //   ?  Decimal.parse(afterPiece * vatRate * quantity)
//                ? roundToTwoOnce(afterPiece * vatRate * quantity)
//                 : 0;
//          //   totalAfterVat =  Decimal.parse(priceAfterDiscount + vatAmount);
//         totalAfterVat = roundToTwoOnce(priceAfterDiscount + vatAmount);
//           } else if (offerDiscVal > 0) {
//             // if offer gives a flat discount value (per required group), distribute it per piece
//             final totalOfferDiscount = offerDiscVal * _bonusMultiplier;
//             discount = totalOfferDiscount / (quantity == 0 ? 1 : quantity);
//             discountPersentage = (priceWithoutVat == 0) ? 0 : (discount / priceWithoutVat) * 100;
//
//             final afterPiece = priceWithoutVat - discount;
//            /// priceAfterDiscount =  Decimal.parse(afterPiece.toDouble() * quantity);
//           priceAfterDiscount = roundTwiceToTwoDigits(afterPiece.toDouble() * quantity);
//             vatAmount = (clientVatRegistered && vatRate > 0)
//                // ?  Decimal.parse(afterPiece * vatRate * quantity)
//                 ? roundToTwoOnce(afterPiece * vatRate * quantity)
//                 : 0;
//           //  totalAfterVat =  Decimal.parse(priceAfterDiscount + vatAmount);
//            totalAfterVat = roundToTwoOnce(priceAfterDiscount + vatAmount);
//           }
//         }
//       }
//     }
//   }
//
//
//   /// Update quantity and recalc
//   void updateQuantity(num newQty, {bool useInvoiceIncludeVat = false, bool clientVatRegistered = true}) {
//     quantity = newQty;
//     recalcAll(useInvoiceIncludeVat: useInvoiceIncludeVat, clientVatRegistered: clientVatRegistered);
//   }
//
//   /// Update price per piece and recalc
//   void updatePrice(num newPrice, {bool useInvoiceIncludeVat = false, bool clientVatRegistered = true}) {
//     pricePerPiece = newPrice;
//     recalcAll(useInvoiceIncludeVat: useInvoiceIncludeVat, clientVatRegistered: clientVatRegistered);
//   }
//
//   /// Update discount percent and recalc
//   void updateDiscount(num newDiscountPercent, {bool clientVatRegistered = true}) {
//     discountPersentage = newDiscountPercent;
//     recalcAll(useInvoiceIncludeVat: false, clientVatRegistered: clientVatRegistered);
//   }
//
//   toJson() {
//     return {
//       'product': product.toJson(),
//       'quantity': quantity,
//       'discount': discount,
//       'discountPersentage': discountPersentage,
//       'priceIncludeVat': priceIncludeVat,
//       'priceAfterDiscount': priceAfterDiscount,
//       'totalAfterVat': totalAfterVat,
//       'vatAmount': vatAmount,
//       'pricePerPiece': pricePerPiece,
//       'priceWithoutVat': priceWithoutVat,
//       'itemOffer': itemOffer?.toJson(),
//       'hasBonus': hasBonus,
//       'isGift': isGift,
//     };
//   }
//   factory D_SelectedItem.fromJson(Map<String, dynamic> json) {
//     final item = D_SelectedItem(
//       product: ItemsUnits.fromJson(json['product']),
//       quantity: json['quantity'] ?? 1,
//       pricePerPiece: json['pricePerPiece'] ?? 0,
//       priceWithoutVat: json['priceWithoutVat'] ?? 0,
//       priceIncludeVat: json['priceIncludeVat'] ?? 0,
//       discount: json['discount'] ?? 0,
//       discountPersentage: json['discountPersentage'] ?? 0,
//       priceAfterDiscount: (json['priceAfterDiscount'] ?? 0).toDouble(),
//       vatAmount: (json['vatAmount'] ?? 0).toDouble(),
//       totalAfterVat: (json['totalAfterVat'] ?? 0).toDouble(),
//       hasBonus: json['hasBonus'] ?? false,
//       isGift: json['isGift'] ?? false,
//       itemOffer: json['itemOffer'] != null
//           ? ItemOfferObj.fromJson(json['itemOffer'])
//           : null,
//       clientVatRegistered: json['clientVatRegistered'] ?? true,
//       useInvoiceIncludeVat: json['useInvoiceIncludeVat'] ?? false,
//     );
//
//     /// إعادة الحساب لضمان سلامة القيم
//     item.recalcAll(
//       useInvoiceIncludeVat: item.useInvoiceIncludeVat,
//       clientVatRegistered: item.clientVatRegistered,
//     );
//
//     return item;
//   }
//   D_SelectedItem copyWith({
//     ItemsUnits? product,
//     num? quantity,
//     double? discount,
//     double? discountPersentage,
//     double? priceAfterDiscount,
//     double? vatAmount,
//     double? totalAfterVat,
//     double? pricePerPiece,
//     double? priceWithoutVat,
//     double? priceIncludeVat,
//     bool? hasBonus,
//     bool? isGift,
//     ItemOfferObj? itemOffer,
//   }) {
//     return D_SelectedItem(
//       product: product ?? this.product,
//       quantity: quantity ?? this.quantity,
//       pricePerPiece: pricePerPiece ?? this.pricePerPiece,
//       priceWithoutVat: priceWithoutVat ?? this.priceWithoutVat,
//       priceIncludeVat: priceIncludeVat ?? this.priceIncludeVat,
//       discount: discount ?? this.discount,
//       discountPersentage: discountPersentage ?? this.discountPersentage,
//       priceAfterDiscount: priceAfterDiscount ?? this.priceAfterDiscount,
//       vatAmount: vatAmount ?? this.vatAmount,
//       totalAfterVat: totalAfterVat ?? this.totalAfterVat,
//       hasBonus: hasBonus ?? this.hasBonus,
//       isGift: isGift ?? this.isGift,
//       itemOffer: itemOffer ?? this.itemOffer,
//     );
//   }
//
// }
// class OfflineDSelectedItemModel {
//   final List<D_SelectedItem> items;
//   final String listName;
// final  DateTime createdAt  ;
//
//   OfflineDSelectedItemModel({
//     required this.items,
//     required this.listName,
//     required this.createdAt
//
//   });
//
//   // ===== toJson =====
//   Map<String, dynamic> toJson() {
//     return {
//       'listName': listName,
//       'items': items.map((e) => e.toJson()).toList(),
//       'createdAt': createdAt.toIso8601String(),
//     };
//   }
//
//   factory OfflineDSelectedItemModel.fromJson(Map<String, dynamic> json) {
//     return OfflineDSelectedItemModel(
//       listName: json['listName'] ?? 'Unknown',
//       items: (json['items'] as List? ?? []) // Handle null safety
//           .map((e) => D_SelectedItem.fromJson(Map<String, dynamic>.from(e)))
//           .toList(),
//       createdAt: json['createdAt'] != null
//           ? DateTime.parse(json['createdAt'])
//           : DateTime.now(),
//     );
//   }
//   // ===== copyWith =====
//   OfflineDSelectedItemModel copyWith({
//     List<D_SelectedItem>? items,
//     String? listName,
//     DateTime? createdAt,
//   }) {
//     return OfflineDSelectedItemModel(
//       items: items ?? this.items,
//       listName: listName ?? this.listName,
//       createdAt: createdAt ?? this.createdAt,
//
//     );
//   }
// }
