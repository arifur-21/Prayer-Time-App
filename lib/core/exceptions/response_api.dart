import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:dio/dio.dart';
import 'app_exceptions.dart';

class ResponseApiCheck {
  // Handle different types of Dio or network exceptions
  static dynamic handleException(dynamic exception) {
    if (exception is DioException) {
      //  Internet connection problem
      if (exception.type == DioExceptionType.connectionError ||
          exception.error is SocketException) {
        throw NoInternetException('No Internet Connection');
      }
      //  Timeout error
      else if (exception.type == DioExceptionType.connectionTimeout ||
          exception.type == DioExceptionType.receiveTimeout) {
        throw FetchDataException('Connection timeout, please try again');
      }
      //  Response error (status code error)
      else {
        throw ResponseApiCheck.dioException(exception);
      }
    } else if (exception is TimeoutException) {
      throw FetchDataException('Time out, please try again');
    } else if (exception is SocketException) {
      throw NoInternetException('No Internet Connection');
    } else {
      throw FetchDataException('Unexpected error: $exception');
    }
  }

  // Handle Dio Response Status Codes
  static dynamic dioException(DioException e) {
    if (e.response != null) {
      switch (e.response!.statusCode) {
        case 400:
          throw BadRequestException(
              e.response!.data['error'] ?? 'Bad request from client');
        case 401:
          throw UnAuthorisedException('Unauthorized access');
        case 403:
          throw UnAuthorisedException('Forbidden access');
        case 404:
          throw FetchDataException('Requested resource not found');
        case 500:
          throw FetchDataException('Internal server error');
        default:
          throw FetchDataException(
              "Unexpected server error: ${e.response!.statusCode}");
      }
    } else {
      throw NoInternetException('No Internet or server unreachable');
    }
  }

  // Check HTTP success response
  static dynamic returnResponse(Response response) {
    final statusCode = response.statusCode ?? 0;
    switch (statusCode) {
      case 200:
        return response.data is String
            ? jsonDecode(response.data)
            : response.data;
      default:
        throw FetchDataException("Unexpected server response: $statusCode");
    }
  }
}
