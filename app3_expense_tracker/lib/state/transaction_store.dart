import 'package:flutter/foundation.dart';

import '../models/transaction_item.dart';

enum TypeFilter { all, income, expense }

/// Holds all transactions and the active filters. Widgets listen to it and
/// rebuild whenever something changes.
class TransactionStore extends ChangeNotifier {
  TransactionStore();

  /// A store pre-filled with a few entries so the app does not start empty.
  factory TransactionStore.withSampleData() {
    final now = DateTime.now();
    final store = TransactionStore();
    store.add(TransactionItem(
      id: 's1',
      title: 'Monthly allowance',
      amount: 50000,
      type: TransactionType.income,
      category: 'Allowance',
      date: now.subtract(const Duration(days: 5)),
    ));
    store.add(TransactionItem(
      id: 's2',
      title: 'Lunch at the cafeteria',
      amount: 2500,
      type: TransactionType.expense,
      category: 'Food',
      date: now.subtract(const Duration(days: 2)),
    ));
    store.add(TransactionItem(
      id: 's3',
      title: 'Data bundle',
      amount: 3000,
      type: TransactionType.expense,
      category: 'Data & Airtime',
      date: now.subtract(const Duration(days: 1)),
    ));
    return store;
  }

  final List<TransactionItem> _items = [];
  TypeFilter _typeFilter = TypeFilter.all;
  String _categoryFilter = categoryAll;

  static const String categoryAll = 'All categories';

  TypeFilter get typeFilter => _typeFilter;
  String get categoryFilter => _categoryFilter;

  List<TransactionItem> get items => List.unmodifiable(_items);

  /// Items that match the current filters.
  List<TransactionItem> get filtered {
    return _items.where((t) {
      final typeOk = switch (_typeFilter) {
        TypeFilter.all => true,
        TypeFilter.income => !t.isExpense,
        TypeFilter.expense => t.isExpense,
      };
      final categoryOk =
          _categoryFilter == categoryAll || t.category == _categoryFilter;
      return typeOk && categoryOk;
    }).toList();
  }

  double get totalIncome => _items
      .where((t) => !t.isExpense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get totalExpense => _items
      .where((t) => t.isExpense)
      .fold(0.0, (sum, t) => sum + t.amount);

  double get balance => totalIncome - totalExpense;

  void add(TransactionItem item) {
    _items.add(item);
    _items.sort((a, b) => b.date.compareTo(a.date)); // newest first
    notifyListeners();
  }

  /// Removes [item] and returns the position it had, so it can be restored.
  int remove(TransactionItem item) {
    final index = _items.indexWhere((t) => t.id == item.id);
    if (index == -1) return -1;
    _items.removeAt(index);
    notifyListeners();
    return index;
  }

  /// Puts a removed item back where it was (used by the Undo action).
  void restore(int index, TransactionItem item) {
    final safeIndex = index.clamp(0, _items.length);
    _items.insert(safeIndex, item);
    notifyListeners();
  }

  void setTypeFilter(TypeFilter filter) {
    _typeFilter = filter;
    notifyListeners();
  }

  void setCategoryFilter(String category) {
    _categoryFilter = category;
    notifyListeners();
  }
}
