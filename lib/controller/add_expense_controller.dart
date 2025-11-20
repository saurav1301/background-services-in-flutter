// // // controller/add_expense_controller.dart
// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:engineer/model/expense_model.dart';
// // import 'package:flutter/material.dart';
// // import 'package:get/get.dart';

// // class AddExpenseController extends GetxController {
// //   final customerNameController = TextEditingController();
// //   final purchaseItemController = TextEditingController();
// //   final amountController = TextEditingController();
// //   var selectedDate = ''.obs;

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     // Prefill today's date
// //     final now = DateTime.now();
// //     selectedDate.value = '${_monthName(now.month)} ${now.day}, ${now.year}';
// //   }

// //   @override
// //   void onClose() {
// //     customerNameController.dispose();
// //     purchaseItemController.dispose();
// //     amountController.dispose();
// //     super.onClose();
// //   }

// //   String _monthName(int month) {
// //     const months = [
// //       'Jan',
// //       'Feb',
// //       'Mar',
// //       'Apr',
// //       'May',
// //       'Jun',
// //       'Jul',
// //       'Aug',
// //       'Sep',
// //       'Oct',
// //       'Nov',
// //       'Dec',
// //     ];
// //     return months[month - 1];
// //   }

// //   Future<void> pickDate(BuildContext context) async {
// //     final picked = await showDatePicker(
// //       context: context,
// //       initialDate: DateTime.now(),
// //       firstDate: DateTime(2000),
// //       lastDate: DateTime(2100),
// //     );
// //     if (picked != null) {
// //       selectedDate.value =
// //           '${_monthName(picked.month)} ${picked.day}, ${picked.year}';
// //     }
// //   }

// //   Future<void> saveExpense() async {
// //     if (customerNameController.text.isEmpty ||
// //         purchaseItemController.text.isEmpty ||
// //         amountController.text.isEmpty ||
// //         selectedDate.value.isEmpty) {
// //       Get.snackbar('Error', 'Please fill all fields');
// //       return;
// //     }

// //     final amount = double.tryParse(amountController.text) ?? 0.0;
// //     if (amount <= 0) {
// //       Get.snackbar('Error', 'Invalid amount');
// //       return;
// //     }

// //     final model = ExpenseModel(
// //       customerName: customerNameController.text,
// //       date: selectedDate.value,
// //       purchaseItem: purchaseItemController.text,
// //       amount: amount,
// //     );

// //     try {
// //       await FirebaseFirestore.instance
// //           .collection('customer_expense')
// //           .add(model.toMap());
// //       Get.snackbar('Success', 'Expense added');
// //       Get.offNamed("/expense");
// //       // Clear fields
// //       customerNameController.clear();
// //       purchaseItemController.clear();
// //       amountController.clear();
// //       // Reset date to today
// //       final now = DateTime.now();
// //       selectedDate.value = '${_monthName(now.month)} ${now.day}, ${now.year}';
// //     } catch (e) {
// //       Get.snackbar('Error', e.toString());
// //       print(e.toString());
// //     }
// //   }
// // }

// // controller/add_expense_controller.dart
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:engineer/model/expense_model.dart';
// import 'package:engineer/model/total_expense_model.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class AddExpenseController extends GetxController {
//   // ── UI Controllers ───────────────────────────────────────
//   final customerNameController = TextEditingController();
//   final purchaseItemController = TextEditingController();
//   final amountController = TextEditingController();
//   var selectedDate = ''.obs; // UI display: "Jun 10, 2024"
//   var selectedDateKey = ''.obs; // Internal key: "2024-06-10"

//   // ── Init ─────────────────────────────────────────────────
//   @override
//   void onInit() {
//     super.onInit();
//     _setToday();
//   }

//   @override
//   void onClose() {
//     customerNameController.dispose();
//     purchaseItemController.dispose();
//     amountController.dispose();
//     super.onClose();
//   }

//   // ── Helper: today ---------------------------------------------------------
//   void _setToday() {
//     final now = DateTime.now();
//     selectedDate.value = _formatDisplayDate(now);
//     selectedDateKey.value = _formatKeyDate(now);
//   }

//   String _formatDisplayDate(DateTime d) {
//     const months = [
//       'Jan',
//       'Feb',
//       'Mar',
//       'Apr',
//       'May',
//       'Jun',
//       'Jul',
//       'Aug',
//       'Sep',
//       'Oct',
//       'Nov',
//       'Dec',
//     ];
//     return '${months[d.month - 1]} ${d.day}, ${d.year}';
//   }

