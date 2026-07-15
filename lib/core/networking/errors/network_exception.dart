// ignore_for_file: constant_identifier_names
import 'package:dio/dio.dart';

/// An enum that holds names for our custom exceptions.
enum ExceptionType {
  /// The exception for an expired bearer token.
  TokenExpiredException,

  /// The exception for a prematurely cancelled request.
  CancelException,

  /// The exception for a failed connection attempt.
  ConnectTimeoutException,

  /// The exception for failing to send a request.
  SendTimeoutException,

  /// The exception for failing to receive a response.
  ReceiveTimeoutException,

  /// The exception for no internet connectivity.
  SocketException,

  /// A better name for the socket exception.
  FetchDataException,

  /// The exception for an incorrect parameter in a request/response.
  FormatException,

  /// The exception for an unknown type of failure.
  UnrecognizedException,

  /// The exception for any parsing failure encountered during
  /// serialization/deserialization of a request.
  SerializationException,
}

class NetworkException implements Exception {
  final String? message; // Should display a user-friendly message
  final String? code;
  final int? statusCode;
  final ExceptionType exceptionType;

  NetworkException({this.code, int? statusCode, this.message, required this.exceptionType})
    : statusCode = statusCode ?? 500;

  factory NetworkException.handle(Exception error) {
    try {
      if (error is DioException) {
        switch (error.type) {
          case DioExceptionType.connectionError:
            return NetworkException(
              exceptionType: ExceptionType.FetchDataException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.cancel:
            return NetworkException(
              exceptionType: ExceptionType.CancelException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.connectionTimeout:
            return NetworkException(
              exceptionType: ExceptionType.ConnectTimeoutException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.sendTimeout:
            return NetworkException(
              exceptionType: ExceptionType.SendTimeoutException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.receiveTimeout:
            return NetworkException(
              exceptionType: ExceptionType.ReceiveTimeoutException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.badResponse:
          case DioExceptionType.unknown:
            return NetworkException(
              code: error.response?.statusMessage,
              statusCode: error.response?.statusCode,
              exceptionType: ExceptionType.UnrecognizedException,
            );
          case DioExceptionType.badCertificate:
            return NetworkException(
              exceptionType: ExceptionType.UnrecognizedException,
              statusCode: error.response?.statusCode,
            );
          case DioExceptionType.transformTimeout:
            return NetworkException(
              exceptionType: ExceptionType.ReceiveTimeoutException,
              statusCode: error.response?.statusCode,
            );
        }
      } else {
        return NetworkException(exceptionType: ExceptionType.UnrecognizedException, message: 'Error unrecognized');
      }
    } on FormatException catch (e) {
      return NetworkException(exceptionType: ExceptionType.FormatException, message: e.message);
    } on Exception catch (_) {
      return NetworkException(exceptionType: ExceptionType.UnrecognizedException, message: 'Error unrecognized');
    }
  }

  factory NetworkException.fromParsingException(Exception error) {
    return NetworkException(exceptionType: ExceptionType.SerializationException);
  }
}
