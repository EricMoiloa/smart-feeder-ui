import 'dart:convert';
import 'package:http/http.dart' as http;

class TankService {
  final String baseUrl;

  TankService({required this.baseUrl});

  Future<void> setTankStatus(String action) async {
    try {
      final url = Uri.parse('$baseUrl/control/tank');
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'action': action}),
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to control tank: ${response.body}');
      }
    } catch (e) {
      print('Error: $e');
    }
  }
}
