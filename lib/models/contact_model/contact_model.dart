class Contact {
  final String? id;
  final int cId;
  final String nom;
  final String email;
  final String message;
  final String? telephone;
  final String? reponse;
  final DateTime? createdAt;

  Contact({
    this.id,
    required this.cId,
    required this.nom,
    required this.email,
    required this.message,
    this.telephone,
    this.reponse,
    this.createdAt,
  });

  // Factory constructor to create Contact from JSON
  factory Contact.fromJson(Map<String, dynamic> json) {
    return Contact(
      id: json['_id'] as String?,
      cId: json['C_id'] as int? ?? 0,
      nom: json['nom'] as String? ?? '',
      email: json['email'] as String? ?? '',
      message: json['message'] as String? ?? '',
      telephone: json['telephone'] as String?,
      reponse: json['reponse'] as String?,
      createdAt: json['createdAt'] != null 
          ? DateTime.parse(json['createdAt'] as String) 
          : null,
     
    );
  }

  // Method to convert Contact to JSON
  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = {
      'nom': nom,
      'email': email,
      'message': message,
    };

    if (id != null) data['_id'] = id;
    if (telephone != null && telephone!.isNotEmpty) data['telephone'] = telephone;
    if (reponse != null && reponse!.isNotEmpty) data['reponse'] = reponse;
    
    return data;
  }

  // Method to create a copy of Contact with updated fields
  Contact copyWith({
    String? id,
    int? cId,
    String? nom,
    String? email,
    String? message,
    String? telephone,
    String? reponse,
    DateTime? createdAt,
  }) {
    return Contact(
      id: id ?? this.id,
      cId: cId ?? this.cId,
      nom: nom ?? this.nom,
      email: email ?? this.email,
      message: message ?? this.message,
      telephone: telephone ?? this.telephone,
      reponse: reponse ?? this.reponse,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  String toString() {
    return 'Contact{id: $id, cId: $cId, nom: $nom, email: $email, message: $message, telephone: $telephone, reponse: $reponse}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Contact &&
        other.id == id &&
        other.cId == cId &&
        other.nom == nom &&
        other.email == email &&
        other.message == message &&
        other.telephone == telephone &&
        other.reponse == reponse;
  }

  @override
  int get hashCode {
    return Object.hash(id, cId, nom, email, message, telephone, reponse);
  }
}
