import 'dart:convert';

import 'package:http/http.dart' as http;

class HttpService {
  final String baseurl = 'http://10.0.2.2:8000/api/';
  Future<http.Response> getRequest(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse('$baseurl$endpoint');
    final response = await http.get(
      url,
      headers: {'Accept': 'application/json'},
    );
    return response;
  }

  Future<http.Response> postRequest(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse('$baseurl$endpoint');
    final response = await http.post(
      url,
      headers: {
        'Accept': 'application/json',
        'Content-Type': 'application/json',
      },
      body: jsonEncode(body),
    );
    return response;
  }
}
