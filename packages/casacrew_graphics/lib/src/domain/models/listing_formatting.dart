/// Formats a positive price amount with thousands dots and optional decimals,
/// or returns `''` if [price] is missing or `<= 0`.
String formatPriceNumber(double? price) {
  if (price == null || price <= 0) return '';
  final whole = price.truncate();
  final cents = ((price - whole) * 100).round();
  final digits = whole.toString();
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write('.');
    buf.write(digits[i]);
  }
  if (cents > 0) buf.write(',${cents.toString().padLeft(2, '0')}');
  return buf.toString();
}

/// Formats a decimal number using a comma separator, dropping `.0`.
String formatDecimalNumber(double value) => value == value.truncateToDouble()
    ? value.toInt().toString()
    : value.toString().replaceAll('.', ',');
