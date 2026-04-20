import 'package:flutter/material.dart';

class PrivacyPolicyText {
  static List<PolicySection> getSections(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return isAr ? _arSections : _enSections;
  }

  static final List<PolicySection> _arSections = [
    PolicySection(
      title: '1. نطاق التطبيق',
      content:
      'تنطبق هذه السياسة على جميع مستخدمي تطبيق AlJadco بجميع نسخه (سطح المكتب – الهاتف – التابلت) وكذلك موقع alJadco.sa.',
    ),
    PolicySection(
      title: '2. البيانات التي نقوم بجمعها',
      content:
      'بيانات المستخدم، العملاء، الموردين، الحسابات المالية، المخزون، التصنيع، الموارد البشرية، والبنوك.',
    ),
    PolicySection(
      title: '3. استخدام البيانات',
      content:
      'تُستخدم البيانات لتشغيل نظام ERP، إعداد التقارير، تحسين الخدمات، والامتثال للأنظمة.',
    ),
    PolicySection(
      title: '4. مشاركة البيانات',
      content:
      'لا تتم مشاركة البيانات مع أي طرف ثالث إلا بموافقة المستخدم أو بموجب القانون.',
    ),
    PolicySection(
      title: '5. حذف الحساب',
      content:
      'يحق للمستخدم طلب حذف حسابه وجميع بياناته في أي وقت من خلال البريد الرسمي.',
    ),
  ];

  static final List<PolicySection> _enSections = [
    PolicySection(
      title: '1. Scope',
      content:
      'This policy applies to all users of AlJadco across Desktop, Mobile, Tablet, and the website.',
    ),
    PolicySection(
      title: '2. Data Collected',
      content:
      'User data, clients, suppliers, financial records, inventory, manufacturing, HR, and banking data.',
    ),
    PolicySection(
      title: '3. Data Usage',
      content:
      'Data is used to operate ERP services, generate reports, improve services, and comply with laws.',
    ),
    PolicySection(
      title: '4. Data Sharing',
      content:
      'Data is not shared with third parties unless required by law or user consent.',
    ),
    PolicySection(
      title: '5. Account Deletion',
      content:
      'Users may request account and data deletion at any time via the application or official email.',
    ),
  ];
}

class PolicySection {
  final String title;
  final String content;

  PolicySection({required this.title, required this.content});
}