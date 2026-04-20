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

class SearchCustomersLoadingState extends InvoiceState {}

class SearchCustomersSuccessState extends InvoiceState {}

class SearchCustomersErrorState extends InvoiceState {
  final String error;

  SearchCustomersErrorState(this.error);
}
class PrintLoadingState extends InvoiceState {}

class PrintSuccessState extends InvoiceState {}

class PrintErrorState extends InvoiceState {
  final String error;

  PrintErrorState(this.error);
}
class GetReturnedQuntityLoadingState extends InvoiceState {}

class GetReturnedQuntitySuccessState extends InvoiceState {}

class GetReturnedQuntityErrorState extends InvoiceState {
  final String error;

  GetReturnedQuntityErrorState(this.error);
}
class GetClientsLoading extends InvoiceState {}

class GetClientsSuccess extends InvoiceState {}

class GetClientsError extends InvoiceState {
  final String error;

  GetClientsError(this.error);
}

class GetOfflineInvoicesLoadingState extends InvoiceState {}

class GetOfflineInvoicesSuccessState extends InvoiceState {}

class GetOfflineInvoicesErrorState extends InvoiceState {
  final String error;

  GetOfflineInvoicesErrorState(this.error);
}

class SaveOfflineInvoicesLoadingState extends InvoiceState {}

class SaveOfflineInvoicesSuccessState extends InvoiceState {}

class SaveOfflineInvoicesErrorState extends InvoiceState {
  final String error;

  SaveOfflineInvoicesErrorState(this.error);
}


class SearchSaleOfferLoadingState extends InvoiceState {}

class SearchSaleOfferSuccessState extends InvoiceState {}

class SearchSaleOfferErrorState extends InvoiceState {
  final String error;

  SearchSaleOfferErrorState(this.error);
}

class GetCustomersLoadingState extends InvoiceState {}

class GetCustomersSuccessState extends InvoiceState {}

class GetCustomersErrorState extends InvoiceState {
  final String error;

  GetCustomersErrorState(this.error);
}
class GetInvoiceInitLoadingState extends InvoiceState {}

class GetInvoiceInitSuccessState extends InvoiceState {}

class GetInvoiceInitErrorState extends InvoiceState {
  final String error;

  GetInvoiceInitErrorState(this.error);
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

class CalculatePriceState extends InvoiceState {}

class RemoveItemState extends InvoiceState {}

class SearchProductLoadingState extends InvoiceState {}

class SearchProductSuccessState extends InvoiceState {}

class SearchProductErrorState extends InvoiceState {
  final String error;

  SearchProductErrorState(this.error);
}

class AddItemState extends InvoiceState {}
class ClearDiscountState extends InvoiceState {}
class DistributeDiscountState extends InvoiceState {}

class ClearSelectedItemsState extends InvoiceState {}
class InvoiceClearedState extends InvoiceState {}

class ChangePaymentTypeState extends InvoiceState {}

class ClearInvoiceDataState extends InvoiceState {}

class UpdateedQuantityState extends InvoiceState {}

class SearchInvoiceLoadingState extends InvoiceState {}

class SearchInvoiceSuccessState extends InvoiceState {}

class CreateInvoiceLoadingState extends InvoiceState {}

class CreateInvoiceSuccessState extends InvoiceState {
  final String invoiceId;

  CreateInvoiceSuccessState(this.invoiceId);
}

class CreateInvoiceErrorState extends InvoiceState {
  final String error;

  CreateInvoiceErrorState(this.error);
}

class FetchInvoiceLoadingState extends InvoiceState {}

class FetchInvoiceSuccessState extends InvoiceState {}

class FetchInvoiceErrorState extends InvoiceState {
  final String error;

  FetchInvoiceErrorState(this.error);
}

class ClearReturnInvoiceDataState extends InvoiceState {}

class CreateReturnInvoiceLoadingState extends InvoiceState {}

class CreateReturnInvoiceSuccessState extends InvoiceState {}

class CreateReturnInvoiceErrorState extends InvoiceState {
  final String error;

  CreateReturnInvoiceErrorState(this.error);
}

class GetClientInitLoadingState extends InvoiceState {}

class GetClientInitSuccessState extends InvoiceState {}

class GetClientInitErrorState extends InvoiceState {
  final String error;

  GetClientInitErrorState(this.error);
}

class AddClientLoadingState extends InvoiceState {}

class AddClientSuccessState extends InvoiceState {}

class AddClientErrorState extends InvoiceState {
  final String error;

  AddClientErrorState(this.error);
}

class LocationLoading extends InvoiceState {}

class ClearClientDetailsState extends InvoiceState {}

class LocationLoaded extends InvoiceState {
  final double latitude;
  final double longitude;

  LocationLoaded({required this.latitude, required this.longitude});
}

class LocationError extends InvoiceState {
  final String message;

  LocationError(this.message);
}

class GetAllProductLoadingState extends InvoiceState {}

class GetAllProductSuccessState extends InvoiceState {}

class GetAllProductErrorState extends InvoiceState {
  final String message;

  GetAllProductErrorState(this.message);
}

class GetAllItemsByGroupLoadingState extends InvoiceState {}

class GetAllItemsByGroupSuccessState extends InvoiceState {}
class LoadItemsFromCacheSuccessState extends InvoiceState {}
class GetAllItemsByGroupErrorState extends InvoiceState {
  final String message;

  GetAllItemsByGroupErrorState(this.message);
}

class SelectItemByGroupState extends InvoiceState {}
class InvoiceItemsSelected extends InvoiceState {}
class InvoiceUpdatedState extends InvoiceState {}
class GetProductQuntityLoadingState extends InvoiceState {}
class GetProductQuntitySuccessState extends InvoiceState {}
class GetProductQuntityErrorState extends InvoiceState {
  final String message;

  GetProductQuntityErrorState(this.message);
}

class GetClientAndCompanyDataLoadingState extends InvoiceState {}
class GetClientAndCompanyDataSuccessState extends InvoiceState {}
class GetClientAndCompanyDataErrorState extends InvoiceState {
  final String message;

  GetClientAndCompanyDataErrorState(this.message);
}

