import '../models/transaction_item.dart';

const List<String> expenseCategories = [
  'Food',
  'Transport',
  'Data & Airtime',
  'Education',
  'Shopping',
  'Bills',
  'Other',
];

const List<String> incomeCategories = [
  'Allowance',
  'Salary',
  'Gift',
  'Other',
];

List<String> categoriesFor(TransactionType type) =>
    type == TransactionType.expense ? expenseCategories : incomeCategories;

/// Every distinct category, used by the filter drop-down.
List<String> get allCategories =>
    {...expenseCategories, ...incomeCategories}.toList();
