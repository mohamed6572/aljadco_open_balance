import 'package:flutter/material.dart';

class TermsText {
  static List<TermsSection> getSections(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return isAr ? _ar : _en;
  }

  static final _ar = [
    TermsSection(
      title: '1. الترخيص',
      content: 'يمنح المستخدم ترخيص استخدام غير حصري للتطبيق.',
    ),
    TermsSection(
      title: '2. مسؤولية المستخدم',
      content: 'المستخدم مسؤول عن صحة البيانات وأمان الحساب.',
    ),
    TermsSection(
      title: '3. حدود المسؤولية',
      content: 'يتم توفير التطبيق كما هو دون أي ضمانات.',
    ),
    TermsSection(
      title: '4. القانون الحاكم',
      content: 'تخضع هذه الشروط لأنظمة المملكة العربية السعودية.',
    ),
  ];

  static final _en = [
    TermsSection(
      title: '1. License',
      content: 'A non-exclusive license is granted to the user.',
    ),
    TermsSection(
      title: '2. User Responsibility',
      content: 'Users are responsible for data accuracy and account security.',
    ),
    TermsSection(
      title: '3. Limitation of Liability',
      content: 'The application is provided as-is without warranties.',
    ),
    TermsSection(
      title: '4. Governing Law',
      content: 'These terms are governed by Saudi Arabian law.',
    ),
  ];
}

class TermsSection {
  final String title;
  final String content;

  TermsSection({required this.title, required this.content});
}