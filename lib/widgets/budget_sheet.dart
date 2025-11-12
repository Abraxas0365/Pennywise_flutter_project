
import 'package:flutter/material.dart';
import '../services/firestore_service.dart';

class BudgetSheet extends StatefulWidget {
  const BudgetSheet({Key? key}) : super(key: key);

  @override
  State<BudgetSheet> createState() => _BudgetSheetState();
}

class _BudgetSheetState extends State<BudgetSheet> {
  final _formKey = GlobalKey<FormState>();
  String _category = 'Food';
  double _limit = 0.0;
  final _categories = ['Food','Transport','Utilities','Entertainment','Education','Other'];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: MediaQuery.of(context).viewInsets,
      child: Container(
        padding: const EdgeInsets.all(12),
        child: Form(
          key: _formKey,
          child: Wrap(children: [
            const Text('Manage Budget', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            DropdownButtonFormField<String>(initialValue: _category, items: _categories.map((c) => DropdownMenuItem(value: c, child: Text(c))).toList(), onChanged: (v) => setState(()=> _category = v!)),
            TextFormField(decoration: const InputDecoration(labelText: 'Limit (₱)'), keyboardType: TextInputType.numberWithOptions(decimal: true), onSaved: (v) => _limit = double.tryParse(v ?? '0') ?? 0.0),
            ElevatedButton(onPressed: () async { _formKey.currentState!.save(); await FirestoreService().setBudget(_category, _limit); Navigator.pop(context); }, child: const Text('Save'))
          ]),
        ),
      ),
    );
  }
}
