class Transaction {
  final String id;
  final int T_id;
  final int userId;
  final int productId;
  final String? idPlatform;
  final double amount;
  final String? platform;
  final String? name;
  final String? gender;
  final DateTime? dob;
  final int delivered;
  final String? critiria;
  final int email;
  final DateTime? sentAt;
  final String status;
  final String? tob;
  final String? cob;
  final String? lovername;
  final DateTime? loverdob;
  final String? lovergender;

  Transaction({
    required this.id,
    required this.T_id,
    required this.userId,
    required this.productId,
    this.idPlatform,
    required this.amount,
    this.platform,
    this.name,
    this.gender,
    this.dob,
    this.delivered = 0,
    this.critiria,
    this.email = 0,
    this.sentAt,
    this.status = 'PENDING',
    this.tob,
    this.cob,
    this.lovername,
    this.loverdob,
    this.lovergender,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) => Transaction(
        id: json['_id'],
        T_id: json['T_id'],
        userId: json['user_id'],
        productId: json['product_id'],
        idPlatform: json['id_platform'],
        amount: (json['amount'] as num).toDouble(),
        platform: json['platform'],
        name: json['name'],
        gender: json['gender'],
        dob: json['dob'] != null ? DateTime.parse(json['dob']) : null,
        delivered: json['delivered'] ?? false,
        critiria: json['critiria'],
        email: json['email'] ?? false,
        sentAt: json['sent_at'] != null ? DateTime.parse(json['sent_at']) : null,
        status: json['status'] ?? 'PENDING',
        tob: json['tob'],
        cob: json['cob'],
        lovername: json['lovername'],
        loverdob: json['loverdob'] != null ? DateTime.parse(json['loverdob']) : null,
        lovergender: json['lovergeder'],
      );
}