import 'dart:convert';
import 'dart:math' as math;

import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';

import 'package:aljadco_open_balance/models/invoice_model.dart';

import '../models/client_and_company_data_model.dart';

// ─── Constants from CSS ───────────────────────────────────────────────────
final PdfColor _labelBlue = PdfColor.fromHex('#004d99');
final PdfColor _companyBlue = PdfColor.fromHex('#0087af');
final PdfColor _borderDdd = PdfColor.fromHex('#DDDDDD');
final PdfColor _border999 = PdfColor.fromHex('#999999');
final PdfColor _black = PdfColors.black;

class _PdfFonts {
  const _PdfFonts({required this.base, required this.bold, required this.special});
  final pw.Font base;
  final pw.Font bold;
  final pw.Font special; // الخط الإضافي
}

class _Line {
  const _Line({
    required this.i, required this.svc, required this.qty, required this.price,
    required this.total, required this.disc, required this.sub,
    required this.vat, required this.net,
  });
  final int i;
  final String svc;
  final num qty, price, total, disc, sub, vat, net;
}

class _Totals {
  const _Totals({
    required this.beforeVat, required this.disc, required this.afterDisc,
    required this.vatAmt, required this.grand,
  });
  final num beforeVat, disc, afterDisc, vatAmt, grand;
}

// ═══════════════════════════════════════════════════════════════════════════
Future<Uint8List> generateInvoicePdf(Trx inv,ClientAndCompanyDataObj company) async {
  final pdf = pw.Document();
  final f = await _fonts();
  final logo = await _logo(company.companyImage);
  final lines = _lines(inv);
  final tot = _totals(inv, lines);
  final qr = _qrData(inv, tot);

  pdf.addPage(pw.MultiPage(
    pageTheme: pw.PageTheme(
      // A4 padding: 20px CSS is ~ 15pt
      margin: const pw.EdgeInsets.all(15),
      theme: pw.ThemeData.withFont(base: f.base, bold: f.bold),
    ),
    footer: (ctx) => pw.Container(
      margin: const pw.EdgeInsets.only(top: 8),
      child: pw.Row(
        mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
        children: [
          pw.SizedBox(),
          pw.Directionality(
            textDirection: pw.TextDirection.rtl,
            child: pw.Text('صفحة ${ctx.pageNumber} من ${ctx.pagesCount}',
                style: pw.TextStyle(font: f.bold, fontSize: 9)),
          ),
        ],
      ),
    ),
    build: (ctx) => [
      _header(inv, f, logo,company),
      pw.SizedBox(height: 15),
      _customerTable(inv, f,company),
      pw.SizedBox(height: 12),
      _detailsAndQr(inv, f, qr,company),
      pw.SizedBox(height: 12),
      _itemsTable(lines, f),
      pw.SizedBox(height: 10),
      _summarySection(inv, tot, f),
    ],
  ));
  return pdf.save();
}

// ─── Fonts / Logo ────────────────────────────────────────────────────S──────
Future<_PdfFonts> _fonts() async {
  try {
    // using Cairo as the closest Google Font alternative to Tahoma (sans-serif)
    return _PdfFonts(
      base: await PdfGoogleFonts.cairoRegular(),
      bold: await PdfGoogleFonts.cairoBold(),
      special: await PdfGoogleFonts.tajawalBold(), // نستخدم أميري للتميزS
    );
  } catch (_) {
    return _PdfFonts(base: pw.Font.helvetica(), bold: pw.Font.helveticaBold() ,special: pw.Font.helveticaBold());
  }
}

Future<pw.MemoryImage?> _logo(dynamic logoBase64) async {
  try {
    // إذا كانت القيمة base64 string من قاعدة البيانات
    if (logoBase64 != null && logoBase64 is String && logoBase64.isNotEmpty) {
      final decodedBytes = base64Decode(logoBase64);
      return pw.MemoryImage(decodedBytes);
    }
    
    // وإلا حاول تحميل من الـ assets
    final b = await rootBundle.load('assets/icon/logo.png');
    return pw.MemoryImage(b.buffer.asUint8List());
  } catch (_) {
    return null;
  }
}

