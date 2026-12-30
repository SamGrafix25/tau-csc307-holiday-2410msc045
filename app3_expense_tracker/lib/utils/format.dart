String money(double value) {
  final parts = value.abs().toStringAsFixed(2).split('.');
  final whole = parts[0].replaceAllMapped(
    RegExp(r'\B(?=(\d{3})+(?!\d))'),
    (_) => ',',
  );
  return '${value < 0 ? '-' : ''}₦$whole.${parts[1]}';
}

String shortDate(DateTime d) => '${d.day}/${d.month}/${d.year}';
