/// Formats a value as money with thousands separators, e.g. "GH₵ 1,250.00".
String money(double v) {
  final neg = v < 0;
  final parts = v.abs().toStringAsFixed(2).split('.');
  final digits = parts[0];
  final buf = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    if (i > 0 && (digits.length - i) % 3 == 0) buf.write(',');
    buf.write(digits[i]);
  }
  return "${neg ? '-' : ''}GH₵ $buf.${parts[1]}";
}
