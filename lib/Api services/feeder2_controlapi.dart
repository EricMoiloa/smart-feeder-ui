import 'dart:convert';
import 'package:http/http.dart' as http;

class Feeder2Service {
  final String baseUrl;

  Feeder2Service({required this.baseUrl});

  Future<void> setFeeder2Status(String action) async {
    try {
      final url = Uri.parse('$baseUrl/control/feeder2');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'action': action}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to control feeder2: ${response.body}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
