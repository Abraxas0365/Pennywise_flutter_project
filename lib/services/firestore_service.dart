
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../models/transaction_model.dart';

class FirestoreService {
  final FirebaseFirestore _fire = FirebaseFirestore.instance;

  CollectionReference<Map<String,dynamic>> _txCollection(String uid) =>
      _fire.collection('users').doc(uid).collection('transactions');

  Future<void> addTransaction(TransactionModel t) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    await _txCollection(uid).add(t.toMap());
  }

  Future<void> updateTransaction(String id, TransactionModel t) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    await _txCollection(uid).doc(id).set(t.toMap(), SetOptions(merge: true));
  }

  Future<void> deleteTransaction(String id) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    await _txCollection(uid).doc(id).delete();
  }

  Stream<List<TransactionModel>> streamTransactions() {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return const Stream<List<TransactionModel>>.empty();
    return _txCollection(uid)
        .orderBy('date', descending: true)
        .snapshots()
        .map((snap) => snap.docs.map((d) => TransactionModel.fromMap(d.data(), id: d.id)).toList());
  }

  CollectionReference<Map<String,dynamic>> _budgetCollection(String uid) =>
      _fire.collection('users').doc(uid).collection('budgets');

  Future<void> setBudget(String category, double limit) async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) throw Exception('Not authenticated');
    await _budgetCollection(uid).doc(category).set({'category': category, 'limitAmount': limit});
  }

  Future<List<Map<String,dynamic>>> getBudgetsSnapshot() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) return [];
    final snap = await _budgetCollection(uid).get();
    return snap.docs.map((d) => d.data()).toList();
  }
}
