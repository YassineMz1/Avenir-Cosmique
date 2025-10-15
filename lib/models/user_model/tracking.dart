class Tracking {
  final String id;
  final String userId;
  final String? partenaire;
  final String? source;
  final DateTime dateCreation;

  Tracking({
    required this.id,
    required this.userId,
    this.partenaire,
    this.source,
    required this.dateCreation,
  });

  factory Tracking.fromJson(Map<String, dynamic> json) {
    return Tracking(
      id: json['_id'] ?? json['id'],
      userId: json['userId'],
      partenaire: json['partenaire'],
      source: json['source'],
      dateCreation: DateTime.parse(json['dateCreation']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'partenaire': partenaire,
      'source': source,
      'dateCreation': dateCreation.toIso8601String(),
    };
  }
} 