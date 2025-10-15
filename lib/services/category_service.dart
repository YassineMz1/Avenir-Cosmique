import 'dart:convert';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:http/http.dart' as http;
import '../models/category_model/category.dart';

class CategoryService {
  static Future<List<Category>> getAllCategories() async {
    final response = await http
        .get(Uri.parse('${AuthService.getBaseUrl()}/category/getall'));
    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => Category.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load categories');
    }
  }

  static Future<Category> getCategoryById(String id) async {
    final response = await http
        .get(Uri.parse('${AuthService.getBaseUrl()}/category/getById/$id'));
    if (response.statusCode == 200) {
      return Category.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load category');
    }
  }

  static Future<Category> addCategory(Category category, String token) async {
    final response = await http.post(
      Uri.parse('${AuthService.getBaseUrl()}/category/add'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode(category.toJson()),
    );
    if (response.statusCode == 201 || response.statusCode == 200) {
      return Category.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to add category');
    }
  }

  static Future<Category> updateCategory(
      String id, Category category, String token) async {
    final response = await http.put(
      Uri.parse('${AuthService.getBaseUrl()}/category/update/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: json.encode(category.toJson()),
    );
    if (response.statusCode == 200) {
      return Category.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to update category');
    }
  }

  static Future<void> deleteCategory(String id, String token) async {
    final response = await http.delete(
      Uri.parse('${AuthService.getBaseUrl()}/category/delete/$id'),
      headers: {
        'Authorization': 'Bearer $token',
      },
    );
    if (response.statusCode != 200) {
      throw Exception('Failed to delete category');
    }
  }
}
