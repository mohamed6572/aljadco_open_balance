import 'package:flutter/material.dart';

class AboutUsText {
  static List<SectionModel> getSections(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';
    return isAr ? _ar : _en;
  }

  static final _ar = [
    SectionModel(
      title: 'من نحن',
      content:
      'شركة AlJadco متخصصة في تطوير أنظمة ERP لإدارة الأعمال بمختلف أحجامها.',
    ),
    SectionModel(
      title: 'ماذا نقدم',
      content:
      'إدارة الحسابات، المخازن، التصنيع، الموارد البشرية، الفواتير، والتقارير المالية.',
    ),
    SectionModel(
      title: 'رؤيتنا',
      content:
      'تقديم حلول تقنية موثوقة تساعد الشركات على النمو والتحكم الكامل في أعمالها.',
    ),
  ];

  static final _en = [
    SectionModel(
      title: 'Who We Are',
      content:
      'AlJadco is a technology company specializing in ERP systems for business management.',
    ),
    SectionModel(
      title: 'What We Offer',
      content:
      'Accounting, inventory, manufacturing, HR, invoicing, and reporting solutions.',
    ),
    SectionModel(
      title: 'Our Vision',
      content:
      'To deliver reliable ERP solutions that empower businesses to grow.',
    ),
  ];
}

class SectionModel {
  final String title;
  final String content;

  SectionModel({required this.title, required this.content});
}