// ─── Data ──────────────────────────────────────────────────────────────────
List<_Line> _lines(Trx inv) {
  final d = inv.saleInvoiceDetails ?? <SaleInvoiceDetails>[];
  return List.generate(d.length, (i) {
    final it = d[i];
    final q = (it.quantity ?? 0).toDouble();
    final p = (it.price ?? 0).toDouble();
    final t = (it.totalPrice ?? q * p).toDouble();
    final dc = (it.discount ?? it.totalDisc ?? 0).toDouble();
    final s = (it.totalPriceAfterDiscount ?? math.max(t - dc, 0)).toDouble();
    final v = (it.vatAmount ?? (s * ((it.vat ?? 15).toDouble() / 100))).toDouble();
    final n = (it.totalPriceAfterVat ?? (s + v)).toDouble();
    return _Line(
      i: i + 1,
      svc: _t(it.nameAr) != '-' ? _t(it.nameAr) : _t(it.nameEn, fb: _t(it.productCode, fb: 'Service')),
      qty: q, price: p, total: t, disc: dc, sub: s, vat: v, net: n,
    );
  });
}

_Totals _totals(Trx inv, List<_Line> l) {
  final bv = (inv.totalInvoice ?? l.fold<num>(0, (s, i) => s + i.total)).toDouble();
  final dc = (inv.totalDisc ?? l.fold<num>(0, (s, i) => s + i.disc)).toDouble();
  final ad = (inv.totalInvoiceAfterDisc ?? math.max(bv - dc, 0)).toDouble();
  final va = (inv.totalInvoiceVatAmount ?? l.fold<num>(0, (s, i) => s + i.vat)).toDouble();
  final gr = (inv.totalInvoiceAfterVat ?? (ad + va)).toDouble();
  return _Totals(beforeVat: bv, disc: dc, afterDisc: ad, vatAmt: va, grand: gr);
}

String _qrData(Trx inv, _Totals t) => [
  'Invoice: ${_t(inv.docNo)}', 'Client: ${_t(inv.clientName)}',
  'Date: ${_fmtDate(inv.docDate)}', 'Total: ${_fmtAmt(t.grand)}',
  if (_t(inv.qRCode) != '-') 'QR: ${_t(inv.qRCode)}',
].join('\n');

