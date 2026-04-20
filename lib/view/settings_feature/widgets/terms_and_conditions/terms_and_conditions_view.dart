import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/l10n/terms_text.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';

class TermsAndConditionsView extends StatelessWidget {
  const TermsAndConditionsView({Key? key}) : super(key: key);
  Future<void> _openTermsWebsite() async {
    final Uri url = Uri.parse('https://aljadco.sa/terms-and-conditions');
    if (!await launchUrl(
      url,
      mode: LaunchMode.externalApplication,
    )) {
      throw 'Could not launch $url';
    }
  }
  @override
  Widget build(BuildContext context) {
    final sections = TermsText.getSections(context);
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: Utils.appBar(
        title:
            AppLocalizations.of(context)!.translate(keyString.terms_conditions),
        context: context,
      ),
      body: Container(
        margin: const EdgeInsets.all(20),
        padding: const EdgeInsets.all(20),
        decoration: _boxDecoration(),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      isAr ? 'الشرط والاحكام' : 'Terms & Conditions',
                      style: const TextStyle(
                          fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                    SizedBox(width: 5,),
                    IconButton(icon:Icon(Icons.link,color: AppColors.selectedColor),onPressed: _openTermsWebsite,)

                  ],
                ),
              ),
              const SizedBox(height: 20),
              ...sections.map((e) => buildSection(e, isAr)),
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

  Widget buildSection(TermsSection section, bool isAr) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          section.title,
          style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Text(
          section.content,
          textAlign: isAr ? TextAlign.right : TextAlign.left,
          style: const TextStyle(fontSize: 16, height: 1.6),
        ),
        const SizedBox(height: 20),
      ],
    );
  }

  BoxDecoration _boxDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(10),
      boxShadow: [
        BoxShadow(
          color: Colors.grey.withOpacity(0.5),
          spreadRadius: 1,
          blurRadius: 5,
          offset: const Offset(0, 3),
        ),
      ],
    );
  }
}
