// // // import 'package:cloud_firestore/cloud_firestore.dart';
// // // import 'package:get/get.dart';

// // // class ExpensesController extends GetxController {
// // //   var selectedDateKey = ''.obs; // e.g. "2024-06-10"
// // //   var km = 0.0.obs;
// // //   var expense = 0.0.obs;
// // //   var lunch = 0.0.obs;
// // //   var total = 0.0.obs;
// // //   var bmApproval = false.obs;
// // //   var approvalPaid = false.obs;

// // //   @override
// // //   void onInit() {
// // //     super.onInit();
// // //     _setToday();
// // //     loadTotals();
// // //   }

// // //   void _setToday() {
// // //     final now = DateTime.now();
// // //     selectedDateKey.value =
// // //         '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
// // //   }

// // //   Future<void> loadTotals() async {
// // //     final doc = await FirebaseFirestore.instance
// // //         .collection('total_expense')
// // //         .doc(selectedDateKey.value)
// // //         .get();

// // //     if (doc.exists) {
// // //       final data = doc.data()!;
// // //       km.value = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
// // //       expense.value = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
// // //       lunch.value = (data['lunch_amount'] as num?)?.toDouble() ?? 0.0;
// // //       total.value = (data['total_amount'] as num?)?.toDouble() ?? 0.0;
// // //       bmApproval.value = data['bm_approval'] as bool? ?? false;
// // //       approvalPaid.value = data['approval_paid'] as bool? ?? false;
// // //     } else {
// // //       // No data yet – keep zeros
// // //       km.value = expense.value = lunch.value = total.value = 0.0;
// // //       bmApproval.value = approvalPaid.value = false;
// // //     }
// // //   }

// // //   // Call this when you change the date (optional)
// // //   void changeDate(String dateKey) {
// // //     selectedDateKey.value = dateKey;
// // //     loadTotals();
// // //   }
// // // }

// // // controller/expense_controller.dart
// // import 'dart:async';

// // import 'package:cloud_firestore/cloud_firestore.dart';
// // import 'package:firebase_auth/firebase_auth.dart';
// // import 'package:get/get.dart';

// // class ExpensesController extends GetxController {
// //   var selectedDateKey = ''.obs;
// //   var km = 0.0.obs;
// //   var expense = 0.0.obs;
// //   var lunch = 0.0.obs;
// //   var total = 0.0.obs;
// //   var bmApproval = false.obs;
// //   var approvalPaid = false.obs;
// //   var customerExpenses = <Map<String, dynamic>>[].obs; // List of expenses
// //   StreamSubscription<QuerySnapshot>? _expensesSubscription;
// //   StreamSubscription<DocumentSnapshot>? _subscription;

// //   @override
// //   void onInit() {
// //     super.onInit();
// //     _setToday();
// //     listenToTotals(); // ← Real-time listener
// //     listenToCustomerExpenses(); // ← Add this
// //   }

// //   @override
// //   void onClose() {
// //     _subscription?.cancel(); // ← Always cancel!
// //     _expensesSubscription?.cancel(); // ← Cancel both
// //     super.onClose();
// //   }

// //   void listenToCustomerExpenses() {
// //     _expensesSubscription?.cancel();

// //     final uid = FirebaseAuth.instance.currentUser?.uid;
// //     if (uid == null) {
// //       customerExpenses.clear();
// //       return;
// //     }

// //     final query = FirebaseFirestore.instance
// //         .collection('customer_expense')
// //         .where('date_key', isEqualTo: selectedDateKey.value)
// //         .where('user_id', isEqualTo: uid) // ← FILTER BY CURRENT USER
// //         .orderBy('date', descending: true);

// //     _expensesSubscription = query.snapshots().listen(
// //       (snapshot) {
// //         customerExpenses.value = snapshot.docs
// //             .map((doc) => {'id': doc.id, ...doc.data() as Map<String, dynamic>})
// //             .toList();
// //       },
// //       onError: (e) {
// //         print("Expenses listen error: $e");
// //         Get.snackbar('Error', 'Failed to load expenses');
// //       },
// //     );
// //   }

// //   void _setToday() {
// //     final now = DateTime.now();
// //     selectedDateKey.value =
// //         '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
// //   }

// //   void listenToTotals() {
// //     _subscription?.cancel(); // Cancel previous

// //     final docRef = FirebaseFirestore.instance
// //         .collection('total_expense')
// //         .doc(selectedDateKey.value);

