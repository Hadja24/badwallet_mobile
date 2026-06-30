import 'package:flutter/material.dart';
import '../core/services/api_service.dart';
import '../models/wallet.dart';
import '../models/bill.dart';

class WalletProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  // State
  String? _phone;
  String? _walletId;
  double _balance = 0.0;
  List<Transaction> _transactions = [];
  List<Bill> _bills = [];
  bool _isLoading = false;
  String? _error;

  // Getters
  String? get phone => _phone;
  String? get walletId => _walletId;
  double get balance => _balance;
  List<Transaction> get transactions => _transactions;
  List<Bill> get bills => _bills;
  bool get isLoading => _isLoading;
  String? get error => _error;
  bool get isLoggedIn => _phone != null;

  // Login
  Future<bool> login(String phone) async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final wallet = await _api.getWalletByPhone(phone);
      _phone = phone;
      _walletId = wallet['id'];
      _balance = (wallet['balance'] ?? 0).toDouble();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _error = 'Numéro de téléphone invalide';
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  // Refresh balance
  Future<void> refreshBalance() async {
    if (_phone == null) return;
    try {
      _balance = await _api.getBalance(_phone!);
      notifyListeners();
    } catch (e) {
      _error = 'Impossible de récupérer le solde';
      notifyListeners();
    }
  }

  // Get transactions
  Future<void> loadTransactions() async {
    if (_phone == null) return;
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _api.getTransactions(_phone!);
      _transactions = data.map((t) => Transaction.fromJson(t)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _error = 'Impossible de charger les transactions';
      notifyListeners();
    }
  }

  // Get bills
  Future<void> loadBills() async {
    if (_phone == null) return;
    _isLoading = true;
    notifyListeners();

    try {
      final data = await _api.getUnpaidBills(_phone!);
      _bills = data.map((b) => Bill.fromJson(b)).toList();
      _isLoading = false;
      notifyListeners();
    } catch (e) {
      _isLoading = false;
      _error = 'Impossible de charger les factures';
      notifyListeners();
    }
  }

  // Transfer
  Future<bool> transfer(String targetPhone, double amount) async {
    if (_walletId == null) return false;
    _isLoading = true;
    notifyListeners();

    try {
      await _api.transfer(_walletId!, targetPhone, amount);
      await refreshBalance();
      await loadTransactions();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Erreur lors du transfert';
      notifyListeners();
      return false;
    }
  }

  // Pay bill
  Future<bool> payBill(String provider) async {
    if (_walletId == null || _phone == null) return false;
    _isLoading = true;
    notifyListeners();

    try {
      await _api.payInvoice(_walletId!, _phone!, provider);
      await refreshBalance();
      await loadBills();
      await loadTransactions();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Erreur lors du paiement';
      notifyListeners();
      return false;
    }
  }

  // Pay multiple bills
  Future<bool> payMultipleBills(List<String> references) async {
    if (_walletId == null) return false;
    _isLoading = true;
    notifyListeners();

    try {
      await _api.payMultipleInvoices(_walletId!, references);
      await refreshBalance();
      await loadBills();
      await loadTransactions();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Erreur lors du paiement multiple';
      notifyListeners();
      return false;
    }
  }

  // Deposit (for agent - simplified)
  Future<bool> deposit(double amount) async {
    if (_walletId == null) return false;
    _isLoading = true;
    notifyListeners();

    try {
      await _api.deposit(_walletId!, amount, 'CREDIT_CARD');
      await refreshBalance();
      await loadTransactions();
      _isLoading = false;
      notifyListeners();
      return true;
    } catch (e) {
      _isLoading = false;
      _error = 'Erreur lors du dépôt';
      notifyListeners();
      return false;
    }
  }

  // Logout
  void logout() {
    _phone = null;
    _walletId = null;
    _balance = 0;
    _transactions = [];
    _bills = [];
    _error = null;
    notifyListeners();
  }
}