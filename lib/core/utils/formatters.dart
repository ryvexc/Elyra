String formatRp(int amount) {
  final negative = amount < 0;
  final digits = amount.abs().toString();
  final buffer = StringBuffer();
  for (var i = 0; i < digits.length; i++) {
    final pos = digits.length - i;
    buffer.write(digits[i]);
    if (pos > 1 && pos % 3 == 1) buffer.write('.');
  }
  return '${negative ? '-' : ''}Rp $buffer';
}

String formatRpCompact(int amount) {
  if (amount >= 1000000) {
    final m = amount / 1000000;
    return 'Rp ${m.toStringAsFixed(m >= 10 ? 1 : 2)}M';
  }
  if (amount >= 1000) {
    return 'Rp ${(amount / 1000).round()}K';
  }
  return formatRp(amount);
}

String initialsOf(String fullName) {
  final parts = fullName.trim().split(RegExp(r'\s+'));
  if (parts.isEmpty || parts.first.isEmpty) return 'E';
  if (parts.length == 1) return parts.first.substring(0, 1).toUpperCase();
  return (parts.first[0] + parts.last[0]).toUpperCase();
}
