part of 'login_cubit.dart';

@immutable
abstract class LoginState {}

class AppInitial extends LoginState {}

class ChoseBranchState extends LoginState {}


class LoginLoadingState extends LoginState {}

class LoginSuccessState extends LoginState {}

class LoginErrorState extends LoginState {
  final String error;

  LoginErrorState(this.error);
}

class GetUserDataLoadingState extends LoginState {}

class GetUserDataSuccesState extends LoginState {}

class GetUserDataErrorState extends LoginState {
  final String error;

  GetUserDataErrorState(this.error);
}class GetLoginDataInfoLoadingState extends LoginState {}

class GetLoginDataInfoSuccesState extends LoginState {}

class GetLoginDataInfoErrorState extends LoginState {
  final String error;

  GetLoginDataInfoErrorState(this.error);
}

class BranchLoadingState extends LoginState {}

class BranchSuccessState extends LoginState {}

class BranchErrorState extends LoginState {
  final String error;

  BranchErrorState(this.error);
}

class GetUserRolesLoadingState extends LoginState {}

class GetUserRolesSuccessState extends LoginState {}

class GetUserRolesErrorState extends LoginState {
  final String error;

  GetUserRolesErrorState(this.error);
}
class GetDashboardDataLoadingState extends LoginState {}

class GetDashboardDataSuccessState extends LoginState {}

class GetDashboardDataErrorState extends LoginState {
  final String error;

  GetDashboardDataErrorState(this.error);
}

class GetAppInitLoadingState extends LoginState {}

class GetAppInitSuccessState extends LoginState {}

class GetAppInitErrorState extends LoginState {
  final String error;

  GetAppInitErrorState(this.error);
}


