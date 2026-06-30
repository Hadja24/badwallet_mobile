class Bill {
  final String reference;
  final String phoneNumber;
  final String provider;
  final double amount;
  final String month;
  final String year;
  final String status;
  final String description;

  Bill({
    required this.reference,
    required this.phoneNumber,
    required this.provider,
    required this.amount,
    required this.month,
    required this.year,
    required this.status,
    required this.description,
  });

  factory Bill.fromJson(Map<String, dynamic> json) {
    return Bill(
      reference: json['reference'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      provider: json['provider'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      month: json['month'] ?? '',
      year: json['year'] ?? '',
      status: json['status'] ?? 'UNPAID',
      description: json['description'] ?? '',
    );
  }
}