import 'dart:io';

//  Base Exception Class
class AppException implements Exception {
  final String message;
  final String? prefix;

  AppException([this.message = 'Unknown error', this.prefix]);

  @override
  String toString() => '$prefix$message';
}

// Internet Connection Error
class NoInternetException extends AppException {
  NoInternetException([String message = 'No Internet Connection'])
      : super(message, '');
}

//  Server Communication Error
class FetchDataException extends AppException {
  FetchDataException([String message = 'Error During Communication'])
      : super(message, 'Fetch Data Error: ');
}

//  Bad Request (Invalid input or client error)
class BadRequestException extends AppException {
  BadRequestException([String message = 'Invalid Request'])
      : super(message, 'Bad Request: ');
}

//  Unauthorized Request (Token expired, invalid user)
class UnAuthorisedException extends AppException {
  UnAuthorisedException([String message = 'Unauthorized Request'])
      : super(message, 'Unauthorized: ');
}

//  Invalid Input (Validation error)
class InvalidInputException extends AppException {
  InvalidInputException([String message = 'Invalid Input'])
      : super(message, 'Invalid Input: ');
}
