class FAQ {
  final String? id;
  final String question;
  final String reponse;

  FAQ({
    this.id,
    required this.question,
    required this.reponse,
  });

  factory FAQ.fromJson(Map<String, dynamic> json) {
    return FAQ(
      id: json['_id'],
      question: json['question'],
      reponse: json['reponse'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) '_id': id,
      'question': question,
      'reponse': reponse,
    };
  }
}