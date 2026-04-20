part of 'base_url_cubit.dart';

@immutable
sealed class BaseUrlState {}

final class BaseUrlInitial extends BaseUrlState {}
final class ChangeAllowToUpdateState extends BaseUrlState {}
final class BaseUrlLoading extends BaseUrlState {}
final class BaseUrlSuccses extends BaseUrlState {}
final class BaseUrlError extends BaseUrlState {
  final String message;
  BaseUrlError(this.message);
}
