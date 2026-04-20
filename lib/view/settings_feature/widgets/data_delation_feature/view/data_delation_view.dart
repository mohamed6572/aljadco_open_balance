import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/const/styles.dart';
import '../../../../../core/local_service/l10n/data_deletion_text.dart';

class DataDeletionView extends StatelessWidget {
  const DataDeletionView({super.key});
  Future<void> _openEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: 'info@aljadco.sa',
      queryParameters: {
        'subject': 'User Data Deletion - AlJadco',
        'body': 'Hello AlJadco Team,\n\nI would like to request the deletion of my account and all related data.\n\nThank you.',
      },
    );
    if (!await launchUrl(
      emailUri,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch email client';
    }
  }
  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: Utils.appBar(
        title: isAr ? 'حذف البيانات' : 'Data Deletion',
        context: context,
      ),
      body: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: _decoration(),
        child: RichText(
      textAlign: isAr ? TextAlign.right : TextAlign.left,
        text: TextSpan(
          style: const TextStyle(fontSize: 16, height: 1.6, color: Colors.black),
          children: [
            TextSpan(
              text: DataDeletionText.getText(context)
                  .replaceAll('info@aljadco.sa', ''),
            ),
            TextSpan(
              text: 'info@aljadco.sa',
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
              recognizer: TapGestureRecognizer()
                ..onTap = _openEmail,
            ),
          ],
        ),
      ),
      ),
      bottomNavigationBar: Container(
        height: 100.h,
        decoration: BoxDecoration(
          color: Colors.transparent,
          border: Border(
            top: BorderSide(color: AppColors.mainColor.withOpacity(0.2), width: 1),
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Your Digital Signature Icon

            InkWell(
              onTap: (){

                launchUrl(Uri.parse('https://aljadco.sa'));
              },
              child: Text(
                "Developed by Aljadco Team",
                style: AppStyles.bold18(context).copyWith(
                  color: Colors.grey,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            InkWell(
              onTap: (){

                launchUrl(Uri.parse('https://mohamed6572.github.io/'));
              },
              child: Text(
                "Developer Mohamed Hany",
                style: AppStyles.medium14(context).copyWith(
                  color: Colors.grey,
                  letterSpacing: 0.5,
                ),
              ),
            ),
            // Company Branding
            Text(
              "© 2026 Aljadco Company | ${Utils.versionApp}",
              style: AppStyles.regular14(context).copyWith(
                color: Colors.grey.withOpacity(0.6),
                letterSpacing: 0.5,
              ),


            ),

          ],
        ),
      ),
    );
  }

  BoxDecoration _decoration() => BoxDecoration(
    color: Colors.white,
    borderRadius: BorderRadius.circular(10),
    boxShadow: [
      BoxShadow(
          color: Colors.grey.withOpacity(.5),
          blurRadius: 5,
          offset: const Offset(0, 3))
    ],
  );
}