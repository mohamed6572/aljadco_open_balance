class Failure implements Exception {
  final String? message;
  Failure({this.message});
}

class CacheFailure extends Failure {
  CacheFailure({required String message}) : super(message: message);
}

class ServerFailure extends Failure {
  ServerFailure({required String message}) : super(message: message);
}

class NetworkFailure extends Failure {
  NetworkFailure({required String message}) : super(message: message);
}

class UnknownFailure extends Failure {
  UnknownFailure({required String message}) : super(message: message);
}

class InvalidInputFailure extends Failure {
  InvalidInputFailure({required String message}) : super(message: message);
}

class NoUserFoundFailure extends Failure {
  NoUserFoundFailure({required String message}) : super(message: message);
}

class UserAlreadyExistsFailure extends Failure {
  UserAlreadyExistsFailure({required String message}) : super(message: message);
}

class UserNotFoundFailure extends Failure {
  UserNotFoundFailure({required String message}) : super(message: message);
}

class NoInternetFailure extends Failure {
  NoInternetFailure({required String message}) : super(message: message);
}

class EmailAlreadyInUseFailure extends Failure {
  EmailAlreadyInUseFailure({required String message}) : super(message: message);
}

class WeakPasswordFailure extends Failure {
  WeakPasswordFailure({required String message}) : super(message: message);
}

class WrongPasswordFailure extends Failure {
  WrongPasswordFailure({required String message}) : super(message: message);
}

class EmailNotVerifiedFailure extends Failure {
  EmailNotVerifiedFailure({required String message}) : super(message: message);
}
