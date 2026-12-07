class ServerException implements Exception {
  final String message;
  final int? statusCode;

  ServerException(this.message, {this.statusCode});

  @override
  String toString() => 'ServerException: $message (code: $statusCode)';
}

class NetworkException implements Exception {
  final String message;

  NetworkException([this.message = 'Eroare de conexiune la rețea']);

  @override
  String toString() => 'NetworkException: $message';
}

class ParseException implements Exception {
  final String message;

  ParseException([this.message = 'Eroare la deserializarea JSON']);

  @override
  String toString() => 'ParseException: $message';
}
