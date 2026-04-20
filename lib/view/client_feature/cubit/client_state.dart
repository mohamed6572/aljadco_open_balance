part of 'client_cubit.dart';

@immutable
sealed class ClientState {}

final class ClientInitial extends ClientState {}
final class ChangeView extends ClientState {}
final class GetClientsLoading extends ClientState {
 bool isLoadingMore=false;
  GetClientsLoading({this.isLoadingMore=false});
}
final class GetClientsSuccess extends ClientState {}
final class GetClientsError extends ClientState {
  final String error;
  GetClientsError(this.error);
}

final class GetClientByIdLoading extends ClientState {

}
final class GetClientByIdSuccess extends ClientState {}
final class GetClientByIdError extends ClientState {
  final String error;
  GetClientByIdError(this.error);
}



final class UpdateClientsLoading extends ClientState {}



final class UpdateClientsSuccess extends ClientState {
  final String message;
  UpdateClientsSuccess(this.message);
}
final class UpdateClientsError extends ClientState {
  final String error;
  UpdateClientsError(this.error);
}

final class GetClientInitLoading extends ClientState {}



final class GetClientInitSuccess extends ClientState {

}
final class GetClientInitError extends ClientState {
  final String error;
  GetClientInitError(this.error);
}
final class GetLocationNameLoading extends ClientState {}
final class GetLocationNameSuccess extends ClientState {
  final String name;
  GetLocationNameSuccess(this.name);
}
final class GetLocationNameError extends ClientState {
  final String error;
  GetLocationNameError(this.error);
}
final class LunchMapLoading extends ClientState {}
final class LunchMapSuccess extends ClientState {

}
final class LunchMapError extends ClientState {
  final String error;
  LunchMapError(this.error);
}

final class ClearSelectedItemsState extends ClientState {}


class LocationLoading extends ClientState {}


class LocationLoaded extends ClientState {
  final double latitude;
  final double longitude;

  LocationLoaded({required this.latitude, required this.longitude});
}

class LocationError extends ClientState {
  final String message;

  LocationError(this.message);
}