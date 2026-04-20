part of 'return_invoice_cubit.dart';

@immutable
sealed class ReturnInvoiceState {}

final class ReturnInvoiceInitial extends ReturnInvoiceState {}
final class ChangeView extends ReturnInvoiceState {}

class InvoiceLoadingState extends ReturnInvoiceState {
  final bool isLoadingMore;

  InvoiceLoadingState({this.isLoadingMore = false});
}

class PrintLoadingState extends ReturnInvoiceState {}

class PrintSuccessState extends ReturnInvoiceState {}

class PrintErrorState extends ReturnInvoiceState {
  final String error;

  PrintErrorState(this.error);
}
class InvoiceSuccessState extends ReturnInvoiceState {}

class InvoiceErrorState extends ReturnInvoiceState {
  final String error;

  InvoiceErrorState(this.error);
}
class InvoiceReturnLoadingState extends ReturnInvoiceState {
  final bool isLoadingMore;

  InvoiceReturnLoadingState({this.isLoadingMore = false});
}

class InvoiceReturnSuccessState extends ReturnInvoiceState {}

class InvoiceReturnErrorState extends ReturnInvoiceState {
  final String error;

  InvoiceReturnErrorState(this.error);
}




class FetchInvoiceLoadingState extends ReturnInvoiceState {}

class FetchInvoiceSuccessState extends ReturnInvoiceState {}

class FetchInvoiceErrorState extends ReturnInvoiceState {
  final String error;

  FetchInvoiceErrorState(this.error);
}