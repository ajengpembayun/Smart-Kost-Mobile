
import 'dart:convert';
import 'package:http/http.dart' as http;

class ComplaintApi {
  static const String baseUrl =
      'https://qahsbqahkvvcvbjypgsq.supabase.co/rest/v1';

  static const String apiKey = String.fromEnvironment(
    'SUPABASE_PUBLISHABLE_KEY',
  );

  static Map<String, String> get headers => {
        'apikey': apiKey,
        'Authorization': 'Bearer $apiKey',
        'Content-Type': 'application/json',
      };

  static Future<List<dynamic>> getComplaints() async {
    final response = await http.get(
      Uri.parse('$baseUrl/complaints?select=*'),
      headers: headers,
    );

    if (response.statusCode != 200) {
      throw Exception('GET complaints gagal: ${response.body}');
    }

    return jsonDecode(response.body) as List<dynamic>;
  }

  static Future<void> createComplaint({
    required String title,
    required String category,
    required String description,
  }) async {
    final response = await http.post(
      Uri.parse('$baseUrl/complaints'),
      headers: {
        ...headers,
        'Prefer': 'return=representation',
      },
      body: jsonEncode({
        'title': title,
        'category': category,
        'description': description,
        'status': 'Menunggu',
      }),
    );

    if (response.statusCode != 201) {
      throw Exception('POST complaint gagal: ${response.body}');
    }
  }

  static Future<void> updateComplaintStatus({
    required String id,
    required String status,
  }) async {
    final response = await http.patch(
      Uri.parse('$baseUrl/complaints?id=eq.$id'),
      headers: {
        ...headers,
        'Prefer': 'return=representation',
      },
      body: jsonEncode({'status': status}),
    );

    if (response.statusCode != 200) {
      throw Exception('PATCH complaint gagal: ${response.body}');
    }
  }

  static Future<void> deleteComplaint({
    required String id,
  }) async {
    final response = await http.delete(
      Uri.parse('$baseUrl/complaints?id=eq.$id'),
      headers: headers,
    );

    if (response.statusCode != 204) {
      throw Exception('DELETE complaint gagal: ${response.body}');
    }
  }
}
