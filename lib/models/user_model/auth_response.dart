class AuthResponse {
  final String message;
  final String accessToken;
  final Map<String, dynamic> user;

  AuthResponse({
    required this.message,
    required this.accessToken,
    required this.user,
  });

  factory AuthResponse.fromJson(Map<String, dynamic> json) {
    return AuthResponse(
      message: json['message'],
      accessToken: json['access_token'],
      user: json['user'],
    );
  }
} 