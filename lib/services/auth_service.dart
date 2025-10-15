import 'dart:convert';
import 'package:avenir_cosmique_front/models/user_model/auth_response.dart';
import 'package:avenir_cosmique_front/models/user_model/signup_response.dart';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';

class AuthService {
  
  static String getBaseUrl() {
    return 'http://192.168.1.27:3000';
  }

  static Future<AuthResponse> login({
    required String email,
    required String motDePasse,
  }) async {
    try {
      final response = await http.post(
        Uri.parse('${getBaseUrl()}/user/login'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'email': email,
          'motDePasse': motDePasse,
        }),
      );

      if (response.statusCode == 200 || response.statusCode == 201) {
        final data = jsonDecode(response.body);

        if (data['access_token'] != null && data['user'] != null) {
          final authResponse = AuthResponse.fromJson(data);

          await saveUserData(authResponse.user);
          await saveToken(authResponse.accessToken);
          
          // Add this line to set isLoggedIn flag
          final prefs = await SharedPreferences.getInstance();
          await prefs.setBool('isLoggedIn', true);

          return authResponse;
        } else {
          throw Exception('Format de réponse invalide du serveur');
        }
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Email ou mot de passe incorrect');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la connexion: $e');
    }
  }

  static Future<void> logout() async {
    final token = await getToken();
    if (token != null) {
      try {
        await http.post(
          Uri.parse('${getBaseUrl()}/user/logout'),
          headers: {
            'Authorization': 'Bearer $token',
            'Content-Type': 'application/json',
          },
        );
      } catch (e) {
        print('Erreur lors de la déconnexion: $e');
      }
    }

    await clearToken();
    await clearUserData();
    
    // Add this line to clear isLoggedIn flag
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool('isLoggedIn', false);
  }

  static Future<SignupResponse> signUp({
    required String prenom,
    required String genre,
    required DateTime dateNaissance,
    required String email,
    required String motDePasse,
    required String confirmMotDePasse,
    String? partenaire,
    String? source,
  }) async {
    if (motDePasse != confirmMotDePasse) {
      throw Exception('Les mots de passe ne correspondent pas');
    }

    try {
      final response = await http.post(
        Uri.parse('${getBaseUrl()}/user/add'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'prenom': prenom,
          'genre': genre,
          'dateNaissance': dateNaissance.toIso8601String(),
          'email': email,
          'motDePasse': motDePasse,
          'partenaire': partenaire,
          'source': source,
        }),
      );

      if (response.statusCode == 201 || response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return SignupResponse.fromJson(data);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Erreur lors de l\'inscription');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de l\'inscription: $e');
    }
  }

  static Future<Map<String, dynamic>> getProfilebyProfileId(String profileId) async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.get(
        Uri.parse('${getBaseUrl()}/user/getProfileById/$profileId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(
            error['message'] ?? 'Erreur lors de la récupération du profil');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la récupération du profil: $e');
    }
  }

  static Future<Map<String, dynamic>> updateProfile(
      String userId, Map<String, dynamic> updateData) async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.put(
        Uri.parse('${getBaseUrl()}/user/updateProfile/$userId'),
        headers: headers,
        body: jsonEncode(updateData),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(
            error['message'] ?? 'Erreur lors de la mise à jour du profil');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la mise à jour du profil: $e');
    }
  }

  static Future<Map<String, dynamic>> getProfileByUserId(String userId) async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.get(
        Uri.parse('${getBaseUrl()}/user/getProfileByUserId/$userId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return data;
      } else {
        final error = jsonDecode(response.body);
        throw Exception(
            error['message'] ?? 'Erreur lors de la récupération du profil');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la récupération du profil: $e');
    }
  }

  static Future<void> deleteProfile(String profileId) async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.delete(
        Uri.parse('${getBaseUrl()}/user/deleteProfile/$profileId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        // Clear local data after successful deletion
        await clearToken();
        await clearUserData();
      } else {
        final error = jsonDecode(response.body);
        throw Exception(
            error['message'] ?? 'Erreur lors de la suppression du profil');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la suppression du profil: $e');
    }
  }

  static Future<Map<String, dynamic>> forgotPassword(String email) async {
    try {
      final response = await http.post(
        Uri.parse('${getBaseUrl()}/user/forgot-password'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({'email': email}),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Erreur lors de la demande de réinitialisation');
      }
    } catch (e) {
      throw Exception('Erreur lors de la demande de réinitialisation: $e');
    }
  }

  static Future<Map<String, dynamic>> resetPassword(String token, String newPassword, String confirmPassword) async {
    try {
      final response = await http.post(
        Uri.parse('${getBaseUrl()}/user/reset-password/$token'),
        headers: {
          'Content-Type': 'application/json',
        },
        body: jsonEncode({
          'newPassword': newPassword,
          'confirmPassword': confirmPassword,
        }),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(error['message'] ?? 'Erreur lors de la réinitialisation du mot de passe');
      }
    } catch (e) {
      throw Exception('Erreur lors de la réinitialisation du mot de passe: $e');
    }
  }

  static Future<List<Map<String, dynamic>>> getAllProfiles() async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.get(
        Uri.parse('${getBaseUrl()}/user/getAllProfiles'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        return List<Map<String, dynamic>>.from(data);
      } else {
        final error = jsonDecode(response.body);
        throw Exception(
            error['message'] ?? 'Erreur lors de la récupération des profils');
      }
    } catch (e) {
      if (e.toString().contains('Failed to fetch') ||
          e.toString().contains('Connection refused')) {
        throw Exception(
            'Impossible de se connecter au serveur. Vérifiez que votre backend NestJS est démarré sur localhost:3000');
      }
      throw Exception('Erreur lors de la récupération des profils: $e');
    }
  }

  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null;
  }
 
  static Future<String?> getToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token');
  }

  static Future<void> saveToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('auth_token', token);
  }

  static Future<void> clearToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
  }
 
  static Future<void> saveUserData(Map<String, dynamic> userData) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString('user_data', jsonEncode(userData));
  }

  static Future<Map<String, dynamic>?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final userDataString = prefs.getString('user_data');
    if (userDataString != null) {
      return jsonDecode(userDataString);
    }
    return null;
  }

  static Future<void> clearUserData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('user_data');
  }

  static Future<Map<String, String>> getAuthHeaders() async {
    final token = await getToken();
    return {
      'Content-Type': 'application/json',
      if (token != null) 'Authorization': 'Bearer $token',
    };
  }

  static Future<Map<String, dynamic>> getTrackingByProfileId(String profileId) async {
    try {
      final headers = await getAuthHeaders();
      final response = await http.get(
        Uri.parse('${getBaseUrl()}/user/getTrackingByProfileId/$profileId'),
        headers: headers,
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception('Failed to fetch tracking data');
      }
    } catch (e) {
      throw Exception('Error fetching tracking data: $e');
    }
  }

  static Future<bool> checkAuthentication() async {
    try {
      final _prefs = await SharedPreferences.getInstance();
      final token = await getToken();
      final isLoggedIn = await _prefs.getBool('isLoggedIn') ?? false;
      
      if (token != null && token.isNotEmpty && isLoggedIn) {
        // Optional: Verify token is valid with your backend
        return true;
      }
      return false;
    } catch (e) {
      return false;
    }
  }

  // Add this method for quick UI checks
  static Future<bool> isUserLoggedIn() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getBool('isLoggedIn') ?? false;
    } catch (e) {
      return false;
    }
  }
}
