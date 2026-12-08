import 'dart:convert';
import 'package:flutter/foundation.dart' show debugPrint;
import 'package:http/http.dart' as http;
import '../errors/exceptions.dart';

class ApiClient {
  final http.Client client;

  ApiClient({http.Client? client}) : client = client ?? http.Client();

  /// Performs an HTTP GET request and returns decoded JSON.
  Future<dynamic> get(String url, {Map<String, String>? headers}) async {
    final stopwatch = Stopwatch()..start();
    debugPrint('[API] GET $url ...');
    try {
      final response = await client
          .get(Uri.parse(url), headers: headers ?? {'Content-Type': 'application/json'})
          .timeout(const Duration(seconds: 60));

      debugPrint('[API] ${response.statusCode} $url '
          '(${response.body.length} bytes, ${stopwatch.elapsedMilliseconds} ms)');
      return _handleResponse(response);
    } catch (e) {
      debugPrint('[API] EROARE $url -> $e');
      if (e is ServerException) rethrow;
      throw NetworkException('Eroare la comunicarea prin HTTP REST API: $e');
    }
  }

  /// Performs an HTTP POST request with JSON body.
  Future<dynamic> post(String url, {required Map<String, dynamic> body, Map<String, String>? headers}) async {
    try {
      final response = await client
          .post(
            Uri.parse(url),
            headers: headers ?? {'Content-Type': 'application/json'},
            body: json.encode(body),
          )
          .timeout(const Duration(seconds: 60));

      return _handleResponse(response);
    } catch (e) {
      if (e is ServerException) rethrow;
      throw NetworkException('Eroare la transmiterea datelor prin HTTP POST: $e');
    }
  }

  dynamic _handleResponse(http.Response response) {
    if (response.statusCode >= 200 && response.statusCode < 300) {
      try {
        return json.decode(response.body);
      } catch (e) {
        throw ParseException('Eroare de parsare a răspunsului JSON.');
      }
    } else if (response.statusCode == 404) {
      throw ServerException('Resursa nu a fost găsită (404)', statusCode: 404);
    } else if (response.statusCode >= 500) {
      throw ServerException('Eroare internă de server (${response.statusCode})', statusCode: response.statusCode);
    } else {
      throw ServerException('A apărut o eroare HTTP: ${response.statusCode}', statusCode: response.statusCode);
    }
  }
}
