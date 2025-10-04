import 'dart:convert';
import 'package:http/http.dart' as http;

class Customerservice {
  final String apiUrl = 'https://localhost:7151/api/AppLogin/get-all-users';

  Future<List<dynamic>> fetchCustomers() async {
    final response = await http.get(Uri.parse(apiUrl));

    if (response.statusCode == 200) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to load customers');
    }
  } 
}