//   String _formatKeyDate(DateTime d) =>
//       '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

//   // ── Date Picker -----------------------------------------------------------
//   Future<void> pickDate(BuildContext context) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: DateTime.now(),
//       firstDate: DateTime(2000),
//       lastDate: DateTime(2100),
//     );
//     if (picked != null) {
//       selectedDate.value = _formatDisplayDate(picked);
//       selectedDateKey.value = _formatKeyDate(picked);
//     }
//   }

//   Future<void> saveExpense() async {
//     // ---- Validation -------------------------------------------------------
//     if (customerNameController.text.isEmpty ||
//         purchaseItemController.text.isEmpty ||
//         amountController.text.isEmpty ||
//         selectedDate.value.isEmpty) {
//       Get.snackbar('Error', 'Please fill all fields');
//       return;
//     }

//     final amount = double.tryParse(amountController.text) ?? 0.0;
//     if (amount <= 0) {
//       Get.snackbar('Error', 'Invalid amount');
//       return;
//     }

//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null) {
//       Get.snackbar('Error', 'You must be logged in');
//       return;
//     }

//     final firestore = FirebaseFirestore.instance;

//     try {
//       await firestore.runTransaction((tx) async {
//         // ──────────────────────── STEP 1: READS ONLY ────────────────────────
//         final totalDocRef = firestore
//             .collection('total_expense')
//             .doc(selectedDateKey.value);
//         final totalSnap = await tx.get(totalDocRef);

//         final userDocRef = firestore.collection('users').doc(uid);
//         final userSnap = await tx.get(userDocRef);

//         // ──────────────────────── STEP 2: PREPARE DATA ───────────────────────
//         double currentExpense = 0.0;
//         double currentLunch = 0.0;
//         double currentKm = 0.0;
//         bool bmApproval = false;
//         bool approvalPaid = false;
//         String existingUserId = '';

//         if (totalSnap.exists) {
//           final data = totalSnap.data()!;
//           existingUserId = data['user_id'] ?? '';
//           currentExpense = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
//           currentLunch = (data['lunch_amount'] as num?)?.toDouble() ?? 0.0;
//           currentKm = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
//           bmApproval = data['bm_approval'] as bool? ?? false;
//           approvalPaid = data['approval_paid'] as bool? ?? false;
//         } else {
//           // First expense of the day → read lunch from user
//           if (userSnap.exists) {
//             final lunchStr = userSnap.get('lunchAmount')?.toString() ?? '0';
//             currentLunch = double.tryParse(lunchStr) ?? 0.0;
//           }
//         }

//         final newExpenseTotal = currentExpense + amount;
//         final newGrandTotal = currentKm + newExpenseTotal + currentLunch;

//         // ──────────────────────── STEP 3: WRITES ONLY ────────────────────────
//         // 1. Add individual expense
//         final expenseRef = firestore.collection('customer_expense').doc();
//         final expense = ExpenseModel(
//           customerName: customerNameController.text.trim(),
//           date: selectedDate.value,
//           purchaseItem: purchaseItemController.text.trim(),
//           amount: amount,
//           userId: uid,
//           dateKey: selectedDateKey.value,
//         );
//         tx.set(expenseRef, expense.toMap());

//         // 2. Update/Create daily total
//         final totalModel = TotalExpenseModel(
//           userId: uid,
//           kmAmount: currentKm,
//           expenseAmount: newExpenseTotal,
//           lunchAmount: currentLunch,
//           totalAmount: newGrandTotal,
//           bmApproval: bmApproval,
//           approvalPaid: approvalPaid,
//           dateKey: selectedDateKey.value,
//         );
//         tx.set(totalDocRef, totalModel.toMap(), SetOptions(merge: true));
//       });

//       // ──────────────────────── SUCCESS ─────────────────────────────────────
//       Get.snackbar('Success', 'Expense added & totals updated');
//       Get.offNamed('/expense');

//       // Reset form
//       customerNameController.clear();
//       purchaseItemController.clear();
//       amountController.clear();
//       _setToday();
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to save: $e');
//       print('Transaction error: $e');
//     }
//   }
// }

