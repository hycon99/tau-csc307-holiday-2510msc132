import 'package:flutter/material.dart';

import '../constants/categories.dart';
import '../models/transaction_item.dart';
import '../state/transaction_store.dart';
import '../widgets/summary_card.dart';
import '../widgets/transaction_tile.dart';
import 'add_transaction_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key, required this.store});

  final TransactionStore store;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  TransactionStore get store => widget.store;

  Future<void> _openAddScreen() async {
    final item = await Navigator.of(context).push<TransactionItem>(
      MaterialPageRoute(builder: (_) => const AddTransactionScreen()),
    );
    if (item == null || !mounted) return;
    store.add(item);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(const SnackBar(content: Text('Transaction added')));
  }

  void _deleteWithUndo(TransactionItem item) {
    final index = store.remove(item);
    ScaffoldMessenger.of(context)
      ..clearSnackBars()
      ..showSnackBar(
        SnackBar(
          content: Text('"${item.title}" deleted'),
          action: SnackBarAction(
            label: 'UNDO',
            onPressed: () => store.restore(index, item),
          ),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Expense Tracker')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _openAddScreen,
        icon: const Icon(Icons.add),
        label: const Text('Add'),
      ),
      body: ListenableBuilder(
        listenable: store,
        builder: (context, _) {
          final visible = store.filtered;

          return CustomScrollView(
            slivers: [
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                sliver: SliverToBoxAdapter(
                  child: SummaryCard(
                    income: store.totalIncome,
                    expense: store.totalExpense,
                    balance: store.balance,
                  ),
                ),
              ),
              SliverToBoxAdapter(child: _buildFilters()),
              if (visible.isEmpty)
                const SliverFillRemaining(
                  hasScrollBody: false,
                  child: Center(child: Text('No transactions to show')),
                )
              else
                SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 88),
                  sliver: SliverList(
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final item = visible[index];
                        return Dismissible(
                          key: ValueKey(item.id),
                          direction: DismissDirection.endToStart,
                          background: Container(
                            margin: const EdgeInsets.symmetric(vertical: 4),
                            padding: const EdgeInsets.only(right: 20),
                            alignment: Alignment.centerRight,
                            decoration: BoxDecoration(
                              color: Colors.red,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(Icons.delete, color: Colors.white),
                          ),
                          onDismissed: (_) => _deleteWithUndo(item),
                          child: TransactionTile(item: item),
                        );
                      },
                      childCount: visible.length,
                    ),
                  ),
                ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildFilters() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: Row(
          children: [
            for (final f in TypeFilter.values) ...[
              ChoiceChip(
                label: Text(switch (f) {
                  TypeFilter.all => 'All',
                  TypeFilter.income => 'Income',
                  TypeFilter.expense => 'Expense',
                }),
                selected: store.typeFilter == f,
                onSelected: (_) => store.setTypeFilter(f),
              ),
              const SizedBox(width: 8),
            ],
            const SizedBox(width: 8),
            DropdownButton<String>(
              value: store.categoryFilter,
              underline: const SizedBox.shrink(),
              items: [
                for (final c in [TransactionStore.categoryAll, ...allCategories])
                  DropdownMenuItem(value: c, child: Text(c)),
              ],
              onChanged: (v) {
                if (v != null) store.setCategoryFilter(v);
              },
            ),
          ],
        ),
      ),
    );
  }
}
