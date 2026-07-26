import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';
import '../error/exceptions.dart';

class ApiClient {
  const ApiClient(this._client);

  final http.Client _client;

  Future<String> get(String path) async {
    final uri = Uri.parse('${ApiConstants.baseUrl}$path');
    final response = await _client
        .get(uri)
        .timeout(const Duration(seconds: 15));

    if (response.statusCode != 200) {
      throw const ServerException();
    }

    return response.body;
  }
}
