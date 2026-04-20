import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:fluentui_system_icons/fluentui_system_icons.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';

import '../../../core/local_service/cubit/local_cubit.dart';
import '../../settings_feature/settings_feature.dart';

PreferredSizeWidget HomeAppBar(
        {required String name,
        required BuildContext context,
        required GlobalKey<ScaffoldState> scaffoldKey}) =>
    AppBar(
        backgroundColor: AppColors.selectedColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(
            bottom: Radius.circular(20.r),
          ),
        ),
        title: Center(
          child: Text(
            Utils.versionApp,
            style:
                AppStyles.bold18(context).copyWith(color: AppColors.mainColor),
          ),
        ),
        leading:IconButton(
            onPressed: () {
              Utils.navigateTo(context, SettingsView());
            },
            icon: Icon(
              Icons.settings,
              color: AppColors.white,
            )),
        actions: [

              MediaQuery.sizeOf(context).width > 550
                  ? IconButton(
                  onPressed: () {
                    LoginCubit.get(context).logout(context);
                  },
                  icon: Icon(
                    Icons.login_outlined,
                    color: AppColors.error,
                  ))
                  : SizedBox(),
              IconButton(
                  onPressed: () {
                    context.read<LocaleCubit>().toggleLocale();
                  },
                  icon: Icon(
                    Icons.translate,
                    color: AppColors.white,
                  )),

          SizedBox(
            width: 20.w,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(40.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [

                Text.rich(
                  TextSpan(
                    children: [
                      TextSpan(
                        text:
                            '  ${AppLocalizations.of(context)!.translate(keyString.hello)} ,',
                        style: AppStyles.bold20(context),
                      ),
                      TextSpan(
                        text: '$name : ${userData?.branchName}',
                        style: AppStyles.bold20(context)
                            .copyWith(color: AppColors.mainColor),
                      ),
                    ],
                  ),
                ),


              ],
            ),
          ),
        ));
