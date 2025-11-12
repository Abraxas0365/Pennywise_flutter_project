
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/transactions_provider.dart';
import '../../widgets/transaction_tile.dart';

class TransactionsScreen extends ConsumerStatefulWidget {
  const TransactionsScreen({Key? key}) : super(key: key);

  @override
  _TransactionsScreenState createState() => _TransactionsScreenState();
}

class _TransactionsScreenState extends ConsumerState<TransactionsScreen> {
  String query = '';
  String filterCategory = 'All';

  @override
  Widget build(BuildContext context) {
    final txAsync = ref.watch(transactionsStreamProvider);
    return Scaffold(
      appBar: AppBar(title: const Text('Transactions')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Row(children: [
            Expanded(child: TextField(decoration: const InputDecoration(hintText: 'Search / Filter'), onChanged: (v) => setState(()=> query = v))),
            const SizedBox(width: 8),
            DropdownButton<String>(value: filterCategory, items: const ['All','Food','Transport','Utilities','Entertainment','Education','Other'].map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v) => setState(()=> filterCategory = v!)),
          ]),
          const SizedBox(height: 12),
          Expanded(child: txAsync.when(
            data: (txList) {
              final filtered = txList.where((t) {
                final matchesQuery = query.isEmpty || t.title.toLowerCase().contains(query.toLowerCase()) || t.category.toLowerCase().contains(query.toLowerCase());
                final matchesCat = filterCategory == 'All' || t.category == filterCategory;
                return matchesQuery && matchesCat;
              }).toList();
              if (filtered.isEmpty) return const Center(child: Text('No transactions found.'));
              return ListView.builder(itemCount: filtered.length, itemBuilder: (context, idx) => TransactionTile(tx: filtered[idx]));
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Center(child: Text('Error: $e')),
          ))
        ]),
      ),
    );
  }
}
