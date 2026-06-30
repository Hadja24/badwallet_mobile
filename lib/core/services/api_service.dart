import 'package:dio/dio.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8080/api';
  static const String baseUrlBills = 'http://localhost:8081/api';
  
  final Dio _dio = Dio(
    BaseOptions(
      baseUrl: baseUrl,
      connectTimeout: const Duration(seconds: 30),
      receiveTimeout: const Duration(seconds: 30),
      headers: {'Content-Type': 'application/json'},
    ),
  );

  // ============ WALLET API ============

  Future<Map<String, dynamic>> getWallets({int page = 0, int size = 10}) async {
    final response = await _dio.get('/wallets?page=$page&size=$size');
    return response.data;
  }

  Future<Map<String, dynamic>> getWalletByPhone(String phone) async {
    final response = await _dio.get('/wallets/$phone');
    return response.data;
  }

  Future<double> getBalance(String phone) async {
    final response = await _dio.get('/wallets/$phone/balance');
    return response.data;
  }

  Future<Map<String, dynamic>> deposit(String walletId, double amount, String source) async {
    final response = await _dio.post(
      '/wallets/$walletId/deposit',
      data: {'amount': amount, 'source': source},
    );
    return response.data;
  }

  Future<Map<String, dynamic>> withdraw(String walletId, double amount) async {
    final response = await _dio.post(
      '/wallets/withdraw',
      data: {'walletId': walletId, 'amount': amount},
    );
    return response.data;
  }

  Future<Map<String, dynamic>> transfer(String sourceWalletId, String targetPhone, double amount) async {
    final response = await _dio.post(
      '/wallets/transfer',
      data: {
        'sourceWalletId': sourceWalletId,
        'targetPhoneNumber': targetPhone,
        'amount': amount,
      },
    );
    return response.data;
  }

  Future<List<dynamic>> getTransactions(String phone) async {
    final response = await _dio.get('/wallets/$phone/transactions');
    return response.data;
  }

  Future<Map<String, dynamic>> payInvoice(String walletId, String phone, String provider) async {
    final response = await _dio.post(
      '/wallets/pay',
      data: {
        'walletId': walletId,
        'phoneNumber': phone,
        'provider': provider,
      },
    );
    return response.data;
  }

  Future<List<dynamic>> payMultipleInvoices(String walletId, List<String> references) async {
    final response = await _dio.post(
      '/wallets/pay-factures',
      data: {
        'walletId': walletId,
        'invoiceReferences': references,
      },
    );
    return response.data;
  }

  // ============ BILLING API ============

  Future<Map<String, dynamic>> getCurrentInvoice(String phone, String provider) async {
    final response = await _dio.get(
      '/external/factures/$phone/current?provider=$provider',
    );
    return response.data;
  }

  Future<List<dynamic>> getInvoicesByPeriod(String phone, String start, String end) async {
    final response = await _dio.get(
      '/external/factures/$phone/periode?debut=$start&fin=$end',
    );
    return response.data;
  }

  // ============ PAYMENT SERVICE ============

  Future<void> generateBills(String phone) async {
    await _dio.post('/bills/generate/$phone');
  }

  Future<List<dynamic>> getBillsByPhone(String phone) async {
    final response = await _dio.get('/bills/phone/$phone');
    return response.data;
  }

  Future<List<dynamic>> getUnpaidBills(String phone) async {
    final response = await _dio.get('/bills/unpaid/$phone');
    return response.data;
  }
}