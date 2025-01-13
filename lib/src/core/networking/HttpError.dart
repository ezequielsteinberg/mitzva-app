import 'package:dio/dio.dart';

class HttpError {
  static const Map<int, String> httpErrors = {
    401: 'Unauthorized',
    403: 'Forbidden',
    404: 'Not Found',
    408: 'Request Timeout',
    500: 'Internal Server Error',
    502: 'Bad Gateway',
    503: 'Service Unavailable',
    504: 'Gateway Timeout',
  };

  static const String UNKNOWN = 'Unknown Error';
  static const String PARSE_ERROR = 'Parse Error';
  static const String NETWORK_ERROR = 'Network Error';
  static const String SSL_ERROR = 'SSL Error';
  static const String CONNECT_TIMEOUT = 'Connection Timeout';
  static const String RECEIVE_TIMEOUT = 'Receive Timeout';
  static const String SEND_TIMEOUT = 'Send Timeout';
  static const String CANCEL = 'Cancelled';
  static const String HTTP_ERROR = 'HTTP_ERROR';

  late String code;
  String? message;

  HttpError({required this.code, this.message});

  HttpError.dioError(DioException error) {
    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        code = CONNECT_TIMEOUT;
        message = 'Network connection timed out, please check network settings!';
        break;
      case DioExceptionType.receiveTimeout:
        code = RECEIVE_TIMEOUT;
        message = 'The server did not respond in time, please try again later!';
        break;
      case DioExceptionType.sendTimeout:
        code = SEND_TIMEOUT;
        message = 'Request was not sent in time, please try again later!';
        break;
      case DioExceptionType.cancel:
        code = CANCEL;
        message = 'Request has been cancelled.';
        break;
      case DioExceptionType.badResponse:
        code = httpErrors[error.response?.statusCode] ?? UNKNOWN;
        message = 'Received an invalid response from the server.';
        break;
      case DioExceptionType.badCertificate:
        code = UNKNOWN;
        message = 'The network or server is abnormal, please try again later! badCertificate';
        break;
      case DioExceptionType.connectionError:
        code = UNKNOWN;
        message = 'The network or server is abnormal, please try again later! connectionError';
        break;
      case DioExceptionType.unknown:
        code = UNKNOWN;
        message = 'The network or server is abnormal, please try again later!';
        break;
    }
  }

  @override
  String toString() {
    return 'HttpError{code: $code, message: $message}';
  }
}
