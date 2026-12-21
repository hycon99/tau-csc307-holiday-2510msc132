enum TransactionType { income, expense }

/// One income or expense entry.
class TransactionItem {
  const TransactionItem({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  final String id;
  final String title;
  final double amount; // always positive; `type` decides the sign
  final TransactionType type;
  final String category;
  final DateTime date;

  bool get isExpense => type == TransactionType.expense;
}
