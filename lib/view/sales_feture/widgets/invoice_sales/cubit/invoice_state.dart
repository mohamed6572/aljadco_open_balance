part of 'invoice_cubit.dart';

@immutable
abstract class InvoiceState {}

class InvoiceInitial extends InvoiceState {}
class ChangeView extends InvoiceState {}
class SelectedScreenSettingState extends InvoiceState {}
class InvoicePriceUpdated extends InvoiceState {}

class InvoiceLoadingState extends InvoiceState {
  final bool isLoadingMore;

  InvoiceLoadingState({this.isLoadingMore = false});
}

class InvoiceSuccessState extends InvoiceState {}

class InvoiceErrorState extends InvoiceState {
  final String error;

  InvoiceErrorState(this.error);
}

class PrintLoadingState extends InvoiceState {}

class PrintSuccessState extends InvoiceState {}

class PrintErrorState extends InvoiceState {
  final String error;

  PrintErrorState(this.error);}
class GetInvoiceInitLoadingState extends InvoiceState {}

class GetInvoiceInitSuccessState extends InvoiceState {}

class GetInvoiceInitErrorState extends InvoiceState {
  final String error;

  GetInvoiceInitErrorState(this.error);
}
class GetOpenBalanceInitLoadingState extends InvoiceState {}

class GetOpenBalanceInitSuccessState extends InvoiceState {}

class GetOpenBalanceInitErrorState extends InvoiceState {
  final String error;

  GetOpenBalanceInitErrorState(this.error);
}
class GetItemOfferLoadingState extends InvoiceState {}

class GetItemOfferSuccessState extends InvoiceState {}

class GetItemOfferErrorState extends InvoiceState {
  final String error;

  GetItemOfferErrorState(this.error);
}
class GetInvoiceSerialLoadingState extends InvoiceState {}

class GetInvoiceSerialSuccessState extends InvoiceState {}

class GetInvoiceSerialErrorState extends InvoiceState {
  final String error;

  GetInvoiceSerialErrorState(this.error);
}
class CreateOpenBalanceLoadingState extends InvoiceState {}

class CreateOpenBalanceSuccessState extends InvoiceState {}

class CreateOpenBalanceErrorState extends InvoiceState {
  final String error;

  CreateOpenBalanceErrorState(this.error);
}

class CalculatePriceState extends InvoiceState {}

class RemoveItemState extends InvoiceState {}



class AddItemState extends InvoiceState {}
class ClearDiscountState extends InvoiceState {}
class DistributeDiscountState extends InvoiceState {}

class ClearSelectedItemsState extends InvoiceState {}
class InvoiceClearedState extends InvoiceState {}

class ChangePaymentTypeState extends InvoiceState {}

class ClearInvoiceDataState extends InvoiceState {}

class UpdateedQuantityState extends InvoiceState {}

class OpenBalanceBarcodeLoadingState extends InvoiceState {}

class OpenBalanceBarcodeSuccessState extends InvoiceState {
  final String barcode;

  OpenBalanceBarcodeSuccessState(this.barcode);
}

class OpenBalanceBarcodeErrorState extends InvoiceState {
  final String message;

  OpenBalanceBarcodeErrorState(this.message);
}

class OpenBalanceBranchChangedState extends InvoiceState {}
class InvoiceUpdatedState extends InvoiceState {}

