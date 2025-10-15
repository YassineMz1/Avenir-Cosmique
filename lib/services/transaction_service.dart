import 'dart:convert';
import 'package:avenir_cosmique_front/models/PayPal_model/transaction.dart';
import 'package:avenir_cosmique_front/services/auth_service.dart';
import 'package:http/http.dart' as http;

class TransactionService {
  static Future<Transaction> createPendingTransaction(
      Map<String, dynamic> data, String token) async {
    final response = await http.post(
      Uri.parse('${AuthService.getBaseUrl()}/transactions/trigger'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode(data),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return Transaction.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to create transaction: ${response.body}');
    }
  }

  static Future<Transaction> confirmTransaction(
      String id, String paypalOrderId, String token) async {
    final response = await http.post(
      Uri.parse('${AuthService.getBaseUrl()}/transactions/confirm/$id'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $token',
      },
      body: jsonEncode({'paypalOrderId': paypalOrderId}),
    );
    if (response.statusCode == 200) {
      return Transaction.fromJson(jsonDecode(response.body));
    } else {
      throw Exception('Failed to confirm transaction: ${response.body}');
    }
  }

  static Future<Map<String, dynamic>> prepareCheckout(
      String value, String description) async {
    final response = await http.post(
      Uri.parse("${AuthService.getBaseUrl()}/transactions/prepare-checkout"),
      headers: {
        "Content-Type": "application/json",
      },
      body: jsonEncode({
        "value": value,
        "description": description,
      }),
    );
    if (response.statusCode == 200 || response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception("Failed to create PayPal order: ${response.body}");
    }
  }

  Future<Map<String, dynamic>> sendCardPayment({
    required String amount,
    required String number,
    required String expiry,
    required String securityCode,
    required String name,
    required String addressLine1,
    required String adminArea2,
    required String adminArea1,
    required String postalCode,
    required String countryCode,
    required String phoneNumber,
  }) async {
    final body = {
      "amount": amount,
      "card": {
        "number": number,
        "expiry": expiry,
        "securityCode": securityCode,
        "name": name,
        "billingAddress": {
          "addressLine1": addressLine1,
          "adminArea2": adminArea2,
          "adminArea1": adminArea1,
          "postalCode": postalCode,
          "countryCode": countryCode,
          "phoneNumber": phoneNumber,
        }
      }
    };

    final response = await http.post(
      Uri.parse('${AuthService.getBaseUrl()}/transactions/card-payment'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(body),
    );

    if (response.statusCode == 201) {
      return jsonDecode(response.body);
    } else {
      throw Exception('Failed to process payment: ${response.body}');
    }
  }
}
