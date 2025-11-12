
import 'package:flutter/material.dart';
import '../../widgets/budget_sheet.dart';
import '../../services/firestore_service.dart';

class BudgetScreen extends StatelessWidget {
  const BudgetScreen({Key? key}) : super(key: key);

  Future<List<Map<String,dynamic>>> _budgets() => FirestoreService().getBudgetsSnapshot();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Budgets')),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: FutureBuilder<List<Map<String,dynamic>>>(
          future: _budgets(),
          builder: (context, snap) {
            if (!snap.hasData) return const Center(child: CircularProgressIndicator());
            final rows = snap.data!;
            if (rows.isEmpty) return const Center(child: Text('No budgets set.'));
            return ListView.builder(itemCount: rows.length, itemBuilder: (context, idx) {
              final r = rows[idx];
              final cat = r['category'] ?? 'Other';
              final limit = (r['limitAmount'] as num?)?.toDouble() ?? 0.0;
              return Card(child: ListTile(title: Text(cat), subtitle: LinearProgressIndicator(value: 0.0), trailing: Text('₱${limit.toStringAsFixed(2)}')));
            });
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => const BudgetSheet()), child: const Icon(Icons.add)),
    );
  }
}
