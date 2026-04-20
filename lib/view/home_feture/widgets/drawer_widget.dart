import 'dart:io';

import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:flutter/material.dart';

import '../../../core/local_service/cubit/local_cubit.dart';
import '../../../core/shorebird_helper/cubit/update_cubit.dart';
import '../../../core/shorebird_helper/update_manager.dart';
import 'package:flutter_bloc/flutter_bloc.dart';


class DrawerWidget extends StatelessWidget {
   DrawerWidget({Key? key, required this.cubit}) : super(key: key);
  final LoginCubit cubit;
  final ScrollController _scrollController = ScrollController();
  @override
  Widget build(BuildContext context) {
    var loginCubit = LoginCubit.get(context);
    return Drawer(
      child: Column(
            children: [
              Container(
                height: 200,
                width: double.infinity,
                padding: EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: Colors.transparent,
                
                ),
                child: Image.asset('assets/icon/logo.png'),
              ),

    Expanded(
      child: Column(
        children: [
          Expanded(
            child: RawScrollbar(padding: EdgeInsets.zero,
              controller: _scrollController,
              thumbVisibility: true, // This keeps the scroll line visible
              trackVisibility: true, // This shows the path the bar moves in
              thickness: 6, // Thickness of the line
              thumbColor: AppColors.mainColor, // Customize the color
              radius: const Radius.circular(10),
              child: SingleChildScrollView(
                controller: _scrollController,
                     child: Column  (children:[





                     ]


                     ),
                   ),
            ),
          ),
          Divider(color: AppColors.mainColor,),
          if(!Platform.isWindows)
            drawerItem(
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
          drawerItem(
            title:
            AppLocalizations.of(context)!.translate(keyString.language),
            icon: Icons.translate,
            iconColor: AppColors.mainColor,
            trailing:  AppLocalizations.of(context)?.locale == Locale('ar')?Text('AR'):Text('EN'),
            onTap: () {
              context.read<LocaleCubit>().toggleLocale();
            },
          ),

          drawerItem(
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
    ),
    Center(
      child: Text(
        Utils.versionApp,
        style: AppStyles.bold18(context)
            .copyWith(color: AppColors.mainColor),
      ),
    ),
    const SizedBox(height: 20),
          ],
        ),
    );
  }

  drawerItem({
    required String title,
    required IconData icon,
    Widget? trailing,
    Color? iconColor,
    void Function()? onTap,
  }) {
    return ListTile(
      title: Text(title),
      leading: Icon(
        icon,
        color: iconColor ?? AppColors.mainColor,
      ),
      trailing: trailing,
      onTap: onTap,
    );
  }
}
