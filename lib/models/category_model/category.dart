class Category {
  final int? cId;
  final String nom;
  final String? photo;
  final String titreArticle;
  final String texteArticle;
  final String? commentCaMarche;
  final String? id; 

  Category({
    this.cId,
    required this.nom,
    this.photo,
    required this.titreArticle,
    required this.texteArticle,
    this.commentCaMarche,
    this.id,
  });

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      cId: json['C_id'] ?? json['cId'],
      nom: json['nom'],
      photo: json['photo'],
      titreArticle: json['titreArticle'],
      texteArticle: json['texteArticle'],
      commentCaMarche: json['commentCaMarche'],
      id: json['_id'] ?? json['id'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'C_id': cId,
      'nom': nom,
      'photo': photo,
      'titreArticle': titreArticle,
      'texteArticle': texteArticle,
      'commentCaMarche': commentCaMarche,
      '_id': id,
    };
  }
}
