// // controller/tr_history_controller.dart
// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class TRHistoryController extends GetxController {
//   var fromDate = DateTime.now().obs;
//   var toDate = DateTime.now().obs;
//   var totalExpenses = <Map<String, dynamic>>[].obs;
//   var isLoading = false.obs;

//   @override
//   void onInit() {
//     super.onInit();
//     _setDefaultDates();
//     loadFilteredData();
//   }

//   void _setDefaultDates() {
//     final now = DateTime.now();
//     fromDate.value = DateTime(now.year, now.month, 1); // 1st of month
//     toDate.value = now;
//   }

//   String _formatDate(DateTime date) {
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
//     return '${months[date.month - 1]} ${date.day}, ${date.year}';
//   }

//   String _formatKey(DateTime date) =>
//       '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

//   Future<void> pickFromDate(BuildContext context) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: fromDate.value,
//       firstDate: DateTime(2020),
//       lastDate: DateTime.now(),
//     );
//     if (picked != null && picked != fromDate.value) {
//       fromDate.value = picked;
//       loadFilteredData();
//     }
//   }

//   Future<void> pickToDate(BuildContext context) async {
//     final picked = await showDatePicker(
//       context: context,
//       initialDate: toDate.value,
//       firstDate: fromDate.value,
//       lastDate: DateTime.now(),
//     );
//     if (picked != null && picked != toDate.value) {
//       toDate.value = picked;
//       loadFilteredData();
//     }
//   }

//   Future<void> loadFilteredData() async {
//     isLoading.value = true;
//     final fromKey = _formatKey(fromDate.value);
//     final toKey = _formatKey(toDate.value);

//     try {
//       final snapshot = await FirebaseFirestore.instance
//           .collection('total_expense')
//           .where(FieldPath.documentId, isGreaterThanOrEqualTo: fromKey)
//           .where(FieldPath.documentId, isLessThanOrEqualTo: toKey)
//           .orderBy(FieldPath.documentId, descending: true)
//           .get();

//       totalExpenses.value = snapshot.docs.map((doc) {
//         final data = doc.data();
//         return {
//           'date_key': doc.id,
//           'total_amount': (data['total_amount'] as num?)?.toDouble() ?? 0.0,
//           'bm_approval': data['bm_approval'] as bool? ?? false,
//           'approval_paid': data['approval_paid'] as bool? ?? false,
//         };
//       }).toList();
//     } catch (e) {
//       Get.snackbar('Error', 'Failed to load data');
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   double get grandTotal => totalExpenses.fold(
//     0.0,
//     (sum, item) => sum + (item['total_amount'] as double),
//   );

//   String get fromDateStr => _formatDate(fromDate.value);
//   String get toDateStr => _formatDate(toDate.value);
// }

// controller/tr_history_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TRHistoryController extends GetxController {
  // ────── Filters ──────
  final fromDate = DateTime.now().obs;
  final toDate = DateTime.now().obs;

  // ────── Data ──────
  final totalExpenses = <Map<String, dynamic>>[].obs;
  final isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    _setDefaultDates();
    loadFilteredData();
  }

  // ────── Default: 1st of current month → today ──────
  void _setDefaultDates() {
    final now = DateTime.now();
    fromDate.value = DateTime(now.year, now.month, 1);
    toDate.value = now;
  }

  // ────── Date Formatting ──────
  String _formatDisplayDate(DateTime date) {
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
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatKeyDate(DateTime date) =>
      '${date.year}-${date.month.toString().padLeft(2, '0')}-${date.day.toString().padLeft(2, '0')}';

  // ────── Date Pickers ──────
  Future<void> pickFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fromDate.value,
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != fromDate.value) {
      fromDate.value = picked;
      loadFilteredData();
    }
  }

  Future<void> pickToDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: toDate.value,
      firstDate: fromDate.value,
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != toDate.value) {
      toDate.value = picked;
      loadFilteredData();
    }
  }

  // ────── Load Data from All Users' total_expenses ──────
  Future<void> loadFilteredData() async {
    isLoading.value = true;
    totalExpenses.clear();

    final firestore = FirebaseFirestore.instance;
    final fromKey = _formatKeyDate(fromDate.value);
    final toKey = _formatKeyDate(toDate.value);

    try {
      // Step 1: Get all users
      final usersSnap = await firestore.collection('users').get();
      final List<Map<String, dynamic>> results = [];

      // Step 2: For each user, query their total_expenses in date range
      for (final userDoc in usersSnap.docs) {
        final uid = userDoc.id;
        final totalsCol = firestore
            .collection('users')
            .doc(uid)
            .collection('total_expense');

        final snap = await totalsCol
            .where(FieldPath.documentId, isGreaterThanOrEqualTo: fromKey)
            .where(FieldPath.documentId, isLessThanOrEqualTo: toKey)
            .orderBy(FieldPath.documentId, descending: true)
            .get();

        for (final doc in snap.docs) {
          final data = doc.data();
          results.add({
            'date_key': doc.id,
            'total_amount': (data['total_amount'] as num?)?.toDouble() ?? 0.0,
            'bm_approval': data['bm_approval'] as bool? ?? false,
            'approval_paid': data['approval_paid'] as bool? ?? false,
            'user_id': uid,
            'user_name': userDoc['name'] as String? ?? 'Unknown',
          });
        }
      }

      // Sort by date descending
      results.sort((a, b) => b['date_key'].compareTo(a['date_key']));
      totalExpenses.value = results;
    } catch (e) {
      Get.snackbar('Error', 'Failed to load history: $e');
      print('Load error: $e');
    } finally {
      isLoading.value = false;
    }
  }

  // ────── Computed Totals ──────
  double get grandTotal => totalExpenses.fold(
    0.0,
    (sum, item) => sum + (item['total_amount'] as double),
  );

  String get fromDateStr => _formatDisplayDate(fromDate.value);
  String get toDateStr => _formatDisplayDate(toDate.value);
}
