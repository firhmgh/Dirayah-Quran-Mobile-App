class DonationModel {
  final int id;
  final int amount;
  final DateTime date;
  final String method;
  final String status; // 'success' | 'pending' | 'failed'

  DonationModel({
    required this.id,
    required this.amount,
    required this.date,
    required this.method,
    required this.status,
  });

  factory DonationModel.fromJson(Map<String, dynamic> json) {
    return DonationModel(
      id: json['id'],
      amount: json['amount'],
      date: DateTime.parse(json['date']),
      method: json['method'],
      status: json['status'],
    );
  }

  Map<String, dynamic> toJson() => {
        'id': id,
        'amount': amount,
        'date': date.toIso8601String(),
        'method': method,
        'status': status,
      };
}
