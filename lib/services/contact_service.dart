import 'dart:convert';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:http/http.dart' as http;
import '../models/contact_model/contact_model.dart';

class ContactService {
  
  static Map<String, String> _getHeaders({String? token}) {
    final headers = {
      'Content-Type': 'application/json',
    };
    
    if (token != null) {
      headers['Authorization'] = 'Bearer $token';
    }
    
    return headers;
  }

  static Future<Contact?> createContact({
    required String nom,
    required String email,
    required String message,
    String? telephone,
    required String token,
  }) async {
    try {
      final contactData = {
        'nom': nom,
        'email': email,
        'message': message,
        if (telephone != null && telephone.isNotEmpty) 'telephone': telephone,
      };

      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/contact/add'),
        headers: _getHeaders(token: token),
        body: json.encode(contactData),
      );

      print('Create Contact Response: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body);
        return Contact.fromJson(responseData);
      } else {
        print('Failed to create contact: ${response.statusCode}');
        print('Error: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error creating contact: $e');
      return null;
    }
  }

  // Create a new contact message without authentication (public endpoint)
  static Future<Contact?> createContactPublic({
    required String nom,
    required String email,
    required String message,
    String? telephone,
  }) async {
    try {
      final contactData = {
        'nom': nom,
        'email': email,
        'message': message,
        if (telephone != null && telephone.isNotEmpty) 'telephone': telephone,
      };

      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/contact/add'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: json.encode(contactData),
      );

      print('Create Contact Public Response: ${response.statusCode}');
      print('Response body: ${response.body}');

      if (response.statusCode == 201) {
        final responseData = json.decode(response.body);
        return Contact.fromJson(responseData);
      } else {
        print('Failed to create contact: ${response.statusCode}');
        print('Error: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error creating contact: $e');
      return null;
    }
  }

  // Get all contacts (ADMIN role required)
  static Future<List<Contact>> getAllContacts({required String token}) async {
    try {
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/contact/getall'),
        headers: _getHeaders(token: token),
      );


      if (response.statusCode == 200) {
        final List<dynamic> responseData = json.decode(response.body);
        return responseData.map((contact) => Contact.fromJson(contact)).toList();
      } else {
        return [];
      }
    } catch (e) {
      return [];
    }
  }

  // Get contact by ID (ADMIN role required)
  static Future<Contact?> getContactById({
    required String contactId,
    required String token,
  }) async {
    try {
      final response = await http.get(
        Uri.parse('${AuthService.getBaseUrl()}/contact/getById/$contactId'),
        headers: _getHeaders(token: token),
      );


      if (response.statusCode == 200) {
        final responseData = json.decode(response.body);
        return Contact.fromJson(responseData);
      } else {
        return null;
      }
    } catch (e) {
      return null;
    }
  }

  // Delete contact (ADMIN role required)
  static Future<bool> deleteContact({
    required String contactId,
    required String token,
  }) async {
    try {
      final response = await http.delete(
        Uri.parse('${AuthService.getBaseUrl()}/contact/delete/$contactId'),
        headers: _getHeaders(token: token),
      );


      if (response.statusCode == 200) {
        return true;
      } else {

        return false;
      }
    } catch (e) {
      return false;
    }
  }

  // Send response to contact (ADMIN role required)
  static Future<Contact?> sendResponse({
    required String contactId,
    required String reponse,
    required String token,
  }) async {
    try {
      final responseData = {
        'reponse': reponse,
      };

      final response = await http.post(
        Uri.parse('${AuthService.getBaseUrl()}/contact/response/$contactId'),
        headers: _getHeaders(token: token),
        body: json.encode(responseData),
      );

      print('Send Response: ${response.statusCode}');

      if (response.statusCode == 201) {
        final responseDataJson = json.decode(response.body);
        return Contact.fromJson(responseDataJson);
      } else {
        print('Failed to send response: ${response.statusCode}');
        print('Error: ${response.body}');
        return null;
      }
    } catch (e) {
      print('Error sending response: $e');
      return null;
    }
  }

  // Helper method to validate email format
  static bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }

  // Helper method to validate phone number format (basic validation)
  static bool isValidPhone(String? phone) {
    if (phone == null || phone.isEmpty) return true; // Phone is optional
    final phoneRegex = RegExp(r'^\+?[\d\s\-\(\)]+$');
    return phoneRegex.hasMatch(phone) && phone.length >= 8;
  }

  // Validate contact data before sending
  static Map<String, String> validateContactData({
    required String nom,
    required String email,
    required String message,
    String? telephone,
  }) {
    Map<String, String> errors = {};

    if (nom.isEmpty) {
      errors['nom'] = 'Le nom est requis';
    }

    if (email.isEmpty) {
      errors['email'] = 'L\'email est requis';
    } else if (!isValidEmail(email)) {
      errors['email'] = 'Format d\'email invalide';
    }

    if (message.isEmpty) {
      errors['message'] = 'Le message est requis';
    } else if (message.length < 10) {
      errors['message'] = 'Le message doit contenir au moins 10 caractères';
    }

    if (telephone != null && telephone.isNotEmpty && !isValidPhone(telephone)) {
      errors['telephone'] = 'Format de téléphone invalide';
    }

    return errors;
  }
}
