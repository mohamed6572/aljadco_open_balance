import 'dart:io';

import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/base_url_feature/cubit/base_url_cubit.dart';
import 'package:aljadco_open_balance/view/login_feture/login_form.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../core/local_service/cubit/local_cubit.dart';

class BaseUrlFeature extends StatefulWidget {
  BaseUrlFeature({super.key});

  @override
  State<BaseUrlFeature> createState() => _BaseUrlFeatureState();
}

class _BaseUrlFeatureState extends State<BaseUrlFeature> {
  TextEditingController userNameController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  TextEditingController codeController = TextEditingController();
  TextEditingController secretController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  bool isLoading = false;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => BaseUrlCubit(),
      child: BlocConsumer<BaseUrlCubit, BaseUrlState>(
        listener: (context, state) {
          if (state is BaseUrlSuccses) {
            Utils.hideLoadingScreen(context);
            Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => LoginForm(),
                  settings:
                  RouteSettings(arguments: BaseUrlCubit.get(context).name),
                ));
          }
          if (state is BaseUrlError) {
            Utils.hideLoadingScreen(context);
            Utils.snackBarFailed(context, message: state.message);
          }
          if (state is BaseUrlLoading) {
            Utils.showLoadingScreen(context);
          }
        },
        builder: (context, state) {
          var cubit = BaseUrlCubit.get(context);
          return Scaffold(
              backgroundColor: Colors.grey[100],
              appBar: Utils.appBar(
                title: AppLocalizations.of(context)!
                    .translate(keyString.settings) ??
                    '',
                context: context,
                actions: [
                  IconButton(
                    onPressed: () {
                      context.read<LocaleCubit>().toggleLocale();
                    },
                    icon: Icon(Icons.translate, color: AppColors.white),
                  ),
                  IconButton(
                    icon: Icon(Icons.qr_code_scanner, color: AppColors.white),
                    onPressed: () {
                      cubit.scanQrCode(context);
                    },
                  ),
                ],
              ),
              body: isLoading
                  ? Center(child: CircularProgressIndicator())
                  : Center(
                child: SingleChildScrollView(
                  padding: EdgeInsets.symmetric(horizontal: 24.w),
                  child: Container(
                    constraints: BoxConstraints(maxWidth: 450.w),
                    child: Card(
                      elevation: 8,
                      shadowColor: Colors.black26,
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(20)),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 24.0, vertical: 32.0),
                        child: Form(
                          key: formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: EdgeInsets.all(20.w),
                                decoration: BoxDecoration(
                                  color: AppColors.mainColor
                                      .withOpacity(0.1),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.settings_remote_rounded,
                                  size: 60.sp,
                                  color: AppColors.mainColor,
                                ),
                              ),
                              24.verticalSpace,
                              Text(
                                AppLocalizations.of(context)!.translate(
                                    keyString.please_insert_url_data),
                                style: AppStyles.bold18(context)
                                    .copyWith(color: Colors.black87),
                                textAlign: TextAlign.center,
                              ),
                              16.verticalSpace,
                              Container(
                                padding: EdgeInsets.all(12.w),
                                decoration: BoxDecoration(
                                  color: Colors.amber.withOpacity(0.1),
                                  borderRadius:
                                  BorderRadius.circular(12.r),
                                ),
                                child: Row(
                                  children: [
                                    Icon(Icons.info_outline,
                                        color: Colors.amber[800],
                                        size: 20.sp),
                                    12.horizontalSpace,
                                    Expanded(
                                      child: Text(
                                        AppLocalizations.of(context)!
                                            .translate(keyString
                                            .please_insert_code_or_secret),
                                        style: AppStyles.regular14(
                                            context)
                                            .copyWith(
                                            color: Colors.amber[900]),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              24.verticalSpace,
                              _buildLabel(AppLocalizations.of(context)!
                                  .translate(keyString.your_code) ??
                                  "Code"),
                              8.verticalSpace,
                              TextFormField(
                                controller: codeController,
                                validator: (v) {
                                  if (v!.isEmpty &&
                                      secretController.text.isEmpty) {
                                    return AppLocalizations.of(context)!
                                        .translate(
                                        keyString.code_is_required);
                                  }
                                  return null;
                                },
                                decoration: _inputDecoration(
                                  hint: AppLocalizations.of(context)!
                                      .translate(keyString.your_code),
                                  icon: Icons.code_rounded,
                                ),
                              ),
                              16.verticalSpace,
                              _buildLabel(AppLocalizations.of(context)!
                                  .translate(keyString.your_secret) ??
                                  "Secret"),
                              8.verticalSpace,
                              TextFormField(
                                controller: secretController,
                                validator: (v) {
                                  if (v!.isEmpty &&
                                      codeController.text.isEmpty) {
                                    return AppLocalizations.of(context)!
                                        .translate(
                                        keyString.secret_is_required);
                                  }
                                  return null;
                                },
                                decoration: _inputDecoration(
                                  hint: AppLocalizations.of(context)!
                                      .translate(keyString.your_secret),
                                  icon: Icons.security_rounded,
                                ),
                              ),
                             // if (Utils.ifGoogleOrIOSRelease) ...[
                             //    16.verticalSpace,
                             //    Container(
                             //      padding: EdgeInsets.symmetric(
                             //          horizontal: 8.w),
                             //      decoration: BoxDecoration(
                             //        color: Colors.grey[50],
                             //        borderRadius:
                             //        BorderRadius.circular(12.r),
                             //        border: Border.all(
                             //            color: Colors.grey[200]!),
                             //      ),
                             //      child: CheckboxListTile(
                             //        activeColor: AppColors.selectedColor,
                             //        title: Text(
                             //          AppLocalizations.of(context)!
                             //              .translate(keyString
                             //              .follow_with_updates),
                             //          style:
                             //          AppStyles.regular14(context).copyWith(color: Colors.black87),
                             //        ),
                             //        value: Utils.allowToUpdate,
                             //        onChanged: (v) {
                             //          if (v == null) return;
                             //          cubit.setAllowToUpdate(v);
                             //        },
                             //        contentPadding: EdgeInsets.zero,
                             //        controlAffinity:
                             //        ListTileControlAffinity.leading,
                             //      ),
                             //    ),
                             // ],
                              32.verticalSpace,
                              SizedBox(
                                width: double.infinity,
                                height: 55.h,
                                child: ElevatedButton(
                                  onPressed: () async {
                                    if (formKey.currentState!
                                        .validate()) {
                                      cubit.getBaseUrl(
                                          code: codeController.text,
                                          secret: secretController.text);
                                    }
                                  },
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AppColors.mainColor,
                                    shape: RoundedRectangleBorder(
                                      borderRadius:
                                      BorderRadius.circular(12.r),
                                    ),
                                    elevation: 3,
                                  ),
                                  child: Text(
                                    AppLocalizations.of(context)!
                                        .translate(keyString.save),
                                    style: AppStyles.bold18(context)
                                        .copyWith(color: Colors.white),
                                  ),
                                ),
                              ),
                              24.verticalSpace,
                              Text(
                                "${AppLocalizations.of(context)!.translate(keyString.your_version) ?? 'Version'}: ${Utils.versionApp}",
                                style: AppStyles.regular14(context)
                                    .copyWith(color: Colors.grey),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildLabel(String text) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        text,
        style: TextStyle(
            fontSize: 14.sp,
            fontWeight: FontWeight.bold,
            color: Colors.blueGrey[800]),
      ),
    );
  }

  InputDecoration _inputDecoration({required String hint, required IconData icon}) {
    return InputDecoration(
      prefixIcon: Icon(icon, color: AppColors.mainColor),
      hintText: hint,
      hintTextDirection: TextDirection.ltr,
      filled: true,
      fillColor: Colors.grey[50],
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: Colors.grey[300]!),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
        borderSide: BorderSide(color: AppColors.mainColor, width: 2),
      ),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
    );
  }
}