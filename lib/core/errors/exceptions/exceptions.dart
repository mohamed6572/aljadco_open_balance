class Exceptions implements Exception {
  final String message;
  Exceptions({required this.message});

  @override
  String toString() => message;
}

class CacheException extends Exceptions {
  CacheException({required String message}) : super(message: message);
}

class ServerException extends Exceptions {
  ServerException({required String message}) : super(message: message);
}

class NetworkException extends Exceptions {
  NetworkException({required String message}) : super(message: message);
}

class UnknownException extends Exceptions {
  UnknownException({required String message}) : super(message: message);
}

class InvalidInputException extends Exceptions {
  InvalidInputException({required String message}) : super(message: message);
}

class NoUserFoundException extends Exceptions {
  NoUserFoundException({required String message}) : super(message: message);
}

class UserAlreadyExistsException extends Exceptions {
  UserAlreadyExistsException({required String message}) : super(message: message);
}

class UserNotFoundException extends Exceptions {
  UserNotFoundException({required String message}) : super(message: message);
}