// //     _subscription = docRef.snapshots().listen(
// //       (doc) {
// //         if (doc.exists) {
// //           final data = doc.data() as Map<String, dynamic>;
// //           km.value = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
// //           expense.value = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
// //           lunch.value = (data['lunch_amount'] as num?)?.toDouble() ?? 0.0;
// //           total.value = (data['total_amount'] as num?)?.toDouble() ?? 0.0;
// //           bmApproval.value = data['bm_approval'] as bool? ?? false;
// //           approvalPaid.value = data['approval_paid'] as bool? ?? false;
// //         } else {
// //           // No data for today
// //           km.value = expense.value = lunch.value = total.value = 0.0;
// //           bmApproval.value = approvalPaid.value = false;
// //         }
// //       },
// //       onError: (error) {
// //         print("Firestore listen error: $error");
// //         Get.snackbar('Error', 'Failed to load totals');
// //       },
// //     );
// //   }

// //   void changeDate(String dateKey) {
// //     selectedDateKey.value = dateKey;
// //     listenToTotals(); // ← Re-listen for new date
// //     listenToCustomerExpenses(); // ← Refresh list too
// //   }
// // }

// import 'dart:async';

// import 'package:cloud_firestore/cloud_firestore.dart';
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:get/get.dart';

// class ExpensesController extends GetxController {
//   // ────── Observables ──────
//   final selectedDateKey = ''.obs;
//   final km = 0.0.obs;
//   final expense = 0.0.obs;
//   final lunch = 0.0.obs;
//   final total = 0.0.obs;
//   final bmApproval = false.obs;
//   final approvalPaid = false.obs;
//   final customerExpenses = <Map<String, dynamic>>[].obs;

//   // ────── Stream subscriptions ──────
//   StreamSubscription<QuerySnapshot>? _expensesSub;
//   StreamSubscription<DocumentSnapshot>? _totalsSub;

//   // Cache the user-specific lunch amount once we load it
//   double? _userLunchAmount;

//   // ────── Lifecycle ──────
//   @override
//   void onInit() {
//     super.onInit();
//     _setToday();
//     _loadUserLunchAndEnsureTotals(); // <-- NEW
//     listenToTotals();
//     listenToCustomerExpenses();
//   }

//   @override
//   void onClose() {
//     _totalsSub?.cancel();
//     _expensesSub?.cancel();
//     super.onClose();
//   }

//   // ────── 1. Load user lunch amount & create totals doc ──────
//   Future<void> _loadUserLunchAndEnsureTotals() async {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null) return;

//     // 1. Read lunchAmount from users/<uid>
//     final userDoc = await FirebaseFirestore.instance
//         .collection('users')
//         .doc(uid)
//         .get();

//     if (!userDoc.exists) {
//       Get.snackbar('Error', 'User profile not found');
//       return;
//     }

//     final lunchStr = userDoc.get('lunchAmount') as String?;
//     _userLunchAmount = double.tryParse(lunchStr ?? '0') ?? 0.0;

//     // 2. Ensure total_expense doc exists (with the correct lunch)
//     await _ensureTotalsDocExists();
//   }

//   // Called also when the date changes
//   Future<void> _ensureTotalsDocExists() async {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null || _userLunchAmount == null) return;

//     final docRef = FirebaseFirestore.instance
//         .collection('total_expense')
//         .doc(selectedDateKey.value);

//     final snap = await docRef.get();
//     if (!snap.exists) {
//       await docRef.set({
//         'user_id': uid,
//         'date_key': selectedDateKey.value,
//         'km_amount': 0.0,
//         'expense_amount': 0.0,
//         'lunch_amount': _userLunchAmount,
//         'total_amount': _userLunchAmount,
//         'bm_approval': false,
//         'approval_paid': false,
//         'created_at': FieldValue.serverTimestamp(),
//       }, SetOptions(merge: true));
//     }
//   }

//   // ────── 2. Real-time listener for totals (fallback to create) ──────
//   void listenToTotals() {
//     _totalsSub?.cancel();

//     final docRef = FirebaseFirestore.instance
//         .collection('total_expense')
//         .doc(selectedDateKey.value);

//     _totalsSub = docRef.snapshots().listen(
//       (doc) async {
//         if (doc.exists) {
//           final data = doc.data()!;
//           _updateTotalsFromMap(data);
//         } else {
//           // Race-condition → create now
//           await _ensureTotalsDocExists();
//           final fresh = await docRef.get();
//           if (fresh.exists) _updateTotalsFromMap(fresh.data()!);
//         }
//       },
//       onError: (e) {
//         print('Totals listen error: $e');
//         Get.snackbar('Error', 'Failed to load totals');
//       },
//     );
//   }

