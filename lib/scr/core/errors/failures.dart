abstract class Failure {
  final String message;
  final String? code;

  Failure(this.message, {this.code});

  @override
  String toString() => 'Failure: $message${code != null ? ' ($code)' : ''}';
}

class ServerFailure extends Failure {
  final int statusCode;

  ServerFailure(String message, this.statusCode, {String? code})
      : super(message, code: code);
}

class NetworkFailure extends Failure {
  NetworkFailure(String message, {String? code}) : super(message, code: code);
}

class CacheFailure extends Failure {
  CacheFailure(String message, {String? code}) : super(message, code: code);
}

class ValidationFailure extends Failure {
  ValidationFailure(String message, {String? code}) : super(message, code: code);
}

class AuthenticationFailure extends Failure {
  AuthenticationFailure(String message, {String? code}) : super(message, code: code);
}

class AuthorizationFailure extends Failure {
  AuthorizationFailure(String message, {String? code}) : super(message, code: code);
}

class UnexpectedFailure extends Failure {
  UnexpectedFailure(String message, {String? code}) : super(message, code: code);
}

class FormatFailure extends Failure {
  FormatFailure(String message, {String? code}) : super(message, code: code);
}

class TimeoutFailure extends Failure {
  TimeoutFailure(String message, {String? code}) : super(message, code: code);
}