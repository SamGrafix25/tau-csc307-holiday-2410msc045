enum TxType { income, expense }

const categories = {
  TxType.income: ['Allowance', 'Salary', 'Gift', 'Other income'],
  TxType.expense: ['Food', 'Transport', 'Data', 'School', 'Rent', 'Other'],
};

class Transaction {
  Transaction({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  factory Transaction.fromMap(Map<String, dynamic> map) => Transaction(
        id: map['id'],
        title: map['title'],
        amount: (map['amount'] as num).toDouble(),
        type: TxType.values.byName(map['type']),
        category: map['category'],
        date: DateTime.parse(map['date']),
      );

  final String id;
  final String title;
  final double amount;
  final TxType type;
  final String category;
  final DateTime date;

  Map<String, dynamic> toMap() => {
        'id': id,
        'title': title,
        'amount': amount,
        'type': type.name,
        'category': category,
        'date': date.toIso8601String(),
      };
}