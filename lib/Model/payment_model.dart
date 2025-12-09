// lib/Model/payment_model.dart
class PaymentModel {
  final String id;
  final String pacote;
  final bool status;
  final int valor;
  final String creditoCard;
  final String user;
  final String transactionReference;
  final DateTime inscricao;

  PaymentModel({
    required this.id,
    required this.pacote,
    required this.status,
    required this.valor,
    required this.creditoCard,
    required this.user,
    required this.transactionReference,
    required this.inscricao,
  });

  factory PaymentModel.fromJson(Map<String, dynamic> json) {
    return PaymentModel(
      id: json['_id'],
      pacote: json['pacote'],
      status: json['status'],
      valor: json['valor'],
      creditoCard: json['credito_card'],
      user: json['user'],
      transactionReference: json['transactionreference'],
      inscricao: DateTime.parse(json['inscricao']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'pacote': pacote,
      'status': status,
      'valor': valor,
      'credito_card': creditoCard,
      'user': user,
      'transactionreference': transactionReference,
      'inscricao': inscricao.toIso8601String(),
    };
  }
}