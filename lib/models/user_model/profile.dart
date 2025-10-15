class Profile {
  final String id;
  final String userId;
  final int uId;
  final String prenom;
  final String? nom;
  final String? tel;
  final String email;
  final String genre;
  final DateTime? dateNaissance;
  final int chiffreAffaires;
  final int nombreAchats;
  final String role;
  final String? resetPasswordToken;
  final DateTime? resetPasswordExpires;
  final DateTime dateCreation;

  Profile({
    required this.id,
    required this.userId,
    required this.uId,
    required this.prenom,
    this.nom,
    this.tel,
    required this.email,
    required this.genre,
    this.dateNaissance,
    this.chiffreAffaires = 0,
    this.nombreAchats = 0,
    this.role = 'CLIENT',
    this.resetPasswordToken,
    this.resetPasswordExpires,
    required this.dateCreation,
  });

  factory Profile.fromJson(Map<String, dynamic> json) {
    return Profile(
      id: json['_id'] ?? json['id'],
      userId: json['userId'],
      uId: json['U_id'],
      prenom: json['prenom'],
      nom: json['nom'],
      tel: json['tel'],
      email: json['email'],
      genre: json['genre'],
      dateNaissance: json['dateNaissance'] != null 
          ? DateTime.parse(json['dateNaissance']) 
          : null,
      chiffreAffaires: json['chiffreAffaires'] ?? 0,
      nombreAchats: json['nombreAchats'] ?? 0,
      role: json['role'] ?? 'CLIENT',
      resetPasswordToken: json['resetPasswordToken'],
      resetPasswordExpires: json['resetPasswordExpires'] != null 
          ? DateTime.parse(json['resetPasswordExpires']) 
          : null,
      dateCreation: DateTime.parse(json['dateCreation']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'U_id': uId,
      'prenom': prenom,
      'nom': nom,
      'tel': tel,
      'email': email,
      'genre': genre,
      'dateNaissance': dateNaissance?.toIso8601String(),
      'chiffreAffaires': chiffreAffaires,
      'nombreAchats': nombreAchats,
      'role': role,
      'resetPasswordToken': resetPasswordToken,
      'resetPasswordExpires': resetPasswordExpires?.toIso8601String(),
      'dateCreation': dateCreation.toIso8601String(),
    };
  }
} 