class Produit {
  final String? id;
  final int pId;
  final int prix;
  final int? token;
  final String modaliteAchat;
  final List<String> category;
  final String? type;
  final List<String> voyant;
  final String promo;
  final int? prixPromo;
  final String? photo;

  Produit({
    this.id,
    required this.pId,
    required this.prix,
    this.token,
    required this.modaliteAchat,
    required this.category,
    this.type,
    required this.voyant,
    this.promo = 'NON',
    this.prixPromo,
    this.photo,
  });

  factory Produit.fromJson(Map<String, dynamic> json) {
    return Produit(
      id: json['_id'] ?? json['id'] ?? '',
      pId: json['P_id'] ?? 0,
      prix: json['prix'] ?? 0,
      token: json['token'] != null ? json['token'] as int : null,
      modaliteAchat: json['modaliteAchat'] ?? 'Solde',
      category: List<String>.from(json['category'] ?? []),
      type: json['type'],
      voyant: List<String>.from(json['voyant'] ?? []),
      promo: json['promo'] ?? 'NON',
      prixPromo: json['prixPromo'] != null ? json['prixPromo'] as int : null,
      photo: json['photo'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'P_id': pId,
      'prix': prix,
      if (token != null) 'token': token,
      'modaliteAchat': modaliteAchat,
      'category': category,
      if (type != null) 'type': type,
      'voyant': voyant,
      'promo': promo,
      if (prixPromo != null) 'prixPromo': prixPromo,
      if (photo != null) 'photo': photo,
    };
  }
}