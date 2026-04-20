import 'dart:convert';
import 'dart:developer';

import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/models/roles_model.dart';
import 'package:aljadco_open_balance/view/login_feture/models/loginDataInfo_model.dart';
import 'package:aljadco_open_balance/view/login_feture/repository/login_repositroy.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/branch_model.dart';

import 'package:aljadco_open_balance/models/login_model_2.dart';
import 'package:aljadco_open_balance/view/login_feture/login_form.dart';

import 'package:meta/meta.dart';

import '../../../core/local_service/key_string.dart';

import 'dart:convert';
import 'package:http/http.dart' as http;


part 'login_state.dart';

class LoginCubit extends Cubit<LoginState> {
  LoginCubit(this.repository) : super(AppInitial());
  LoginRepository repository;


  static LoginCubit get(context) => BlocProvider.of(context);

  int? selectedBranchIndex;
  BranchObj? selectedBranch;
  UserModel? selectedUser;
  int? companyId;
  int? Id;
  String? branchName;

/////////////////////////
  LoginModel? loginModel;
  BranchModel? branchModel;




  void changeSelectedBranchIndex(int? index) {
    selectedBranchIndex = index;
    selectedBranch= selectedUser?.branches[index??0];

    emit(ChoseBranchState());
  }
  void changeUser(int? newIndex) {
    selectedUser = loginData?.users[newIndex??0];
    emit(ChoseBranchState());
  }
  void getBaseUrl () async {
    var base_url =await AuthLocalDataSource.getUser(boxName: 'base_url');
    debugPrint('the base url $base_url');
    Utils.base_url = base_url['base_url'];
    debugPrint('the base url ${Utils.base_url}');
  }
  Future<void> login({
    required String userName,
    required String password,
    bool rememberMe = true,
    bool getRoles = false,
  }) async
  {

    var base_url =await AuthLocalDataSource.getUser(boxName: 'base_url');
    debugPrint('the base url ${base_url['base_url']}');
    String aljadco_api = '${base_url['base_url']}Login';

    debugPrint('login');
    debugPrint(aljadco_api);
    debugPrint(jsonEncode({
      'userName': userName,
      'password': password,
      'branchId': selectedBranch?.branchId,
      'companyId': selectedBranch?.companyId,
      'rememberMe': rememberMe,
      'getRoles': getRoles,
    }));
    emit(LoginLoadingState());
    final String url = aljadco_api;
    try {
      final response = await http.post(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode({
          'userName': userName,
          'password': password,
          'branchId': selectedBranch?.branchId,
          'companyId': selectedBranch?.companyId,
          'rememberMe': rememberMe,
          'getRoles': getRoles,
        }),
      );
      debugPrint({
        'userName': userName,
        'password': password,
        'branchId': selectedBranch?.branchId,
        'companyId': selectedBranch?.companyId,
        'rememberMe': rememberMe,
        'getRoles': getRoles,
      }.toString());

debugPrint('company id ${selectedBranch?.companyId}');
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        debugPrint('the data $data');

        if (data['IsSuccess']) {
          debugPrint('the user data ${data['Obj']['BranchSettings']['ApproveInvoice']}');
          loginModel = LoginModel.fromJson(data);
          debugPrint('the login model data ${loginModel!.obj?.accessToken}');
          debugPrint('the login model data ${loginModel!.obj?.branchId}');
          debugPrint('the login model data ${loginModel!.obj?.branchName}');
          await AuthLocalDataSource.saveUser(
              boxName: 'user', data: loginModel!.obj!.toJson());



          debugPrint('the model data ${loginModel!.obj?.accessToken}');
          debugPrint('the model data ${loginModel!.obj?.toJson()}');
          await AuthLocalDataSource.saveUser(
              boxName: 'branchId', data: {'branchId': int.tryParse(loginModel!.obj?.branchId??'0'),});
          await AuthLocalDataSource.saveUser(
              boxName: 'if_invoice_approve', data: {'if_invoice_approve': data['Obj']['BranchSettings']['ApproveInvoice'] ??true});
          await AuthLocalDataSource.saveUser(
              boxName: 'branchName', data: {'branchName': loginModel!.obj?.branchName,});

          getUserData();
          emit(LoginSuccessState());
        } else {
          debugPrint(data['Message']);
          emit(LoginErrorState(data['Message'] ?? 'Login failed'));
        }
      } else {
        final data = jsonDecode(response.body);
        debugPrint('Server error: ${data['Message']=='ÙØ³ØªØ®Ø¯Ù ØºÙØ± ÙÙØ¬ÙØ¯' ? 'مستخدم غير موجود' : data['Message']}');

        emit(LoginErrorState('Server error: ${data['Message']=='ÙØ³ØªØ®Ø¯Ù ØºÙØ± ÙÙØ¬ÙØ¯' ? 'مستخدم غير موجود' : data['Message']}'));
      }
    } catch (e) {
      debugPrint(e.toString());
      emit(LoginErrorState('Error: $e'));
    }
  }
  void disposeCubits(BuildContext context) {


  }

  void logout(BuildContext context, {bool ifUpdate = false}) {
    debugPrint('logout');

    AuthLocalDataSource.removeUser(boxName: 'user');
    debugPrint('delete user');
    AuthLocalDataSource.removeUser(boxName: 'branchId');
    AuthLocalDataSource.removeUser(boxName: 'if_invoice_approve');
    AuthLocalDataSource.removeUser(boxName: keyString.kCachedItemsByGroup);
    debugPrint('delete branch');
    AuthLocalDataSource.removeUser(boxName: 'branchName');
    selectedBranchIndex = null;
    companyId = null;
    Id = null;
    branchName = null;

    disposeCubits(context);
    if(ifUpdate==false)
    Utils.navigateToAndFinish(context, LoginForm());

  }

  Future<void> getUserData() async {
    emit(GetUserDataLoadingState());
    try {
      final userJson = await AuthLocalDataSource.getUser(boxName: 'user');
      var IfInvoideApprove = await AuthLocalDataSource.getUser(boxName: 'if_invoice_approve');

      // Use a helper to safely parse the ID which might be String or Int
      int parseId(dynamic value) {
        if (value is int) return value;
        if (value is String) return int.tryParse(value) ?? 0;
        return 0;
      }

      // Fix the typo 'BranchId,' -> 'BranchId'
      Id = parseId(userJson['BranchId']);
      BrId = parseId(userJson['BranchId']);

      // Safe casting for boolean
      IfInvoideApproved = IfInvoideApprove['if_invoice_approve'] ?? true;

      // Safe casting for strings
      branchName = (userJson['BranchName'] ?? "").toString();
      BranchName = (userJson['BranchName'] ?? "").toString();

      debugPrint('======Bearer ${userJson['AccessToken']}======================');

      userData = ObjLogin.fromJson(userJson);

      emit(GetUserDataSuccesState());
    } catch (e) {
      debugPrint('Error getting user data: $e');
      emit(GetUserDataErrorState('Failed to load user data: $e'));
    }
  }


  Future<void> getBranches() async {
    var base_url =await AuthLocalDataSource.getUser(boxName: 'base_url');
    var user =await AuthLocalDataSource.getUser(boxName: 'user');
    String aljadco_branch_api = '${base_url['base_url']}LoginData';
    debugPrint('getBranches');

    debugPrint('the user $user');

    debugPrint('putData token ${userData?.accessToken}');
    debugPrint('the url $aljadco_branch_api');
    emit(BranchLoadingState());
    final String url = aljadco_branch_api;
    try {
      final response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        if (data['IsSuccess']) {
          debugPrint('the branch data $data');
          //branchModel = BranchModel.fromJson(data['Obj']['branches']);
          branchModel = BranchModel.fromJson(data);
          emit(BranchSuccessState());
        } else {
          debugPrint('Branch failed: ${data['Message']}');
          emit(BranchErrorState(data['Message'] ?? 'Branch failed'));
        }
      } else {
        debugPrint('Server error: ${response.statusCode}');
        emit(BranchErrorState('Server error: ${response.statusCode}'));
      }
    } catch (e) {
      log('Error: $e');
      emit(BranchErrorState('Error: $e'));
    }
  }




LoginDataObj? loginData ;
  Future<void> getLoginDataInfo() async {
    emit(GetLoginDataInfoLoadingState());
    selectedUser = null;
    selectedBranch = null;
    loginData = null;
    try {
      final responce = await repository.getLoginDataInfo();

      loginData = responce.obj;

      emit(GetLoginDataInfoSuccesState());
    } catch (e) {
      debugPrint('Error: $e');
      emit(GetLoginDataInfoErrorState('Error: $e'));
    }
  }
}