// ─── Header ────────────────────────────────────────────────────────────────
pw.Widget _header(Trx inv, _PdfFonts f, pw.MemoryImage? logo,ClientAndCompanyDataObj company) {
  return pw.Container(
    height: 125, // ~140px in pt
    padding: const pw.EdgeInsets.symmetric(vertical: 4),
    decoration: pw.BoxDecoration(
      border: pw.Border(
        top: pw.BorderSide(color: _black, width: 2),
        bottom: pw.BorderSide(color: _black, width: 2),
      ),
    ),
    child: pw.Row(
      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
      crossAxisAlignment: pw.CrossAxisAlignment.center,
      children: [
        pw.Container(
          width: 132, // ~176px
          alignment: pw.Alignment.centerLeft,
          child: logo != null
              ? pw.Image(logo, fit: pw.BoxFit.contain)
              : pw.Text('LOGO', style: pw.TextStyle(font: f.bold, fontSize: 11)),
        ),
        // LEFT: Company Info

        // CENTER: Invoice type
        pw.Column(
          mainAxisAlignment: pw.MainAxisAlignment.center,
          children: [
            pw.SizedBox(height: 10),
            pw.Text('Invoice', style: pw.TextStyle(font: f.bold, fontSize: 26)), // ~35px
            pw.SizedBox(height: 6),
            pw.Container(
              padding: const pw.EdgeInsets.symmetric(horizontal: 9, vertical: 4), // 6px 12px
              decoration: pw.BoxDecoration(
                border: pw.Border.all(color: _black, width: 1),
                borderRadius: pw.BorderRadius.circular(10),
              ),
              child: pw.Directionality(
                textDirection: pw.TextDirection.rtl,
                child: pw.Text('فاتورة ضريبية', style: pw.TextStyle(font: f.bold, fontSize: 12)),
              ),
            ),
            pw.SizedBox(height: 10),
          ],
        ),
        // RIGHT: Logo
        pw.Container(
          child: pw.Directionality(
            textDirection: pw.TextDirection.rtl,
            child: pw.Column(
              crossAxisAlignment: pw.CrossAxisAlignment.start,
              mainAxisAlignment: pw.MainAxisAlignment.center,
              children: [
                _cLine('الشركة', _t(company.companyName, fb: '-'), f),
                _cLine('رقم ضريبي', _t(company.branch?.taxNo, fb: '-'), f),
                _cLine('سجل تجارى', '${company.invoiceBranch?.commercialNo?.trim() ?? '-'}  ', f),
                _cLine('جوال', _t(company.branch?.phoneNo, fb: '-'), f),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}

pw.Widget _cLine(String lbl, String val, _PdfFonts f) => pw.Padding(
  padding: const pw.EdgeInsets.only(bottom: 1),
  child: pw.Directionality(
    textDirection: pw.TextDirection.rtl,
    child: pw.Row( // استخدمنا Row هنا لفصل التنسيق
      mainAxisSize: pw.MainAxisSize.min,
      children: [
        pw.Text('$lbl / ', style: pw.TextStyle(  font: lbl == 'سجل تجارى' ? f.special : f.bold, fontSize: 11, color: _companyBlue,lineSpacing: 1,),softWrap: false,
          overflow: pw.TextOverflow.visible,),
       pw.Text(
            val,
            style: pw.TextStyle(
              font: f.bold,
              fontSize: 11,
              color: _companyBlue,
            ),

        ),
      ],
    ),
  ),
);

// ─── rounded Info Table ────────────────────────────────────────────────────
pw.Widget _infoTable(List<List<String>> rows, _PdfFonts f) {
  return pw.Container(
    decoration: pw.BoxDecoration(
      border: pw.Border.all(color: _borderDdd, width: 1),
      borderRadius: pw.BorderRadius.circular(12),
    ),
    child: pw.Table(
      border: pw.TableBorder(
        verticalInside: pw.BorderSide(color: _borderDdd, width: 1),
        horizontalInside: pw.BorderSide(color: _borderDdd, width: 1),
      ),
      columnWidths: const {
        0: pw.FlexColumnWidth(1.2), // ~155px
        1: pw.FlexColumnWidth(2.8),
        2: pw.FlexColumnWidth(1.2), // ~155px
      },
      children: rows.map((r) => pw.TableRow(children: [
        // English label
        pw.Container(
          padding: const pw.EdgeInsets.all(4), // ~5px
          child: pw.Text(r[0], style: pw.TextStyle(font: f.bold, fontSize: 9, color: _labelBlue)),
        ),
        // Value
        pw.Container(
          padding: const pw.EdgeInsets.all(4),
          alignment: pw.Alignment.center,
          child: pw.Directionality(
            textDirection: _isAr(r[1]) ? pw.TextDirection.rtl : pw.TextDirection.ltr,
            child: pw.Text(r[1], textAlign: pw.TextAlign.center,
                style: pw.TextStyle(font: f.bold, fontSize: 9)),
          ),
        ),
        // Arabic label
        pw.Container(
          padding: const pw.EdgeInsets.all(4),
          alignment: pw.Alignment.centerRight,
          child: pw.Directionality(
            textDirection: pw.TextDirection.rtl,
            child: pw.Text(r[2], textAlign: pw.TextAlign.right,
                style: pw.TextStyle(font: f.bold, fontSize: 9, color: _labelBlue)),
          ),
        ),
      ])).toList(),
    ),
  );
}

// ─── Customer Info ─────────────────────────────────────────────────────────
pw.Widget _customerTable(Trx inv, _PdfFonts f,ClientAndCompanyDataObj company) => _infoTable([
  ['To Invited', _t(inv.clientName), 'العميل:'],
  ['VAT NO', _t(inv.ClientTaxNo), 'الرمز الضريبي:'],
  ['National Address', _t(company.client?.nationalAddress, fb: _t('-')), 'العنوان الوطني:'],
  ['Phone', _t(company.client?.phoneNo,fb: _t('company.client?.phoneNo')), 'جوال:'],
  ['Client Group', _t(company.client?.customerGroupName,fb: company.client?.customerGroupName??'-'), 'مجموعة العملاء:'],
  ['Notes', _t(inv.notes, fb: _t(inv.notes, fb: '-')), 'ملاحظات:'],
], f);

// ─── QR + Invoice Details ──────────────────────────────────────────────────
pw.Widget _detailsAndQr(Trx inv, _PdfFonts f, String qr,ClientAndCompanyDataObj company) {
  return pw.Row(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    children: [
      // LEFT: QR
      pw.Container(
        width: 105, height: 105, // 140px
        alignment: pw.Alignment.topCenter,
        transform: Matrix4.translationValues(0, -10, 0), // margin-top: -19px from css
        child: pw.BarcodeWidget(barcode: pw.Barcode.qrCode(), data: qr, width: 105, height: 105),
      ),
      pw.SizedBox(width:50),
      // RIGHT: Details table (width 80% visually)
      pw.Expanded(child: _infoTable([
        ['Date', _fmtDate(inv.docDate), 'التاريخ:'],
        ['Invoice NO', _t(inv.docNo), 'فاتورة رقم:'],
        ['Invoice Serial', _t(inv.serial, fb: _t('-')), 'سريال الفاتورة:'],
        ['Payment Type', _payType(inv.paymentType), 'نوع الدفع:'],
        ['Company Address', _t(company.branch?.nationalAddress, fb: '-'), 'عنوان الشركة:'],
        ['Branch', _t(inv.branchName, fb: 'الفرع الرئيسي'), 'الفرع:'],
      ], f)),
    ],
  );
}

// ─── Items Table ───────────────────────────────────────────────────────────
pw.Widget _itemsTable(List<_Line> lines, _PdfFonts f) {
  final hdrStyle = pw.TextStyle(font: f.bold, fontSize: 10.5, color: _labelBlue); // ~14px
  final headers = ['المجموع الصافي','الضريبة','م قبل الضريبة','الخصم','الاجمالي','السعر','العدد','الخدمة','م'];

  final headerRow = pw.TableRow(
    children: headers.map((h) => pw.Container(
      padding: const pw.EdgeInsets.symmetric(horizontal: 4, vertical: 9), // 12px 5px
      // decoration: pw.BoxDecoration(
      //   border: pw.Border.all(color: _black, width: 2),
      // ),
      alignment: pw.Alignment.center,

      child: pw.Center(
        child: pw.Directionality(
          textDirection: pw.TextDirection.rtl,
          child: pw.Text(h, textAlign: pw.TextAlign.center, style: hdrStyle),
        ),
      )
    )).toList(),
  );

  final bodyRows = lines.map((l) => pw.TableRow(
    children: [
      _bCell(_fmtAmt(l.net), f), _bCell(_fmtAmt(l.vat), f),
      _bCell(_fmtAmt(l.sub), f), _bCell(_fmtAmt(l.disc), f),
      _bCell(_fmtAmt(l.total), f), _bCell(_fmtAmt(l.price), f),
      _bCell('${l.qty.toInt()}', f),
      _bCell(l.svc, f, rtl: _isAr(l.svc)),
      _bCell('${l.i}', f),
    ],
  )).toList();

  if (lines.isEmpty) {
    bodyRows.add(pw.TableRow(children: [
      for (var i = 0; i < 8; i++) _bCell('', f),
      _bCell('لا توجد أصناف', f, rtl: true),
    ]));
  }

  return pw.Table(
    border: pw.TableBorder(
      left: pw.BorderSide(width: 1, color: _black), // approx border-left: 1px solid
      right: pw.BorderSide(width: 1, color: _black),
      top: pw.BorderSide(color: _black, width: 1.5),
      bottom: pw.BorderSide(width: 1, color: _border999),
      horizontalInside: pw.BorderSide(width: 1, color: _border999), 
      verticalInside: pw.BorderSide(width: 1, color: _black),
    ),
    columnWidths: _itemColWidths,
    children: [headerRow, ...bodyRows],
  );
}

final _itemColWidths = const <int, pw.TableColumnWidth>{
  0: pw.FlexColumnWidth(1.1), 1: pw.FlexColumnWidth(0.8),
  2: pw.FlexColumnWidth(1.1), 3: pw.FlexColumnWidth(0.7),
  4: pw.FlexColumnWidth(0.9), 5: pw.FlexColumnWidth(0.8),
  6: pw.FlexColumnWidth(0.6), 7: pw.FlexColumnWidth(2.0),
  8: pw.FlexColumnWidth(0.4),
};

pw.Widget _bCell(String txt, _PdfFonts f, {bool rtl = false}) => pw.Container(
  padding: const pw.EdgeInsets.symmetric(horizontal: 0, vertical: 10), // 14px 0
  alignment: pw.Alignment.center,
  child: pw.Directionality(
    textDirection: rtl ? pw.TextDirection.rtl : pw.TextDirection.ltr,
    child: pw.Text(txt, textAlign: pw.TextAlign.center,
        style: pw.TextStyle(font: f.base, fontSize: 9)),
  ),
);

// ─── Summary + الاعتماد ───────────────────────────────────────────────────
pw.Widget _summarySection(Trx inv, _Totals tot, _PdfFonts f) {
  return pw.Row(
    crossAxisAlignment: pw.CrossAxisAlignment.start,
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      // LEFT: Totals box (85% via flex or strict width)
      pw.Expanded(
        flex: 85,
        child: pw.Container(
          padding: const pw.EdgeInsets.symmetric(horizontal: 6, vertical: 4), // 5px 8px
          decoration: pw.BoxDecoration(
            border: pw.Border.all(color: _black, width: 1),
            borderRadius: pw.BorderRadius.circular(12),
          ),
          child: pw.Column(children: [
            _sumRow('المجموع قبل الضريبة:', tot.beforeVat, f),
            _sumRow('الخصم:', tot.disc, f),
            _sumRow('الإجمالي بعد الخصم:', tot.afterDisc, f),
            _sumRow('ضريبة القيمة المضافة:', tot.vatAmt, f),
            _sumGrand('الإجمالي شامل الضريبة:', tot.grand, f),
            _sumAmountWords(tot.grand, f),
          ]),
        ),
      ),
      pw.SizedBox(width: 15),
      // RIGHT: الاعتماد
      pw.Expanded(
        flex: 15,
        child: pw.Container(
          margin: const pw.EdgeInsets.only(top: 8), // margin: 10px auto
          alignment: pw.Alignment.topCenter,
          child: pw.Container(
            padding: const pw.EdgeInsets.symmetric(vertical: 4), // 5px 0
            decoration: pw.BoxDecoration(
              border: pw.Border(bottom: pw.BorderSide(color: _borderDdd, width: 1)),
            ),
            child: pw.Directionality(
              textDirection: pw.TextDirection.rtl,
              child: pw.Text('الاعتماد', style: pw.TextStyle(font: f.bold, fontSize: 11)),
            ),
          ),
        ),
      ),
    ],
  );
}

pw.Widget _sumRow(String lbl, num val, _PdfFonts f) => pw.Padding(
  padding: const pw.EdgeInsets.only(bottom: 4), // margin-bottom: 5px
  child: pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Text(_fmtAmt(val), style: pw.TextStyle(font: f.base, fontSize: 10)),
      pw.Directionality(textDirection: pw.TextDirection.rtl,
          child: pw.Text(lbl, textAlign: pw.TextAlign.right,
              style: pw.TextStyle(font: f.base, fontSize: 10))),
    ],
  ),
);

pw.Widget _sumGrand(String lbl, num val, _PdfFonts f) => pw.Container(
  margin: const pw.EdgeInsets.only(top: 2), // margin-top: 3px
  padding: const pw.EdgeInsets.only(top: 2), // padding-top: 3px
  decoration: pw.BoxDecoration(
    border: pw.Border(top: pw.BorderSide(color: _black, width: 1)),
  ),
  child: pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Text(_fmtAmt(val), style: pw.TextStyle(font: f.bold, fontSize: 12.5)), // 12.5pt
      pw.Directionality(textDirection: pw.TextDirection.rtl,
          child: pw.Text(lbl, textAlign: pw.TextAlign.right,
              style: pw.TextStyle(font: f.bold, fontSize: 12.5))),
    ],
  ),
);

// CSS shows: <div class="grand-total"><span>المطلوب دفعه :</span><span>...</span></div>
pw.Widget _sumAmountWords(num amount, _PdfFonts f) => pw.Container(
  margin: const pw.EdgeInsets.only(top: 2),
  padding: const pw.EdgeInsets.only(top: 2),
  decoration: pw.BoxDecoration(
    border: pw.Border(top: pw.BorderSide(color: _black, width: 1)),
  ),
  child: pw.Row(
    mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
    children: [
      pw.Directionality(textDirection: pw.TextDirection.rtl,
          child: pw.Text(_toWords(amount), textAlign: pw.TextAlign.right,
              style: pw.TextStyle(font: f.bold, fontSize: 12.5))),
      pw.Directionality(textDirection: pw.TextDirection.rtl,
          child: pw.Text('المطلوب دفعه :', style: pw.TextStyle(font: f.bold, fontSize: 12.5))),
    ],
  ),
);

// ─── Helpers ───────────────────────────────────────────────────────────────
String _payType(num? v) => v == 1 ? 'نقدا' : 'آجل';

String _fmtDate(String? d) {
  if (d == null || d.trim().isEmpty) return '-';
  try { return DateFormat('yyyy/M/d').format(DateTime.parse(d)); } catch (_) { return d; }
}

String _fmtAmt(num? v) => NumberFormat('#,##0.00', 'en_US').format((v ?? 0).toDouble());

String _t(dynamic v, {String fb = '-'}) {
  final s = v?.toString().trim() ?? '-';
  return (s.isEmpty || s.toLowerCase() == 'null') ? fb : s;
}

bool _isAr(String s) => RegExp(r'[\u0600-\u06FF]').hasMatch(s);

// ─── Arabic number to words ────────────────────────────────────────────────
String _toWords(num a) {
  final w = a.floor(); final fr = ((a - w) * 100).round();
  final ww = _intWords(w);
  return fr == 0 ? '$ww ريال سعودي' : '$ww ريال و${_intWords(fr)} هللة';
}

String _intWords(int n) {
  if (n == 0) return 'صفر';
  final parts = <String>[]; final groups = <int>[]; var v = n;
  while (v > 0) { groups.add(v % 1000); v ~/= 1000; }
  for (var i = groups.length - 1; i >= 0; i--) {
    final g = groups[i]; if (g == 0) continue;
    final gw = _triplet(g); final sc = _scale(i, g);
    if (sc.isEmpty) parts.add(gw);
    else if (g == 1 || g == 2) parts.add(sc);
    else parts.add('$gw $sc');
  }
  return parts.join(' و');
}

String _triplet(int n) {
  const h = ['','مائة','مائتان','ثلاثمائة','أربعمائة','خمسمائة','ستمائة','سبعمائة','ثمانمائة','تسعمائة'];
  const u = ['','واحد','اثنان','ثلاثة','أربعة','خمسة','ستة','سبعة','ثمانية','تسعة'];
  const t = ['عشرة','أحد عشر','اثنا عشر','ثلاثة عشر','أربعة عشر','خمسة عشر','ستة عشر','سبعة عشر','ثمانية عشر','تسعة عشر'];
  const d = ['','عشرة','عشرون','ثلاثون','أربعون','خمسون','ستون','سبعون','ثمانون','تسعون'];
  final p = <String>[]; final hd = n ~/ 100; final r = n % 100;
  if (hd > 0) p.add(h[hd]);
  if (r > 0) {
    if (r < 10) p.add(u[r]);
    else if (r < 20) p.add(t[r - 10]);
    else { final tn = r ~/ 10; final un = r % 10; p.add(un == 0 ? d[tn] : '${u[un]} و${d[tn]}'); }
  }
  return p.join(' و');
}

String _scale(int i, int v) {
  switch (i) {
    case 0: return '';
    case 1: return v == 1 ? 'ألف' : v == 2 ? 'ألفان' : (v >= 3 && v <= 10) ? 'آلاف' : 'ألف';
    case 2: return v == 1 ? 'مليون' : v == 2 ? 'مليونان' : (v >= 3 && v <= 10) ? 'ملايين' : 'مليون';
    case 3: return v == 1 ? 'مليار' : v == 2 ? 'ملياران' : (v >= 3 && v <= 10) ? 'مليارات' : 'مليار';
    default: return '';
  }
}
