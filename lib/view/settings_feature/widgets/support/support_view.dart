import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/support/widgets/back_ground_shapes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/const/colors.dart';
import '../../../../core/const/styles.dart';
import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../../../../core/widgets/custom_button.dart';

class SupportView extends StatelessWidget {
  String phone='920035349';
  String email='info@aljadco.sa';
  String whatsappNumber='920035349';

  void supportCall() async {
    final Uri callUri = Uri(scheme: 'tel', path: phone);
    if (await canLaunchUrl(callUri)) {
      await launchUrl(callUri);
    } else {
      // Handle error - you can use a SnackBar here
      debugPrint('Could not launch call');
    }
  }

  void supportEmail() async {
    final Uri emailUri = Uri(
      scheme: 'mailto',
      path: email,
      // Use queryParameters for cleaner encoding of spaces and special characters
      queryParameters: {
        'subject': 'Support Request: Aljadco ',
        'body': 'Hello, I need help with...',
      },
    );

    if (await canLaunchUrl(emailUri)) {
      await launchUrl(emailUri);
    } else {
      debugPrint('Could not launch email');
    }
  }

  void supportWhatsApp() async {
    // Clean the number: WhatsApp links require country code and no '+' or '00'
    // For Saudi Arabia: ensure it starts with 966
    String cleanNumber = whatsappNumber.replaceAll(RegExp(r'\s+'), '');
    if (!cleanNumber.startsWith('966')) {
      cleanNumber = '966$cleanNumber';
    }

    final Uri whatsappUri = Uri.parse("https://wa.me/$cleanNumber?text=${Uri.encodeComponent('Hello, I need help with... ')} ");

    if (await canLaunchUrl(whatsappUri)) {
      await launchUrl(whatsappUri, mode: LaunchMode.externalApplication);
    } else {
      debugPrint('Could not launch WhatsApp');
    }
  }
  @override
  Widget build(BuildContext context) {
    final isAr = Localizations.localeOf(context).languageCode == 'ar';

    return Scaffold(
      appBar: Utils.appBar(context:context, title:  AppLocalizations.of(context)!.translate(keyString.support),),
      body: Stack(
        children: [
          buildBackgroundShapes(context),

             Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.0.sp),
              child: Scaffold(
                backgroundColor: Colors.transparent,
                body: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Title Section with subtle animation
                    TweenAnimationBuilder(
                      tween: Tween<double>(begin: 0, end: 1),
                      duration: Duration(seconds: 1),
                      builder: (context, value, child) {
                        return Opacity(
                          opacity: value,
                          child: Transform.translate(
                            offset: Offset(0, -10 * value),
                            child: child,
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          Icon(
                            Icons.support_agent,
                            color: AppColors.mainColor,
                            size: 70, // Larger icon size for more impact
                          ),
                         10.verticalSpace,
                          Text(
                         isAr?   'للدعم والمساعدة':"Support",
                            style: TextStyle(
                              fontSize: 28,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                              letterSpacing: 1.0,
                            ),
                            textAlign: TextAlign.center,
                          ),
                       10.verticalSpace,
                          Text(
                          isAr?  'تواصل معنا على الرقم التالي':"Contact us at the following number.",
                            style: TextStyle(
                              fontSize: 18,
                              color: Colors.grey.shade700,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        10.verticalSpace,
                          Text(
                            phone ,
                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.w600,
                              color: AppColors.mainColor,
                              letterSpacing: 0.5,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ],
                      ),
                    ),
                 20.horizontalSpace,

                    // Action Buttons Section with shadows and spacing
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        // Call Button
                        Expanded(
                          child: CustomButton(
                    height: 50,
                            text: 'Call',
                            color: AppColors.mainColor,
                            onTap: () => supportCall(),
                          ),
                        ),
                       15.horizontalSpace,

                        // Email Button
                        Expanded(
                          child: CustomButton(
                            height: 50,
                            text: 'Email',
                            color: AppColors.selectedColor,
                            onTap: () => supportEmail(),
                          ),
                        ),


                        // WhatsApp Button

                      ],
                    ),
                    10.verticalSpace,
                    CustomButton(
                      height: 50,
                      text: "WhatsApp",
                      color: Colors.green,
                      onTap: () => supportWhatsApp(),
                    ),

                  ],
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
              ),

          ),

        ],
      ),
      
    );
  }
}
