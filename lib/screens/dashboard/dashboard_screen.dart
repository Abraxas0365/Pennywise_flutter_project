
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../providers/transactions_provider.dart';
import '../../widgets/transaction_tile.dart';
import '../transactions/transactions_screen.dart';
import '../budget/budget_screen.dart';
import '../marketplace/marketplace_screen.dart';
import '../../widgets/transaction_drawer.dart';
import '../../screens/account/account_modal.dart';

class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final txAsync = ref.watch(transactionsStreamProvider);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pennywise'),
        actions: [
          IconButton(icon: const Icon(Icons.account_circle), onPressed: () => showDialog(context: context, builder: (_) => const AccountModal())),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(child: Text('Pennywise', style: TextStyle(fontSize: 24))),
            ListTile(title: const Text('Dashboard')),
            ListTile(title: const Text('Transactions'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TransactionsScreen()))),
            ListTile(title: const Text('Budgets'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const BudgetScreen()))),
            ListTile(title: const Text('Marketplace'), onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const MarketplaceScreen()))),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(children: [
          Card(child: ListTile(title: const Text('Wallet'), subtitle: const Text('Overview of income and expenses'))),
          const SizedBox(height: 12),
          Expanded(child: txAsync.when(
            data: (txList) {
              if (txList.isEmpty) return const Center(child: Text('No transactions yet.'));
              return ListView.builder(itemCount: txList.length>8?8:txList.length, itemBuilder: (context, idx) => TransactionTile(tx: txList[idx]));
            },
            loading: () => const Center(child: CircularProgressIndicator()),
            error: (e, st) => Center(child: Text('Error: $e')),
          ))
        ]),
      ),
      floatingActionButton: FloatingActionButton(child: const Icon(Icons.add), onPressed: () => showModalBottomSheet(context: context, isScrollControlled: true, builder: (_) => const TransactionDrawer())),
    );
  }
}
