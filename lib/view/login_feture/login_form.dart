import 'dart:io';
import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// Imports (Keep your existing imports)
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/base_url_feature/base_url_feature.dart';
import 'package:aljadco_open_balance/view/login_feture/cubit/login_cubit.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/select_user_drop_widget.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/home_view.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/login_button.dart';
import 'package:aljadco_open_balance/view/login_feture/widgets/select_branch_widget.dart';
import '../../core/local_service/cubit/local_cubit.dart';
import '../../core/widgets/custom_form_field.dart';

class LoginForm extends StatefulWidget {
  const LoginForm({Key? key}) : super(key: key);

  @override
  State<LoginForm> createState() => _LoginFormState();
}

class _LoginFormState extends State<LoginForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController passwordController = TextEditingController();
  bool isObscure = true;
  String companyName = '';

  @override
  void initState() {
    super.initState();
    _initializeData();
  }

  @override
  void dispose() {
    passwordController.dispose(); // ✅ المهم جداً لتجنب تسريب الذاكرة
    super.dispose();
  }

  Future<void> _initializeData() async {
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Utils.loadAllowToUpdateFromCache();
      if (mounted) {
        final cubit = LoginCubit.get(context);
        cubit.getLoginDataInfo();
        cubit.getBaseUrl();
        cubit.getBranches();
      }
    });
    _loadCompanyName();
  }

  Future<void> _loadCompanyName() async {
    final savedData = await AuthLocalDataSource.getUser(boxName: 'company_name');
    if (mounted) {
      setState(() {
        companyName = savedData?['name'] ?? '';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<LoginCubit, LoginState>(
      listener: (context, state) {
        _handleStateListener(context, state);
      },
      builder: (context, state) {
        var cubit = LoginCubit.get(context);
        bool isLoading = state is LoginLoadingState || state is GetLoginDataInfoLoadingState;

        return Scaffold(
          backgroundColor: Colors.blueGrey[50], // خلفية أهدأ قليلاً
          body: Directionality(
            textDirection: TextDirection.rtl,
            child: Center(
              child: SingleChildScrollView(
                physics: const BouncingScrollPhysics(),
                child: Container(
                  width: MediaQuery.sizeOf(context).width > 550 ? 480 : double.infinity,
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Hero( // إضافة حركة سلسة لو فيه انتقال
                    tag: 'login_card',
                    child: Card(
                      elevation: 12,
                      shadowColor: Colors.black12,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(28)),
                      child: Padding(
                        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              _buildHeader(cubit),
                              const SizedBox(height: 25),

                              // User Selection Section
                              if (cubit.loginData?.users.isNotEmpty == true) ...[
                                _buildLabel(context, keyString.username_label, "المستخدم"),
                                const SizedBox(height: 10),
                                SelectUserDropWidget(cubit: cubit),
                                const SizedBox(height: 20),
                              ],

                              // Password Section
                              _buildLabel(context, keyString.password_label, "كلمة المرور"),
                              const SizedBox(height: 10),
                              CustomFormField(
                                hint: AppLocalizations.of(context)!.translate(keyString.enter_password_hint),
                                controller: passwordController,
                                isPassword: isObscure,
                                suffix: IconButton(
                                  icon: Icon(isObscure ? Icons.visibility_outlined : Icons.visibility_off_outlined),
                                  onPressed: () => setState(() => isObscure = !isObscure),
                                  color: Colors.blueGrey,
                                ),
                                validator: (v) => v!.isEmpty ? AppLocalizations.of(context)?.translate(keyString.password_required) : null,
                              ),

                              // Branch Selection Section
                              if (cubit.selectedUser?.branches?.isNotEmpty ?? false) ...[
                                const SizedBox(height: 20),
                                _buildLabel(context, keyString.branch_label, "الفرع"),
                                const SizedBox(height: 10),
                                SelectBranchWidget(cubit: cubit),
                              ],

                              const SizedBox(height: 35),

                              // Login Action
                              SizedBox(
                                width: double.infinity,
                                height: 56,
                                child: LoginButton(
                                  onPressed: isLoading ? null : () => _performLogin(cubit),
                                  text: AppLocalizations.of(context)?.translate(keyString.login_button) ?? "دخول",
                                ),
                              ),

                              const SizedBox(height: 20),
                              _buildFooterActions(context),

                              const Divider(height: 40, thickness: 1),
                              Text(
                                "${AppLocalizations.of(context)?.translate(keyString.your_version) ?? 'إصدار'}: ${Utils.versionApp}",
                                style: TextStyle(color: Colors.grey[500], fontSize: 13, letterSpacing: 1.1),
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
          ),
        );
      },
    );
  }

  // --- UI Components ---

  Widget _buildHeader(LoginCubit cubit) {
    return Column(
      children: [
        Align(
          alignment: Alignment.topLeft,
          child: IconButton(
            onPressed: () => cubit.getLoginDataInfo(),
            icon: const Icon(Icons.sync_rounded, color: Colors.blueGrey),
            tooltip: "تحديث البيانات",
          ),
        ),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.blue.withOpacity(0.08),
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.inventory_2_rounded, size: 50, color: Colors.blue), // أيقونة تعبر عن الجرد
        ),
        const SizedBox(height: 16),
        Text(
          AppLocalizations.of(context)?.translate(keyString.welcome_message) ?? "نظام الجرد الإلكتروني",
          textAlign: TextAlign.center,
          style: const TextStyle(fontWeight: FontWeight.w900, fontSize: 24, color: Colors.black87),
        ),
        if (companyName.isNotEmpty) ...[
          const SizedBox(height: 4),
          Text(
            companyName,
            style: const TextStyle(fontSize: 16, color: Colors.blue, fontWeight: FontWeight.w500),
          ),
        ],
      ],
    );
  }

  Widget _buildLabel(BuildContext context, String key, String fallback) {
    return Align(
      alignment: Alignment.centerRight,
      child: Text(
        AppLocalizations.of(context)?.translate(key) ?? fallback,
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w700, color: Colors.blueGrey[700]),
      ),
    );
  }

  Widget _buildFooterActions(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        TextButton.icon(
          onPressed: () async {
            Utils.base_url = '';
            await AuthLocalDataSource.saveUser(boxName: 'base_url', data: {'base_url': ''});
            if (mounted) Utils.navigateToAndFinish(context, BaseUrlFeature());
          },
          icon: const Icon(Icons.settings_ethernet, size: 18),
          label: Text(
            AppLocalizations.of(context)?.translate(keyString.change_server_url) ?? "إعدادات السيرفر",
            style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
          ),
          style: TextButton.styleFrom(foregroundColor: Colors.blueGrey),
        ),
        IconButton(
          onPressed: () => context.read<LocaleCubit>().toggleLocale(),
          icon: const Icon(Icons.language_rounded, color: Colors.blueGrey),
        )
      ],
    );
  }

  // --- Logic Helpers ---

  void _performLogin(LoginCubit cubit) {
    if (_formKey.currentState!.validate()) {
      cubit.login(
        userName: cubit.selectedUser?.userName ?? '',
        password: passwordController.text,
      );
    }
  }

  void _handleStateListener(BuildContext context, LoginState state) {
    if (state is GetLoginDataInfoLoadingState || state is LoginLoadingState || state is BranchLoadingState) {
      Utils.showLoadingScreen(context);
    } else if (state is GetLoginDataInfoSuccesState ||
        state is LoginSuccessState ||
        state is BranchSuccessState ||
        state is LoginErrorState ||
        state is GetLoginDataInfoErrorState) {
      Utils.hideLoadingScreen(context);
    }

    if (state is LoginSuccessState && !Platform.isWindows) {
      Utils.navigateToAndFinish(context, HomeView());
    }

    if (state is LoginErrorState) {
      Utils.snackBarFailed(context, message: state.error);
    }

    if (state is GetLoginDataInfoErrorState) {
      Utils.snackBarFailed(context, message: state.error);
    }
  }
}