import 'dart:convert';
import 'package:http/http.dart' as http;

class Feeder1Service {
  final String baseUrl;

  Feeder1Service({required this.baseUrl});

  Future<void> setFeederStatus(String action) async {
    try {
      final url = Uri.parse('$baseUrl/control/feeder1');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'action': action}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to control feeder1: ${response.body}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
