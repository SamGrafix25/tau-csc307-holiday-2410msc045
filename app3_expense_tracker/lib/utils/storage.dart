import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/transaction.dart';

const _key = 'transactions';

Future<List<Transaction>> loadTransactions() async {
  final prefs = await SharedPreferences.getInstance();
  final List data = jsonDecode(prefs.getString(_key) ?? '[]');
  return data.map((m) => Transaction.fromMap(m)).toList();
}

Future<void> saveTransactions(List<Transaction> items) async {
  final prefs = await SharedPreferences.getInstance();
  await prefs.setString(
    _key,
    jsonEncode([for (final t in items) t.toMap()]),
  );
}