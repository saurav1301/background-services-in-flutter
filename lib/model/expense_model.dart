// models/expense_model.dart
class ExpenseModel {
  final String customerName;
  final String date; // e.g. "Jun 10, 2024"
  final String purchaseItem;
  final double amount;
  final String userId; // <-- NEW
  final String dateKey; // <-- NEW (yyyy-MM-dd) for grouping

  ExpenseModel({
    required this.customerName,
    required this.date,
    required this.purchaseItem,
    required this.amount,
    required this.userId,
    required this.dateKey,
  });

  Map<String, dynamic> toMap() => {
    'customer_name': customerName,
    'date': date,
    'purchase_item': purchaseItem,
    'amount': amount,
    'user_id': userId,
    'date_key': dateKey,
  };
}
