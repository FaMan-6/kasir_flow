import 'package:flow_kasir/app/data/models/transaction_detail_model.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';

class CustomFormatter {
  String formatRupiah(num number) {
    if (number >= 1000000) {
      return '${(number / 1000000).toStringAsFixed(1)}JT';
    } else if (number >= 1000) {
      return '${(number / 1000).toStringAsFixed(0)}K';
    } else {
      return '$number';
    }
  }

  String formatRupiahCurrency(num number) => NumberFormat.currency(
    locale: 'id',
    symbol: '',
    decimalDigits: 0,
  ).format(number);

  int rawPrice(String price) => int.parse(price.replaceAll('.', ''));

  int calculateSubtotalProducts(List<TransactionDetailModel> items) {
    return items.fold(0, (total, item) => total + item.subtotal);
  }
}

class CurrencyInputFormatter extends TextInputFormatter {
  final NumberFormat formatter = NumberFormat('#,###', 'id_ID');

  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    // ambil angka saja
    String digits = newValue.text.replaceAll(RegExp(r'[^0-9]'), '');

    if (digits.isEmpty) {
      return newValue.copyWith(text: '');
    }

    // format ke rupiah
    String formatted = formatter.format(int.parse(digits));

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: formatted.length),
    );
  }
}
