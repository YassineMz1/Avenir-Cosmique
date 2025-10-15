class Expert {
  final String? id;
  final int eId;
  final String nom;
  final String? photo;
  final String? description;
  final String? bio;
  final String? mastery;
  final String? backgroundColor;
  final String? rtc;

  Expert({
    this.id,
    required this.eId,
    required this.nom,
    this.photo,
    this.description,
    this.bio,
    this.mastery,
    this.backgroundColor,
    this.rtc,
  });

  factory Expert.fromJson(Map<String, dynamic> json) {
    return Expert(
      id: json['_id'] ?? json['id'],
      eId: json['E_id'] ?? 0,
      nom: json['nom'] ?? '',
      photo: json['photo'],
      description: json['description'],
      bio: json['bio'],
      mastery: json['mastery'],
      backgroundColor: json['backgroundColor'],
      rtc: json['rtc'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'E_id': eId,
      'nom': nom,
      if (photo != null) 'photo': photo,
      if (description != null) 'description': description,
      if (bio != null) 'bio': bio,
      if (mastery != null) 'mastery': mastery,
      if (backgroundColor != null) 'backgroundColor': backgroundColor,
      if (rtc != null) 'rtc': rtc,
    };
  }
}

class ExpertSpecialty {
  final String name;
  final int mastery;

  ExpertSpecialty({
    required this.name,
    required this.mastery,
  });

  factory ExpertSpecialty.fromJson(Map<String, dynamic> json) {
    return ExpertSpecialty(
      name: json['name'] as String,
      mastery: json['mastery'] as int,
    );
  }
}