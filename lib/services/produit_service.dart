import 'dart:convert';
import 'package:avenir_cosmique_front/models/produit_model/produit.dart';
import 'package:http/http.dart' as http;
import 'auth_service.dart';

class ProduitService {

  static Future<List<Produit>> getAllProduits() async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/produit/getall'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        final List<dynamic> data = json.decode(response.body);
        return data.map((e) => Produit.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load produits: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Produit?> getProduitById(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/produit/getById/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode == 200) {
        return Produit.fromJson(json.decode(response.body));
      } else if (response.statusCode == 404) {
        return null;
      } else {
        throw Exception('Failed to load produit: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Produit> createProduit(Produit produit) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/produit/add'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(produit.toJson()),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        return Produit.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to create produit: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<Produit> updateProduit(String id, Produit produit) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.put(
        Uri.parse('${AuthService.getBaseUrl()}/produit/update/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: json.encode(produit.toJson()),
      );

      if (response.statusCode == 200) {
        return Produit.fromJson(json.decode(response.body));
      } else {
        throw Exception('Failed to update produit: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  static Future<void> deleteProduit(String id) async {
    try {
      final token = await AuthService.getToken();
      final response = await http.delete(
        Uri.parse('${AuthService.getBaseUrl()}/produit/delete/$id'),
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.statusCode != 200) {
        throw Exception('Failed to delete produit: ${response.statusCode} - ${response.body}');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }
}