
import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';
import '../models/transaction_model.dart';
import 'package:intl/intl.dart';
import '../services/firestore_service.dart';

class TransactionTile extends StatelessWidget {
  final TransactionModel tx;
  const TransactionTile({Key? key, required this.tx}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final amountText = '${tx.type == 'expense' ? '-' : '+'}₱${tx.amount.toStringAsFixed(2)}';
    return Slidable(
      endActionPane: ActionPane(motion: const ScrollMotion(), children: [
        SlidableAction(onPressed: (c) async { if (tx.id != null) await FirestoreService().deleteTransaction(tx.id!); }, backgroundColor: Colors.red, icon: Icons.delete, label: 'Delete'),
      ]),
      child: Card(
        child: ListTile(
          leading: CircleAvatar(child: Text(tx.category.isNotEmpty ? tx.category[0] : '?')),
          title: Text(tx.title),
          subtitle: Text('${tx.category} • ${DateFormat.yMd().format(tx.date)}'),
          trailing: Text(amountText, style: TextStyle(color: tx.type == 'expense' ? Colors.red : Colors.green)),
        ),
      ),
    );
  }
}
