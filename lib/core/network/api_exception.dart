class ApiException implements Exception {
  final String message;
  final int? statusCode;

  ApiException({
    required this.message,
    this.statusCode,
  });

  @override
  String toString() => 'ApiException: $message (Status: $statusCode)';
}

class NoInternetException extends ApiException {
  NoInternetException()
      : super(message: 'No internet connection. Please check your network.');
}

class TimeoutException extends ApiException {
  TimeoutException() : super(message: 'Request timed out. Please try again.');
}

class ServerException extends ApiException {
  ServerException() : super(message: 'Server error. Please try again later.');
}
