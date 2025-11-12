
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';
import 'package:intl/intl.dart';
import '../providers/transactions_provider.dart';

class TransactionDrawer extends ConsumerStatefulWidget {
  const TransactionDrawer({Key? key}) : super(key: key);

  @override
  _TransactionDrawerState createState() => _TransactionDrawerState();
}

class _TransactionDrawerState extends ConsumerState<TransactionDrawer> {
  final _formKey = GlobalKey<FormState>();
  String title = '';
  String category = 'Food';
  String type = 'expense';
  double amount = 0.0;
  DateTime date = DateTime.now();
  final categories = ['Food','Transport','Utilities','Entertainment','Education','Other'];

  @override
  Widget build(BuildContext context) {
    final firestore = ref.read(firestoreServiceProvider);
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Wrap(children: [
            const Text('Add Transaction', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            TextFormField(decoration: const InputDecoration(labelText: 'Title'), onSaved: (v) => title = v ?? '', validator: (v) => v==null||v.isEmpty?'Enter title':null),
            TextFormField(decoration: const InputDecoration(labelText: 'Amount'), keyboardType: TextInputType.numberWithOptions(decimal: true), onSaved: (v) => amount = double.tryParse(v ?? '0') ?? 0.0, validator: (v) => v==null||v.isEmpty?'Enter amount':null),
            DropdownButtonFormField<String>(initialValue: category, items: categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v)=> setState(()=> category = v!)),
            ListTile(title: const Text('Type'), trailing: DropdownButton<String>(value: type, items: const [DropdownMenuItem(value: 'expense', child: Text('Expense')), DropdownMenuItem(value: 'income', child: Text('Income'))], onChanged: (v)=> setState(()=> type = v!))),
            ListTile(title: const Text('Date'), subtitle: Text(DateFormat.yMd().format(date)), onTap: () async { final d = await showDatePicker(context: context, initialDate: date, firstDate: DateTime(2000), lastDate: DateTime(2100)); if (d!=null) setState(()=> date = d); }),
            ElevatedButton(onPressed: () async { if (!_formKey.currentState!.validate()) return; _formKey.currentState!.save(); final tx = TransactionModel(title: title, amount: amount, category: category, type: type, date: date); await firestore.addTransaction(tx); Navigator.pop(context); }, child: const Text('Save'))
          ]),
        ),
      ),
    );
  }
}
