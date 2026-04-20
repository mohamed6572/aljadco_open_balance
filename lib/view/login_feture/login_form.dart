import 'dart:io';

import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/base_url_feature/base_url_feature.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/select_user_drop_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/home_view.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/login_button.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/select_branch_widget.dart';

import '../../core/local_service/cubit/local_cubit.dart';
import '../../core/network/local/casheHelper.dart';
import '../../core/shorebird_helper/update_manager.dart';
import '../../core/widgets/custom_form_field.dart';
import '../home_feture/dashboard_layout.dart';

class LoginForm extends StatefulWidget {
  LoginForm({Key? key}) : super(key: key);

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  bool isObscure = true;

  Future<void> _checkForUpdates() async {
    debugPrint('🔄 [LoginForm] Checking for app updates...');
    await const UpdateManager().checkForUpdates(context);
  }

  /// ✅ Load company name from local storage (replaces old getName)
  _loadCompanyName() async {
    final savedName = await AuthLocalDataSource.getUser(boxName: 'company_name');
    setState(() {
      name = savedName?['name'] ?? '';
    });
  }

  var name = '';

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      debugPrint('🚀 [LoginForm] initState callback started');
      
      // ✅ Load allowToUpdate from cache first
      await Utils.loadAllowToUpdateFromCache();
      debugPrint('✅ [LoginForm] allowToUpdate loaded: ${Utils.allowToUpdate}');
      
      if (mounted) {
        LoginCubit.get(context).getLoginDataInfo();
        debugPrint('🔄 [LoginForm] Calling getLoginDataInfo()');
        
        _checkForUpdates();
        debugPrint('🔄 [LoginForm] Calling _checkForUpdates()');
      }
    });

    _loadCompanyName();  // ✅ Better naming
    LoginCubit.get(context).getBaseUrl();
    LoginCubit.get(context).getBranches();
    LoginCubit.get(context).getDashboardData();
  }
  final TextEditingController _dropDownSearchController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        if (state is GetLoginDataInfoLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is GetLoginDataInfoSuccesState) {
          Utils.hideLoadingScreen(context);
        }
        if (state is GetLoginDataInfoErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }

        if (state is LoginSuccessState) {
          Utils.hideLoadingScreen(context);
          if (!Platform.isWindows) {
            Utils.navigateToAndFinish(context, HomeView());
          }
          if (Platform.isWindows || Platform.isMacOS) {
            LoginCubit.get(context).getDashboardData();
            Utils.navigateToAndFinish(context, DashboardLayout());
          }
        }
        if (state is LoginErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is LoginLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is BranchLoadingState) {
          Utils.showLoadingScreen(context);
        }
        if (state is BranchSuccessState || state is BranchErrorState) {
          Utils.hideLoadingScreen(context);
        }
        if (state is GetDashboardDataErrorState) {
          Utils.hideLoadingScreen(context);
        }
      },
      builder: (context, state) {
        var cubit = LoginCubit.get(context);

        return Scaffold(
          backgroundColor: Colors.grey[100],
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: SingleChildScrollView(
                child: Container(
                  width: MediaQuery.sizeOf(context).width > 550 ? 450 : double.infinity,
                  margin: const EdgeInsets.all(20),
                  child: Card(
                    elevation: 8,
                    shadowColor: Colors.black26,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 32.0),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.stretch,
                          children: [
                            Align(
                              alignment: AlignmentGeometry.topEnd,
                              child: IconButton(onPressed: (){
                                LoginCubit.get(context).getLoginDataInfo();
                              }, icon: Icon(Icons.refresh)),
                            ),
                            CircleAvatar(
                              radius: 40,
                              backgroundColor: Colors.blue.withValues(alpha: 0.1),
                              child: const Icon(Icons.lock_person_rounded, size: 45, color: Colors.blue),
                            ),
                            const SizedBox(height: 20),
                            Text(
                              AppLocalizations.of(context)?.translate(keyString.welcome_message) ?? "مرحباً بك",
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22, color: Colors.black87),
                            ),
                            Text(
                              name,
                              textAlign: TextAlign.center,
                              style: const TextStyle(fontSize: 16, color: Colors.blue, fontWeight: FontWeight.w600),
                            ),


                            const SizedBox(height: 30),
if(cubit.loginData?.users.isNotEmpty==true)
                            _buildLabel(AppLocalizations.of(context)?.translate(keyString.username_label) ?? "المستخدم"),
                            const SizedBox(height: 8),
                            if(cubit.loginData?.users.isNotEmpty==true)

                              SelectUserDropWidget(cubit: cubit),
                            const SizedBox(height: 20),
                            _buildLabel(AppLocalizations.of(context)?.translate(keyString.password_label) ?? "كلمة المرور"),
                            const SizedBox(height: 8),
                            CustomFormField(
                              hint: AppLocalizations.of(context)!.translate(keyString.enter_password_hint),
                              controller: passwordController,
                              isPassword: isObscure,
                              suffix: IconButton(
                                icon: Icon(isObscure ? Icons.visibility : Icons.visibility_off, color: Colors.grey),
                                onPressed: () => setState(() => isObscure = !isObscure),
                              ),
                              validator: (v) => v!.isEmpty ? AppLocalizations.of(context)?.translate(keyString.password_required) : null,
                            ),
                            if (cubit.selectedUser?.branches != null && cubit.selectedUser!.branches.isNotEmpty) ...[
                              const SizedBox(height: 20),
                              _buildLabel(AppLocalizations.of(context)?.translate(keyString.branch_label) ?? "الفرع"),
                              const SizedBox(height: 8),
                              SelectBranchWidget(cubit: cubit),
                            ],
                            const SizedBox(height: 30),
                            SizedBox(
                              height: 55,
                              child: LoginButton(
                                onPressed: () {
                                  debugPrint('branch : ${cubit.selectedBranch?.nameAr} -- ${cubit.selectedBranch?.branchId} -- ${cubit.selectedBranch?.id}');
                                  if (_formKey.currentState!.validate()) {
                                    cubit.login(
                                      userName: cubit.selectedUser?.userName ?? '',
                                      password: passwordController.text,
                                    );
                                  }
                                },
                                text: AppLocalizations.of(context)?.translate(keyString.login_button) ?? "دخول",
                              ),
                            ),
                            const SizedBox(height: 15),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                TextButton(
                                  onPressed: () async {
                                    Utils.base_url = '';
                                    await AuthLocalDataSource.saveUser(boxName: 'base_url', data: {'base_url': ''});
                                    // ignore: use_build_context_synchronously
                                    Utils.navigateToAndFinish(context,  BaseUrlFeature());
                                  },
                                  child: Text(
                                    AppLocalizations.of(context)?.translate(keyString.change_server_url) ?? "تغيير السيرفر",
                                    style: const TextStyle(color: Colors.blueGrey, fontSize: 13),
                                  ),
                                ),
                                  TextButton(
                                    onPressed: () {
                                      context.read<LocaleCubit>().toggleLocale();
                                    },
                                    child: Icon(Icons.translate, color: Colors.blueGrey, size: 18)
                                  )
                              ],
                            ),
                            const Divider(height: 30),
                            Center(
                              child: Text(
                                "${AppLocalizations.of(context)?.translate(keyString.your_version) ?? 'إصدار'}: ${Utils.versionApp}",
                                style: const TextStyle(color: Colors.grey, fontSize: 12),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildLabel(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.blueGrey[800]),
    );
  }
}