//   void _updateTotalsFromMap(Map<String, dynamic> data) {
//     km.value = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
//     expense.value = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
//     lunch.value =
//         (data['lunch_amount'] as num?)?.toDouble() ?? _userLunchAmount ?? 0.0;
//     total.value =
//         (data['total_amount'] as num?)?.toDouble() ?? (_userLunchAmount ?? 0.0);
//     bmApproval.value = data['bm_approval'] as bool? ?? false;
//     approvalPaid.value = data['approval_paid'] as bool? ?? false;
//   }

//   // ────── 3. Customer expenses list ──────
//   void listenToCustomerExpenses() {
//     _expensesSub?.cancel();

//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null) {
//       customerExpenses.clear();
//       return;
//     }

//     final query = FirebaseFirestore.instance
//         .collection('customer_expense')
//         .where('date_key', isEqualTo: selectedDateKey.value)
//         .where('user_id', isEqualTo: uid)
//         .orderBy('date', descending: true);

//     _expensesSub = query.snapshots().listen(
//       (snap) {
//         customerExpenses.value = snap.docs
//             .map((d) => {'id': d.id, ...d.data() as Map<String, dynamic>})
//             .toList();
//       },
//       onError: (e) {
//         print('Expenses listen error: $e');
//         Get.snackbar('Error', 'Failed to load expenses');
//       },
//     );
//   }

//   // ────── 4. Date handling ──────
//   void _setToday() {
//     final now = DateTime.now();
//     selectedDateKey.value =
//         '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
//   }

//   void changeDate(String dateKey) {
//     selectedDateKey.value = dateKey;
//     _ensureTotalsDocExists(); // <-- Re-create for new date (lunch already cached)
//     listenToTotals();
//     listenToCustomerExpenses();
//   }

//   // ────── 5. Recalculate totals after adding a customer expense ──────
//   /// Call this after successfully writing a new `customer_expense`
//   Future<void> refreshTotalsFromCustomerExpenses() async {
//     final uid = FirebaseAuth.instance.currentUser?.uid;
//     if (uid == null || _userLunchAmount == null) return;

//     final snap = await FirebaseFirestore.instance
//         .collection('customer_expense')
//         .where('date_key', isEqualTo: selectedDateKey.value)
//         .where('user_id', isEqualTo: uid)
//         .get();

//     double kmSum = 0.0;
//     double expSum = 0.0;

//     for (var doc in snap.docs) {
//       final d = doc.data();
//       kmSum += (d['km'] as num?)?.toDouble() ?? 0.0;
//       expSum += (d['amount'] as num?)?.toDouble() ?? 0.0;
//     }

//     final newTotal = kmSum + expSum + _userLunchAmount!;

//     final docRef = FirebaseFirestore.instance
//         .collection('total_expense')
//         .doc(selectedDateKey.value);

//     await docRef.update({
//       'km_amount': kmSum,
//       'expense_amount': expSum,
//       'total_amount': newTotal,
//     });
//   }
// }

// controller/expense_controller.dart
import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:get/get.dart';

class ExpensesController extends GetxController {
  // ────── Observables ──────
  final selectedDateKey = ''.obs;
  final km = 0.0.obs;
  final expense = 0.0.obs;
  final lunch = 0.0.obs;
  final total = 0.0.obs;
  final bmApproval = false.obs;
  final approvalPaid = false.obs;
  final customerExpenses = <Map<String, dynamic>>[].obs;

  // ────── Stream Subscriptions ──────
  StreamSubscription<DocumentSnapshot>? _totalsSub;
  StreamSubscription<QuerySnapshot>? _expensesSub;

  // ────── User Data ──────
  double? _userLunchAmount;
  String? _currentUserId;
  DocumentReference? _userDocRef;
  CollectionReference? _userTotalsColRef;

  // ────── Lifecycle ──────
  @override
  void onInit() {
    super.onInit();
    _setToday();
    _initUserAndLoadLunch();
    listenToCustomerExpenses();
  }

  @override
  void onClose() {
    _totalsSub?.cancel();
    _expensesSub?.cancel();
    super.onClose();
  }

  // ────── 1. Initialize user, load lunch, create totals doc ──────
  Future<void> _initUserAndLoadLunch() async {
    _currentUserId = FirebaseAuth.instance.currentUser?.uid;
    if (_currentUserId == null) return;

    _userDocRef = FirebaseFirestore.instance
        .collection('users')
        .doc(_currentUserId);
    _userTotalsColRef = _userDocRef!.collection('total_expense');

    final userDoc = await _userDocRef!.get();
    if (!userDoc.exists) {
      Get.snackbar('Error', 'User profile not found');
      return;
    }

    final lunchStr = userDoc.get('lunchAmount') as String?;
    _userLunchAmount = double.tryParse(lunchStr ?? '0') ?? 0.0;

    await ensureTodayTotalsExists();
    listenToTotals(); // Safe to start after doc exists
  }

