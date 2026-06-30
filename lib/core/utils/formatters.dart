import 'package:intl/intl.dart';

class Formatters {
  static final NumberFormat _currencyFormat = NumberFormat('###,###,###', 'fr_FR');

  static String formatCurrency(double amount) {
    return '${_currencyFormat.format(amount)} FCFA';
  }

  static String formatPhone(String phone) {
    if (phone.length != 9) return phone;
    return '+221 ${phone.substring(0, 2)} ${phone.substring(2, 5)} ${phone.substring(5, 7)} ${phone.substring(7, 9)}';
  }

  static String formatDate(DateTime date) {
    return DateFormat('dd/MM/yyyy HH:mm').format(date);
  }
}