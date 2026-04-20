import 'package:flutter/material.dart';

class DataDeletionText {
  static String getText(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return isAr
        ? 'يمكنك طلب حذف الحساب وجميع البيانات المرتبطة به من خلال إعدادات التطبيق أو عبر البريد الإلكتروني الرسمي info@aljadco.sa.'
        : 'You can request account and data deletion via app settings or by contacting info@aljadco.sa .';
  }
}