import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String url = 'https://jsonplaceholder.typicode.com/users';

  static Future<List<dynamic>> fetchUsers() async {
    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        return json.decode(response.body);
      } else {
        throw Exception('Failed to load users');
      }
    } catch (e) {
      throw Exception('Network error');
    }
  }
}