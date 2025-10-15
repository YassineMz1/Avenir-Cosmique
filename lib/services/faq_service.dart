import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:avenir_cosmique_front/models/faq_model/faq.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';

class FAQService {

  static Future<List<FAQ>> getAllFAQs() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/faq/getall'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> jsonData = json.decode(response.body);
        return jsonData.map((json) => FAQ.fromJson(json)).toList();
      } else {
        throw Exception('Failed to load FAQs: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load FAQs: $e');
    }
  }

  static Future<FAQ> createFAQ(FAQ faq) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/faq/add'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(faq.toJson()),
      );

      if (response.statusCode == 201) {
        return FAQ.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create FAQ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to create FAQ: $e');
    }
  }

  static Future<FAQ> updateFAQ(String id, FAQ faq) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.put(
        Uri.parse('${AuthService.getBaseUrl()}/faq/update/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(faq.toJson()),
      );

      if (response.statusCode == 200) {
        return FAQ.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update FAQ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to update FAQ: $e');
    }
  }

  static Future<void> deleteFAQ(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.delete(
        Uri.parse('${AuthService.getBaseUrl()}/faq/delete/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete FAQ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to delete FAQ: $e');
    }
  }

  static Future<FAQ> getFAQById(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/faq/getById/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return FAQ.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to get FAQ: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to get FAQ: $e');
    }
  }
}