  // ────── 2. Ensure today's total_expense doc exists ──────
  Future<void> ensureTodayTotalsExists() async {
    if (_userTotalsColRef == null || _userLunchAmount == null) return;

    final docRef = _userTotalsColRef!.doc(selectedDateKey.value);
    final snap = await docRef.get();

    if (!snap.exists) {
      await docRef.set({
        'date_key': selectedDateKey.value,
        'km_amount': 0.0,
        'expense_amount': 0.0,
        'lunch_amount': _userLunchAmount,
        'total_amount': _userLunchAmount,
        'bm_approval': false,
        'approval_paid': false,
        'created_at': FieldValue.serverTimestamp(),
      }, SetOptions(merge: true));
    }
  }

  // ────── 3. Real-time listener for totals ──────
  void listenToTotals() {
    _totalsSub?.cancel();
    if (_userTotalsColRef == null) return;

    final docRef = _userTotalsColRef!.doc(selectedDateKey.value);

    _totalsSub = docRef.snapshots().listen(
      (doc) async {
        if (doc.exists) {
          final data = doc.data() as Map<String, dynamic>?; // ← CAST HERE
          if (data != null) {
            _updateTotalsFromMap(data);
          }
        } else {
          await ensureTodayTotalsExists();
          final fresh = await docRef.get();
          final freshData = fresh.data() as Map<String, dynamic>?;
          if (freshData != null) {
            _updateTotalsFromMap(freshData);
          }
        }
      },
      onError: (e) {
        print('Totals listen error: $e');
        Get.snackbar('Error', 'Failed to load totals');
      },
    );
  }

  void _updateTotalsFromMap(Map<String, dynamic> data) {
    km.value = (data['km_amount'] as num?)?.toDouble() ?? 0.0;
    expense.value = (data['expense_amount'] as num?)?.toDouble() ?? 0.0;
    lunch.value =
        (data['lunch_amount'] as num?)?.toDouble() ?? _userLunchAmount ?? 0.0;
    total.value =
        (data['total_amount'] as num?)?.toDouble() ?? (_userLunchAmount ?? 0.0);
    bmApproval.value = data['bm_approval'] as bool? ?? false;
    approvalPaid.value = data['approval_paid'] as bool? ?? false;
  }

  // ────── 4. Customer expenses (global, filtered by user_id) ──────
  void listenToCustomerExpenses() {
    _expensesSub?.cancel();
    if (_currentUserId == null) {
      customerExpenses.clear();
      return;
    }

    final query = FirebaseFirestore.instance
        .collection('customer_expense')
        .where('date_key', isEqualTo: selectedDateKey.value)
        .where('user_id', isEqualTo: _currentUserId)
        .orderBy('date', descending: true);

    _expensesSub = query.snapshots().listen(
      (snap) {
        customerExpenses.value = snap.docs.map((d) {
          final data = d.data() as Map<String, dynamic>; // ← CAST HERE
          return {'id': d.id, ...data};
        }).toList();
      },
      onError: (e) {
        print('Expenses listen error: $e');
        Get.snackbar('Error', 'Failed to load expenses');
      },
    );
  }

  // ────── 5. Date handling ──────
  void _setToday() {
    final now = DateTime.now();
    selectedDateKey.value =
        '${now.year}-${now.month.toString().padLeft(2, '0')}-${now.day.toString().padLeft(2, '0')}';
  }

  void changeDate(String dateKey) {
    selectedDateKey.value = dateKey;
    ensureTodayTotalsExists();
    listenToTotals();
    listenToCustomerExpenses();
  }

  // ────── 6. Recalculate totals after adding expense ──────
  Future<void> refreshTotalsFromCustomerExpenses() async {
    if (_currentUserId == null ||
        _userLunchAmount == null ||
        _userTotalsColRef == null)
      return;

    final snap = await FirebaseFirestore.instance
        .collection('customer_expense')
        .where('date_key', isEqualTo: selectedDateKey.value)
        .where('user_id', isEqualTo: _currentUserId)
        .get();

    double kmSum = 0.0;
    double expSum = 0.0;

    for (var doc in snap.docs) {
      final data = doc.data() as Map<String, dynamic>; // ← CAST HERE
      kmSum += (data['km'] as num?)?.toDouble() ?? 0.0;
      expSum += (data['amount'] as num?)?.toDouble() ?? 0.0;
    }

    final newTotal = kmSum + expSum + _userLunchAmount!;

    final docRef = _userTotalsColRef!.doc(selectedDateKey.value);
    await docRef.update({
      'km_amount': kmSum,
      'expense_amount': expSum,
      'total_amount': newTotal,
    });
  }
}
