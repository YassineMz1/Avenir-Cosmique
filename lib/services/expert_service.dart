import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:avenir_cosmique_front/models/expert_model/expert.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';

class ExpertService {

  static Future<List<Expert>> getExperts() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/expert/getall'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((e) => Expert.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load experts');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Expert> getExpertById(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/expert/getById/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return Expert.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to load expert');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Expert> createExpert(Expert expert) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/expert/add'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(expert.toJson()),
      );

      if (response.statusCode == 201) {
        return Expert.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create expert');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Expert> updateExpert(Expert expert) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.put(
        Uri.parse('${AuthService.getBaseUrl()}/expert/update/${expert.id}'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(expert.toJson()),
      );

      if (response.statusCode == 200) {
        return Expert.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update expert');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<void> deleteExpert(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.delete(
        Uri.parse('${AuthService.getBaseUrl()}/expert/delete/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete expert');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}