abstract final class MoneyFormatter {
  static const String groupSeparator = ' ';

  static String format(int amount) {
    final isNegative = amount < 0;
    final digits = amount.abs().toString();

    final buffer = StringBuffer();
    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(groupSeparator);
      }
      buffer.write(digits[i]);
    }

    return isNegative ? '-${buffer.toString()}' : buffer.toString();
  }

  static String formatSigned(int amount) {
    if (amount > 0) return '+${format(amount)}';
    return format(amount);
  }
}
