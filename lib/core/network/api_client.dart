import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import 'package:chef_ai/core/network/api_constants.dart';
import 'package:chef_ai/core/network/api_exception.dart';

class ApiClient {
  final http.Client _client;

  ApiClient({http.Client? client}) : _client = client ?? http.Client();

  /// Sends a GET request and returns decoded JSON.
  Future<Map<String, dynamic>> get(String url) async {
    try {
      final uri = Uri.parse(url);

      final response =
          await _client.get(uri).timeout(ApiConstants.receiveTimeout);

      return _handleResponse(response);
    } on SocketException {
      throw NoInternetException();
    } on HttpException {
      throw ApiException(message: 'Could not reach the server.');
    } on FormatException {
      throw ApiException(message: 'Invalid response format.');
    } catch (e) {
      if (e is ApiException) rethrow;
      throw ApiException(message: 'Something went wrong: $e');
    }
  }

  /// Handles the HTTP response and checks the status code.
  Map<String, dynamic> _handleResponse(http.Response response) {
    final statusCode = response.statusCode;

    if (statusCode >= 200 && statusCode < 300) {
      // Success
      final decoded = jsonDecode(response.body) as Map<String, dynamic>;
      return decoded;
    } else if (statusCode == 404) {
      throw ApiException(
        message: 'Resource not found.',
        statusCode: statusCode,
      );
    } else if (statusCode >= 500) {
      throw ServerException();
    } else {
      throw ApiException(
        message: 'Unexpected error occurred.',
        statusCode: statusCode,
      );
    }
  }

  void dispose() {
    _client.close();
  }
}
