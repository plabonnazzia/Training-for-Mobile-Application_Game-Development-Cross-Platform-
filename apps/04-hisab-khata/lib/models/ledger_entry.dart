enum LedgerType { income, expense }

class LedgerEntry {
  const LedgerEntry({
    required this.id,
    required this.title,
    required this.amount,
    required this.type,
    required this.category,
    required this.date,
  });

  factory LedgerEntry.fromJson(Map<String, dynamic> json) {
    return LedgerEntry(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      type: (json['type'] as String) == 'income'
          ? LedgerType.income
          : LedgerType.expense,
      category: json['category'] as String,
      date: DateTime.parse(json['date'] as String),
    );
  }

  final String id;
  final String title;
  final double amount;
  final LedgerType type;
  final String category;
  final DateTime date;

  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'amount': amount,
        'type': type.name,
        'category': category,
        'date': date.toIso8601String(),
      };
}

class DailyLedgerSummary {
  const DailyLedgerSummary({
    required this.day,
    required this.income,
    required this.expense,
  });

  final DateTime day;
  final double income;
  final double expense;
}
