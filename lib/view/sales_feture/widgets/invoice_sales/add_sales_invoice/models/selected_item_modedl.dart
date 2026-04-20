import 'package:decimal/decimal.dart';
import 'package:flutter/cupertino.dart';

import '../../models/items_model.dart';


double round2(num value) {
  return  (value * 100).round() / 100;
}

double clampDouble(num value, num min, num max) {
  if (value < min) return min.toDouble();
  if (value > max) return max.toDouble();
  return value.toDouble();
}


class D_SelectedItem {
  final ItemsUnits product;
  num quantity;
  double total;
  num pricePerPiece;
  bool roundedToTwoNo;


  D_SelectedItem({
    required this.product,
    this.quantity = 1,
    this.pricePerPiece = 0,
    this.total = 0,
    this.roundedToTwoNo = false,
  }) {
    recalcAll(

      roundedToTwoNo: roundedToTwoNo,// 12.1231512378132
    );
  }

  // دالة التقريب الخاصة بك (نصف للأعلى لخانين)
  double roundToTwo(num value) {
    return (value * 100).roundToDouble() / 100;
  }

  void recalcAll({
    bool roundedToTwoNo = false,
  }) {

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

      } else {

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

      } else {
        return value.toDouble();
      }
    }


    // لما يكون التقريب مفعلاً، نقوم بقص سعر القطعة الأساسي لخانين أيضاً
    if (this.roundedToTwoNo) {
      pricePerPiece = formatPrice(pricePerPiece);
    }





    // الإجمالي يجب أن يكون مجموع المكونات لضمان المطابقة
    total = myRound( pricePerPiece * quantity.toDouble());

  }

  Map<String, dynamic> toJson() {
    return {
      'product': product.toJson(),
      'quantity': quantity,
      'pricePerPiece': pricePerPiece,
      'roundedToTwoNo': roundedToTwoNo,
    };
  }

  factory D_SelectedItem.fromJson(Map<String, dynamic> json) {
    return D_SelectedItem(
      product: ItemsUnits.fromJson(json['product']),
      quantity: json['quantity'] ?? 1,
      pricePerPiece: json['pricePerPiece'] ?? 0,
      roundedToTwoNo: json['roundedToTwoNo'] ?? false,
    );
  }
  D_SelectedItem copyWith({
    ItemsUnits? product,
    num? quantity,

    double? total,
    double? pricePerPiece,


    bool? roundedToTwoNo,
  }) {
    return D_SelectedItem(
      product: product ?? this.product,
      quantity: quantity ?? this.quantity,
      pricePerPiece: pricePerPiece ?? this.pricePerPiece,
      roundedToTwoNo: roundedToTwoNo ?? this.roundedToTwoNo,
    );
  }


}
