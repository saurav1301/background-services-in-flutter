// models/total_expense_model.dart
class TotalExpenseModel {
  final String userId; // <-- NEW
  final double kmAmount;
  final double expenseAmount;
  final double lunchAmount;
  final double totalAmount;
  final bool bmApproval;
  final bool approvalPaid;
  final String dateKey; // document id = yyyy-MM-dd

  TotalExpenseModel({
    required this.userId,
    this.kmAmount = 0.0,
    this.expenseAmount = 0.0,
    this.lunchAmount = 0.0,
    this.totalAmount = 0.0,
    this.bmApproval = false,
    this.approvalPaid = false,
    required this.dateKey,
  });

  Map<String, dynamic> toMap() => {
    'user_id': userId,
    'km_amount': kmAmount,
    'expense_amount': expenseAmount,
    'lunch_amount': lunchAmount,
    'total_amount': totalAmount,
    'bm_approval': bmApproval,
    'approval_paid': approvalPaid,
  };
}
