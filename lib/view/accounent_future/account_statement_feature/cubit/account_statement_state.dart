part of 'account_statement_cubit.dart';

@immutable
sealed class AccountStatementState {}

final class AccountStatementInitial extends AccountStatementState {}
final class AccountStatementLoadingState extends AccountStatementState {}
final class AccountStatementSuccessState extends AccountStatementState {}
final class AccountStatementErrorState extends AccountStatementState {
  final String error;
  AccountStatementErrorState(this.error);
}
final class AccountNamesLoadingState extends AccountStatementState {}
final class AccountNamesSuccessState extends AccountStatementState {}
final class AccountNamesErrorState extends AccountStatementState {
  final String error;
  AccountNamesErrorState(this.error);
}
final class SearchCustomersLoadingState extends AccountStatementState {}
final class SearchCustomersSuccessState extends AccountStatementState {}
final class SearchCustomersErrorState extends AccountStatementState {
  final String error;
  SearchCustomersErrorState(this.error);
}


final class AddAccountStatementLoadingState extends AccountStatementState {}
final class AddAccountStatementSuccessState extends AccountStatementState {
  final String message;
  AddAccountStatementSuccessState(this.message);
}
final class AddAccountStatementErrorState extends AccountStatementState {
  final String error;
  AddAccountStatementErrorState(this.error);
}
final class SelectCostCenterState extends AccountStatementState {}
final class ChangeMovementSelectionState extends AccountStatementState {}
final class DeleteAccountStatementLoadingState extends AccountStatementState {}
final class DeleteAccountStatementSuccessState extends AccountStatementState {
  final String message;
  DeleteAccountStatementSuccessState(this.message);
}
final class DeleteAccountStatementErrorState extends AccountStatementState {
  final String error;
  DeleteAccountStatementErrorState(this.error);
}
final class GetCurrenciesLoadingState extends AccountStatementState {}
final class GetCurrenciesSuccessState extends AccountStatementState {

}
final class GetCurrenciesErrorState extends AccountStatementState {
  final String error;
  GetCurrenciesErrorState(this.error);
}
final class GetAccountReportInitLoadingState extends AccountStatementState {}
final class GetAccountReportInitSuccessState extends AccountStatementState {

}
final class GetAccountReportInitErrorState extends AccountStatementState {
  final String error;
  GetAccountReportInitErrorState(this.error);
}
final class SelectTreasuryState extends AccountStatementState {}
final class SearchAccountNameLoadingState extends AccountStatementState {}
final class SearchAccountNameSuccessState extends AccountStatementState {

}
final class SearchAccountNameErrorState extends AccountStatementState {
  final String error;
  SearchAccountNameErrorState(this.error);
}
final class GetTransactionInitLoadingState extends AccountStatementState {}
final class GetTransactionInitSuccessState extends AccountStatementState {

}
final class GetTransactionInitErrorState extends AccountStatementState {
  final String error;
  GetTransactionInitErrorState(this.error);
}

final class SearchSalesPersonLoadingState extends AccountStatementState {}
final class SearchSalesPersonSuccessState extends AccountStatementState {

}
final class SearchSalesPersonErrorState extends AccountStatementState {
  final String error;
  SearchSalesPersonErrorState(this.error);
}
final class classCalculateInstallmentSuccessState extends AccountStatementState {
}
final class classCalculateInstallmentErrorState extends AccountStatementState {
  final String error;
  classCalculateInstallmentErrorState(this.error);
}
