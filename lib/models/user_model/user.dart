class User {
  final String id;
  final String email;
  final String motDePasse;

  User({
    required this.id,
    required this.email,
    required this.motDePasse,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['_id'] ?? json['id'],
      email: json['email'],
      motDePasse: json['motDePasse'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'email': email,
      'motDePasse': motDePasse,
    };
  }
} 