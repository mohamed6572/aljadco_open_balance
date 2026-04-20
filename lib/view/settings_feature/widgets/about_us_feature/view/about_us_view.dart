import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../../core/const/colors.dart';
import '../../../../../core/const/styles.dart';
import '../../../../../core/local_service/l10n/about_us_text.dart';

class AboutUsView extends StatelessWidget {
  const AboutUsView({super.key});

  @override
  Widget build(BuildContext context) {
    final sections = AboutUsText.getSections(context);
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: Utils.appBar(
        title: AppLocalizations.of(context)!.translate(keyString.about_us),
        context: context,
      ),
      body: _container(
        Column(
          children: [
            Center(
              child: Text(
                isAr ? 'عن AlJadco' : 'About AlJadco',
                style:
                const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            ...sections.map((e) => _section(e, isAr)),
          ],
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

  Widget _section(SectionModel s, bool isAr) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Text(s.title,
          style:
          const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
      const SizedBox(height: 10),
      Text(
        s.content,
        textAlign: isAr ? TextAlign.right : TextAlign.left,
        style: const TextStyle(fontSize: 16, height: 1.6),
      ),
      const SizedBox(height: 20),
    ],
  );

  Widget _container(Widget child) => Container(
    margin: const EdgeInsets.all(20),
    padding: const EdgeInsets.all(20),
    decoration: _decoration(),
    child: SingleChildScrollView(child: child),
  );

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