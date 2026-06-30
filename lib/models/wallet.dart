class Wallet {
  final String id;
  final String phoneNumber;
  final String email;
  final double balance;
  final String currency;
  final List<Transaction>? transactions;

  Wallet({
    required this.id,
    required this.phoneNumber,
    required this.email,
    required this.balance,
    required this.currency,
    this.transactions,
  });

  factory Wallet.fromJson(Map<String, dynamic> json) {
    return Wallet(
      id: json['id'] ?? '',
      phoneNumber: json['phoneNumber'] ?? '',
      email: json['email'] ?? '',
      balance: (json['balance'] ?? 0).toDouble(),
      currency: json['currency'] ?? 'XOF',
      transactions: json['transactions'] != null
          ? (json['transactions'] as List)
              .map((t) => Transaction.fromJson(t))
              .toList()
          : null,
    );
  }
}

class Transaction {
  final String id;
  final String type;
  final double amount;
  final double fees;
  final double netAmount;
  final String description;
  final String reference;
  final DateTime timestamp;
  final String status;
  final String? sourceWallet;
  final String? targetWallet;

  Transaction({
    required this.id,
    required this.type,
    required this.amount,
    required this.fees,
    required this.netAmount,
    required this.description,
    required this.reference,
    required this.timestamp,
    required this.status,
    this.sourceWallet,
    this.targetWallet,
  });

  factory Transaction.fromJson(Map<String, dynamic> json) {
    return Transaction(
      id: json['id'] ?? '',
      type: json['type'] ?? '',
      amount: (json['amount'] ?? 0).toDouble(),
      fees: (json['fees'] ?? 0).toDouble(),
      netAmount: (json['netAmount'] ?? 0).toDouble(),
      description: json['description'] ?? '',
      reference: json['reference'] ?? '',
      timestamp: DateTime.parse(json['timestamp'] ?? DateTime.now().toIso8601String()),
      status: json['status'] ?? 'PENDING',
      sourceWallet: json['sourceWallet'],
      targetWallet: json['targetWallet'],
    );
  }
}