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

  final String id;
  final String title;
  final double amount;
  final TxType type;
  final String category;
  final DateTime date;
}