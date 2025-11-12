
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/transaction_model.dart';
import '../services/firestore_service.dart';

final firestoreServiceProvider = Provider((ref) => FirestoreService());

final transactionsStreamProvider = StreamProvider<List<TransactionModel>>((ref) {
  final s = ref.read(firestoreServiceProvider);
  return s.streamTransactions();
});
