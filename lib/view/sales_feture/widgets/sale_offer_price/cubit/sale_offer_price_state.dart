part of 'sale_offer_price_cubit.dart';

@immutable
sealed class SaleOfferPriceState {}

final class SaleOfferPriceInitial extends SaleOfferPriceState {}

final class ChangeView extends SaleOfferPriceState {}

final class RemoveItemState extends SaleOfferPriceState {}

final class AddItemState extends SaleOfferPriceState {}

final class ClearSelectedItemsState extends SaleOfferPriceState {}

final class GetSaleOfferPriceLoadingState extends SaleOfferPriceState {
  final bool isLoadingMore;

  GetSaleOfferPriceLoadingState(this.isLoadingMore);
}

final class GetSaleOfferPriceSuccsesState extends SaleOfferPriceState {}

final class GetSaleOfferPriceErrorState extends SaleOfferPriceState {
  final String error;

  GetSaleOfferPriceErrorState(this.error);
}

final class GetAllProductLoadingState extends SaleOfferPriceState {}

final class GetAllProductSuccessState extends SaleOfferPriceState {}

final class GetAllProductErrorState extends SaleOfferPriceState {
  final String error;

  GetAllProductErrorState(this.error);
}

final class SearchProductLoadingState extends SaleOfferPriceState {}

final class SearchProductSuccessState extends SaleOfferPriceState {}

final class SearchProductErrorState extends SaleOfferPriceState {
  final String error;

  SearchProductErrorState(this.error);
}

final class CreateSaleOfferPriceLoadingState extends SaleOfferPriceState {}

final class CreateSaleOfferPriceSuccessState extends SaleOfferPriceState {}

final class CreateSaleOfferPriceErrorState extends SaleOfferPriceState {
  final String error;

  CreateSaleOfferPriceErrorState(this.error);
}
final class UpdateSaleOfferPriceLoadingState extends SaleOfferPriceState {}

final class UpdateSaleOfferPriceSuccessState extends SaleOfferPriceState {}

final class UpdateSaleOfferPriceErrorState extends SaleOfferPriceState {
  final String error;

  UpdateSaleOfferPriceErrorState(this.error);
}

class SearchCustomersLoadingState extends SaleOfferPriceState {}

class SearchCustomersSuccessState extends SaleOfferPriceState {}

class SearchCustomersErrorState extends SaleOfferPriceState {
  final String error;

  SearchCustomersErrorState(this.error);
}class GetSaleOfferPriceInitLoadingState extends SaleOfferPriceState {}

class GetSaleOfferPriceInitSuccessState extends SaleOfferPriceState {}

class GetSaleOfferPriceInitErrorState extends SaleOfferPriceState {
  final String error;

  GetSaleOfferPriceInitErrorState(this.error);
}

class GetCustomersLoadingState extends SaleOfferPriceState {}

class GetCustomersSuccessState extends SaleOfferPriceState {}

class GetCustomersErrorState extends SaleOfferPriceState {
  final String error;

  GetCustomersErrorState(this.error);
}
class DeleteSaleOfferPriceLoadingState extends SaleOfferPriceState {}

class DeleteSaleOfferPriceSuccessState extends SaleOfferPriceState {}

class DeleteSaleOfferPriceErrorState extends SaleOfferPriceState {
  final String error;

  DeleteSaleOfferPriceErrorState(this.error);
}
class PrintSaleOfferLoadingState extends SaleOfferPriceState {}

class PrintSaleOfferSuccessState extends SaleOfferPriceState {}

class PrintSaleOfferErrorState extends SaleOfferPriceState {
  final String error;

  PrintSaleOfferErrorState(this.error);
}