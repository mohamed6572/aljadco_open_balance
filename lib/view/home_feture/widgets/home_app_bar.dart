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
        leading: Icon(
          FontAwesomeIcons.circleUser,
          size: 40,
          color: AppColors.white,
        ),
        actions: [
          IconButton(
            onPressed: () {
              scaffoldKey.currentState?.openDrawer();
            },
            icon: Icon(
              FluentIcons.list_16_filled,
              size: 40,
              color: AppColors.mainColor,
            ),
          ),
          SizedBox(
            width: 20.w,
          ),
        ],
        bottom: PreferredSize(
          preferredSize: Size.fromHeight(80.h),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 20.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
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
                            text: '$name',
                            style: AppStyles.bold20(context)
                                .copyWith(color: AppColors.mainColor),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(
                      width: MediaQuery.sizeOf(context).width * 0.6,


                      child: Text.rich(
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        TextSpan(
                          children: [
                            TextSpan(
                              text:
                                  '  ${AppLocalizations.of(context)!.translate(keyString.branch_label)} : ',
                              style: AppStyles.bold20(context),
                            ),
                            TextSpan(
                              text: '${userData?.branchName}',
                              style: AppStyles.bold20(context)
                                  .copyWith(color: AppColors.mainColor),

                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                Row(
                  children: [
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
                    IconButton(
                        onPressed: () {
                          Utils.navigateTo(context, SettingsView());
                        },
                        icon: Icon(
                          Icons.settings,
                          color: AppColors.white,
                        )),
                    // IconButton(
                    //   onPressed: () async {
                    //     double progress = 0.0;
                    //     late void Function(void Function()) dialogSetState;
                    //
                    //     showDialog(
                    //       context: context,
                    //       barrierDismissible: false,
                    //       builder: (context) {
                    //         return StatefulBuilder(
                    //           builder: (context, setState) {
                    //             dialogSetState = setState; // capture the setState
                    //             return AlertDialog(
                    //               title: Text('Downloading Update'),
                    //               content: Column(
                    //                 mainAxisSize: MainAxisSize.min,
                    //                 children: [
                    //                   Text('The update is being downloaded...'),
                    //                   SizedBox(height: 16),
                    //                   Text('Downloading... ${(progress * 100).toInt()}%'),
                    //                   SizedBox(height: 10),
                    //                   LinearProgressIndicator(value: progress),
                    //                 ],
                    //               ),
                    //             );
                    //           },
                    //         );
                    //       },
                    //     );
                    //
                    //     for (int i = 1; i <= 10; i++) {
                    //       await Future.delayed(Duration(milliseconds: 300));
                    //       progress = i * 0.1;
                    //       dialogSetState(() {}); // trigger rebuild of dialog
                    //     }
                    //
                    //    // Navigator.of(context, rootNavigator: true).pop(); // close dialog
                    //   },
                    //   icon: Icon(Icons.save, color: Colors.white),
                    // )
                  ],
                ),
              ],
            ),
          ),
        ));
