import 'package:app3_expense_tracker/models/transaction_item.dart';
import 'package:app3_expense_tracker/state/transaction_store.dart';
import 'package:app3_expense_tracker/utils/formatters.dart';
import 'package:flutter_test/flutter_test.dart';

TransactionItem _item(String id, double amount, TransactionType type,
    {String category = 'Other'}) {
  return TransactionItem(
    id: id,
    title: 'Item $id',
    amount: amount,
    type: type,
    category: category,
    date: DateTime(2026, 12, 1),
  );
}

void main() {
  test('balance is income minus expense', () {
    final store = TransactionStore()
      ..add(_item('1', 1000, TransactionType.income))
      ..add(_item('2', 400, TransactionType.expense));

    expect(store.totalIncome, 1000);
    expect(store.totalExpense, 400);
    expect(store.balance, 600);
  });

  test('type filter only returns matching items', () {
    final store = TransactionStore()
      ..add(_item('1', 1000, TransactionType.income))
      ..add(_item('2', 400, TransactionType.expense));

    store.setTypeFilter(TypeFilter.expense);
    expect(store.filtered.length, 1);
    expect(store.filtered.first.id, '2');
  });

  test('remove then restore puts the item back', () {
    final store = TransactionStore();
    final a = _item('1', 100, TransactionType.expense);
    final b = _item('2', 200, TransactionType.expense);
    store
      ..add(a)
      ..add(b);

    final index = store.remove(a);
    expect(store.items.length, 1);

    store.restore(index, a);
    expect(store.items.length, 2);
    expect(store.items.map((t) => t.id), contains('1'));
  });

  test('formatMoney adds thousand separators', () {
    expect(formatMoney(1234567.5), '₦1,234,567.50');
    expect(formatMoney(0), '₦0.00');
  });
}
