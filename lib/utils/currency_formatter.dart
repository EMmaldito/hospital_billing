extension CurrencyFormatter on double {
  String toFormattedCurrency() {
    return '₱${toStringAsFixed(2)}';
  }
}

String formatCurrency(double amount) {
  return '₱${amount.toStringAsFixed(2)}';
}
