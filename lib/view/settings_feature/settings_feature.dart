import 'dart:io';

import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/about_us_feature/view/about_us_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/data_delation_feature/view/data_delation_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/offline_page_feature/view/offline_page_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/privacy_policy_feature/view/privacy_policy_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/support/support_view.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/terms_and_conditions/terms_and_conditions_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/const/colors.dart';
import '../../core/local_service/cubit/local_cubit.dart';
import '../../core/network/local/connectivty_service.dart';
import '../../core/shorebird_helper/cubit/update_cubit.dart';
import '../../core/shorebird_helper/update_manager.dart';

class SettingsView extends StatelessWidget {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    var cubit = LoginCubit.get(context);
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        title:Text( AppLocalizations.of(context)!.translate(keyString.settings),style: AppStyles.bold24(context),),
      backgroundColor: AppColors.selectedColor,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          bottom: Radius.circular(20.r),
        ),
      ),),
      body: ListView(
        children: [
          settingsItem(
            title:
             AppLocalizations.of(context)!.translate(keyString.support),
            icon: Icons.support_agent,
            iconColor: AppColors.mainColor,
            onTap: () {
              Utils.navigateTo(context, SupportView());

            },
          ),
          settingsItem(
            title:
             AppLocalizations.of(context)!.translate(keyString.privacy_policy),
            icon: Icons.privacy_tip,
            iconColor: AppColors.mainColor,
            onTap: () {
              Utils.navigateTo(context, PrivacyPolicyView());

            },
          ),
          settingsItem(
            title:
             AppLocalizations.of(context)!.translate(keyString.terms_conditions),
            icon: Icons.description,
            iconColor: AppColors.mainColor,
            onTap: () {
              Utils.navigateTo(context, TermsAndConditionsView());

            },
          ),
          settingsItem(
            title:
             AppLocalizations.of(context)!.translate(keyString.data_delation),
            icon: Icons.delete,
            iconColor: AppColors.mainColor,
            onTap: () {
              Utils.navigateTo(context, DataDeletionView());

            },
          ),
          settingsItem(
            title:
             AppLocalizations.of(context)!.translate(keyString.about_us),
            icon: Icons.info,
            iconColor: AppColors.mainColor,
            onTap: () {
Utils.navigateTo(context, AboutUsView());
            },
          ),


          if(!Platform.isWindows&& Utils.ifGoogleOrIOSRelease==true)
            settingsItem(
              title: AppLocalizations.of(context)!
                  .translate(keyString.check_update),
              icon: Icons.system_update_alt,
              iconColor: AppColors.mainColor,
              trailing: BlocBuilder<UpdateCubit, UpdateState>(
                builder: (_, state) {
                  if (state is UpdateChecking) {
                    return const SizedBox(
                      height: 16,
                      width: 16,
                      child: CircularProgressIndicator(strokeWidth: 2),
                    );
                  }
                  return SizedBox();
                },
              ),
              onTap: ()async {
                await const UpdateManager().checkForUpdates(context);
                // context.read<UpdateCubit>().checkAppUpdate(
                //   currentVersion: Utils.versionApp,
                //   code: Utils.code,
                // );
              },
            ),
          settingsItem(
            title:
          AppLocalizations.of(context)!.translate(keyString.language),
            icon: Icons.translate,
            iconColor: AppColors.mainColor,
            trailing:  AppLocalizations.of(context)?.locale == Locale('ar')?Text('AR'):Text('EN'),
            onTap: () {
              context.read<LocaleCubit>().toggleLocale();
            },
          ),
          settingsItem(
            title:
            AppLocalizations.of(context)!.translate(keyString.offline_mode),
            icon: Icons.wifi,
            iconColor: AppColors.mainColor,
           // trailing: Icon(Icons.wifi,color: AppColors.selectedColor,),
              // مثال داخل زر حفظ الفاتورة
              onTap: () async {
              if(InvoiceCubit.get(context).allItemsByGroupmodel==null||InvoiceCubit.get(context).allItemsByGroupsList!.isEmpty){
                InvoiceCubit.get(context).getAllItemsByGroup();
                InvoiceCubit.get(context).loadItemsFromCache();

              }
              InvoiceCubit.get(context).noConnection=true;
               Utils.navigateToAndFinish(context, OfflinePage());
              }
          ),
          settingsItem(
            title:
            AppLocalizations.of(context)!.translate(keyString.logout),
            icon: Icons.logout,
            iconColor: AppColors.error,
            onTap: () {
              cubit.logout(context);
            },
          ),

        ],
      ),
      // Add this to pin it to the bottom of the screen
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

  settingsItem({
    required String title,
    required IconData icon,
    Widget? trailing,
    Color? iconColor,
    void Function()? onTap,
  }) {
    return Column(
      children: [
        ListTile(
          title: Text(title),
          leading: Icon(
            icon,
            color: iconColor ?? AppColors.mainColor,
          ),
          trailing: trailing,
          onTap: onTap,
        ),
        Divider(color: AppColors.mainColor,)
      ],
    );
  }
}
