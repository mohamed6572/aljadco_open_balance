part of 'sale_order_cubit.dart';

@immutable
sealed class SaleOrderState {}

final class SaleOrderInitial extends SaleOrderState {}

final class ChangeView extends SaleOrderState {}

final class RemoveItemState extends SaleOrderState {}

final class AddItemState extends SaleOrderState {}

final class ClearSelectedItemsState extends SaleOrderState {}

final class GetSaleOrderLoadingState extends SaleOrderState {
  final bool isLoadingMore;

  GetSaleOrderLoadingState(this.isLoadingMore);
}

final class GetSaleOrderSuccsesState extends SaleOrderState {}

final class GetSaleOrderErrorState extends SaleOrderState {
  final String error;

  GetSaleOrderErrorState(this.error);
}

final class GetAllProductLoadingState extends SaleOrderState {}

final class GetAllProductSuccessState extends SaleOrderState {}

final class GetAllProductErrorState extends SaleOrderState {
  final String error;

  GetAllProductErrorState(this.error);
}

final class SearchProductLoadingState extends SaleOrderState {}

final class SearchProductSuccessState extends SaleOrderState {}

final class SearchProductErrorState extends SaleOrderState {
  final String error;

  SearchProductErrorState(this.error);
}

final class CreateSaleOrderLoadingState extends SaleOrderState {}

final class CreateSaleOrderSuccessState extends SaleOrderState {}

final class CreateSaleOrderErrorState extends SaleOrderState {
  final String error;

  CreateSaleOrderErrorState(this.error);
}
final class UpdateSaleOrderLoadingState extends SaleOrderState {}

final class UpdateSaleOrderSuccessState extends SaleOrderState {}

final class UpdateSaleOrderErrorState extends SaleOrderState {
  final String error;

  UpdateSaleOrderErrorState(this.error);
}

class SearchCustomersLoadingState extends SaleOrderState {}

class SearchCustomersSuccessState extends SaleOrderState {}

class SearchCustomersErrorState extends SaleOrderState {
  final String error;

  SearchCustomersErrorState(this.error);
}class GetSaleOrderInitLoadingState extends SaleOrderState {}

class GetSaleOrderInitSuccessState extends SaleOrderState {}

class GetSaleOrderInitErrorState extends SaleOrderState {
  final String error;

  GetSaleOrderInitErrorState(this.error);
}

class GetCustomersLoadingState extends SaleOrderState {}

class GetCustomersSuccessState extends SaleOrderState {}

class GetCustomersErrorState extends SaleOrderState {
  final String error;

  GetCustomersErrorState(this.error);
}
class DeleteSaleOrderLoadingState extends SaleOrderState {}

class DeleteSaleOrderSuccessState extends SaleOrderState {}

class DeleteSaleOrderErrorState extends SaleOrderState {
  final String error;

  DeleteSaleOrderErrorState(this.error);
}
class PrintSaleOrderLoadingState extends SaleOrderState {}

class PrintSaleOrderSuccessState extends SaleOrderState {}

class PrintSaleOrderErrorState extends SaleOrderState {
  final String error;

  PrintSaleOrderErrorState(this.error);
}