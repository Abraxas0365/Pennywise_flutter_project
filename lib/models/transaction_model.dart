
class TransactionModel {
  final String? id;
  final String title;
  final double amount;
  final String category;
  final String type;
  final DateTime date;
  final String? source;

  TransactionModel({
    this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.type,
    required this.date,
    this.source,
  });

  Map<String, dynamic> toMap() => {
        'title': title,
        'amount': amount,
        'category': category,
        'type': type,
        'date': date.toIso8601String(),
        if (source != null) 'source': source,
      };

  factory TransactionModel.fromMap(Map<String, dynamic> m, {String? id}) {
    return TransactionModel(
      id: id ?? (m['id']?.toString()),
      title: m['title'] ?? '',
      amount: (m['amount'] as num?)?.toDouble() ?? 0.0,
      category: m['category'] ?? 'Other',
      type: m['type'] ?? 'expense',
      date: DateTime.tryParse(m['date'] ?? '') ?? DateTime.now(),
      source: m['source'],
    );
  }
}