// controller/add_expense_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:engineer/model/expense_model.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExpenseController extends GetxController {
  // ── UI Controllers ───────────────────────────────────────
  final customerNameController = TextEditingController();
  final purchaseItemController = TextEditingController();
  final amountController = TextEditingController();
  var selectedDate = ''.obs; // UI: "Jun 10, 2024"
  var selectedDateKey = ''.obs; // Key: "2024-06-10"
  final isSaving = false.obs; // <-- ADD THIS

  // ── Init ─────────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _setToday();
  }

  @override
  void onClose() {
    customerNameController.dispose();
    purchaseItemController.dispose();
    amountController.dispose();
    super.onClose();
  }

  // ── Helper: today ---------------------------------------------------------
  void _setToday() {
    final now = DateTime.now();
    selectedDate.value = _formatDisplayDate(now);
    selectedDateKey.value = _formatKeyDate(now);
  }

  String _formatDisplayDate(DateTime d) {
    const months = [
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[d.month - 1]} ${d.day}, ${d.year}';
  }

  String _formatKeyDate(DateTime d) =>
      '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

  // ── Date Picker -----------------------------------------------------------
  Future<void> pickDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked != null) {
      selectedDate.value = _formatDisplayDate(picked);
      selectedDateKey.value = _formatKeyDate(picked);
    }
  }

  // ── Save Expense (Transaction) ───────────────────────────────────────────
  Future<void> saveExpense() async {
    // ---- Validation -------------------------------------------------------
    if (customerNameController.text.isEmpty ||
        purchaseItemController.text.isEmpty ||
        amountController.text.isEmpty) {
      Get.snackbar('Error', 'Please fill all fields');
      return;
    }

    final amount = double.tryParse(amountController.text) ?? 0.0;
    if (amount <= 0) {
      Get.snackbar('Error', 'Invalid amount');
      return;
    }

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      Get.snackbar('Error', 'You must be logged in');
      return;
    }

    final firestore = FirebaseFirestore.instance;
    final userRef = firestore.collection('users').doc(uid);
    final totalsColRef = userRef.collection('total_expense');
    final totalDocRef = totalsColRef.doc(selectedDateKey.value);
    isSaving.value = true; // ← Start loader

    try {
      await firestore.runTransaction((tx) async {
        // ── 1. Read user profile (for lunch amount) ───────────────────────
        final userSnap = await tx.get(userRef);
        if (!userSnap.exists) throw 'User profile not found';

        final lunchStr = userSnap.get('lunchAmount')?.toString() ?? '0';
        final lunchAmount = double.tryParse(lunchStr) ?? 0.0;

        // ── 2. Read today's total (if exists) ─────────────────────────────
        final totalSnap = await tx.get(totalDocRef);

        double currentKm = 0.0;
        double currentExpense = 0.0;
        double currentLunch = lunchAmount;
        bool bmApproval = false;
        bool approvalPaid = false;

        if (totalSnap.exists) {
          final data = totalSnap.data()!;
          currentKm = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
          currentExpense = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
          currentLunch =
              (data['lunch_amount'] as num?)?.toDouble() ?? lunchAmount;
          bmApproval = data['bm_approval'] as bool? ?? false;
          approvalPaid = data['approval_paid'] as bool? ?? false;
        }

        // ── 3. Calculate new totals ───────────────────────────────────────
        final newExpenseTotal = currentExpense + amount;
        final newGrandTotal = currentKm + newExpenseTotal + currentLunch;

        // ── 4. Write individual expense ───────────────────────────────────
        final expenseRef = firestore.collection('customer_expense').doc();
        final expense = {
          'customer_name': customerNameController.text.trim(),
          'purchase_item': purchaseItemController.text.trim(),
          'amount': amount,
          'date': selectedDate.value,
          'date_key': selectedDateKey.value,
          'user_id': uid,
          'created_at': FieldValue.serverTimestamp(),
        };
        tx.set(expenseRef, expense);

        // ── 5. Write daily total (in user's subcollection) ────────────────
        final totalData = {
          'km_amount': currentKm,
          'expense_amount': newExpenseTotal,
          'lunch_amount': currentLunch,
          'total_amount': newGrandTotal,
          'bm_approval': bmApproval,
          'approval_paid': approvalPaid,
          'date_key': selectedDateKey.value,
          'created_at': FieldValue.serverTimestamp(),
        };
        tx.set(totalDocRef, totalData, SetOptions(merge: true));
      });

      // ── Success ───────────────────────────────────────────────────────
      Get.snackbar(
        'Success',
        'Expense added & totals updated',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      Get.offNamed('/expense');

      // Reset form
      customerNameController.clear();
      purchaseItemController.clear();
      amountController.clear();
      _setToday();
    } catch (e) {
      Get.snackbar(
        'Error',
        'Failed to save: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      print('Transaction error: $e');
    } finally {
      isSaving.value = false; // ← Stop loader
    }
  }
}
