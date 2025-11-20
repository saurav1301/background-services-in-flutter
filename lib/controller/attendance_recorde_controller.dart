// controller/attendance_record_controller.dart
import 'dart:async';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:intl/intl.dart';
import 'package:collection/collection.dart'; // for firstWhereOrNull

class AttendanceRecordController extends GetxController {
  // ── Reactive variables ─────────────────────────────────────
  var fromDate = DateTime.now().subtract(const Duration(days: 6)).obs;
  var toDate = DateTime.now().obs;
  var attendanceList = <Map<String, dynamic>>[].obs;
  var presentDays = 0.obs;
  var absentDays = 0.obs;
  var isLoading = true.obs;
  var userInTime = ''.obs; // e.g. "10:00 AM"

  StreamSubscription<QuerySnapshot>? _subscription;

  // ── Lifecycle ───────────────────────────────────────────────
  @override
  void onInit() {
    super.onInit();
    _setDefaultWeek();
    _loadUserInTime(); // ← async, will trigger listener when ready
    ever(userInTime, (_) => listenToAttendance());
  }

  @override
  void onClose() {
    _subscription?.cancel();
    super.onClose();
  }

  // ── Default week (Mon → Sun) ───────────────────────────────
  void _setDefaultWeek() {
    final now = DateTime.now();
    final monday = now.subtract(Duration(days: now.weekday - 1));
    final sunday = monday.add(const Duration(days: 6));

    fromDate.value = DateTime(monday.year, monday.month, monday.day);
    toDate.value = DateTime(sunday.year, sunday.month, sunday.day);
    if (toDate.value.isAfter(now)) {
      toDate.value = DateTime(now.year, now.month, now.day);
    }
  }

  // ── Load the employee’s official “in‑time” ─────────────────
  Future<void> _loadUserInTime() async {
    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      userInTime.value = '10:00 AM';
      return;
    }

    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();
      userInTime.value = doc.get('inTime')?.toString() ?? '10:00 AM';
    } catch (_) {
      userInTime.value = '10:00 AM';
    }
    // ever() will call listenToAttendance() now
  }

  // ── Date pickers ───────────────────────────────────────────
  Future<void> pickFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: fromDate.value,
      firstDate: DateTime(2020),
      lastDate: toDate.value,
    );
    if (picked != null && picked.isBefore(toDate.value)) {
      fromDate.value = picked;
      listenToAttendance();
    }
  }

  Future<void> pickToDate(BuildContext context) async {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);

    final picked = await showDatePicker(
      context: context,
      initialDate: toDate.value,
      firstDate: fromDate.value,
      lastDate: today,
    );
    if (picked != null && picked.isAfter(fromDate.value)) {
      toDate.value = picked;
      listenToAttendance();
    }
  }

  // ── Helpers ───────────────────────────────────────────────
  String formatDate(DateTime date) => DateFormat('MMM dd, yyyy').format(date);
  String formatTime(Timestamp? timestamp) {
    if (timestamp == null) return '--:--';
    return DateFormat('h:mm a').format(timestamp.toDate());
  }

  // ── **NEW** – is the employee late? ───────────────────────
  bool _isLate(Timestamp? startTime) {
    if (startTime == null || userInTime.value.isEmpty) return false;

    try {
      final inTimeStr = userInTime.value;
      final today = DateTime.now();

      // Parse the official in‑time (e.g. "10:00 AM")
      final inDateTime = DateFormat('h:mm a').parse(inTimeStr);
      final inFull = DateTime(
        today.year,
        today.month,
        today.day,
        inDateTime.hour,
        inDateTime.minute,
      );

      // Build the actual start time on the same day
      final startFull = startTime.toDate();
      final startToday = DateTime(
        today.year,
        today.month,
        today.day,
        startFull.hour,
        startFull.minute,
      );

      return startToday.isAfter(inFull);
    } catch (_) {
      return false;
    }
  }

  // ── **NEW** – all dates between fromDate ↔ toDate ─────────
  List<DateTime> _getDatesInRange() {
    final List<DateTime> dates = [];
    for (int i = 0; i <= toDate.value.difference(fromDate.value).inDays; i++) {
      dates.add(fromDate.value.add(Duration(days: i)));
    }
    return dates;
  }

  // ── Real‑time listener (per‑user sub‑collection) ───────────
  void listenToAttendance() {
    _subscription?.cancel();
    isLoading.value = true;

    final uid = FirebaseAuth.instance.currentUser?.uid;
    if (uid == null) {
      isLoading.value = false;
      return;
    }

    final fromKey = DateFormat('yyyy-MM-dd').format(fromDate.value);
    final toKey = DateFormat('yyyy-MM-dd').format(toDate.value);

    final query = FirebaseFirestore.instance
        .collection('users')
        .doc(uid)
        .collection('attendance')
        .where(FieldPath.documentId, isGreaterThanOrEqualTo: fromKey)
        .where(FieldPath.documentId, isLessThanOrEqualTo: toKey)
        .orderBy(FieldPath.documentId);

    _subscription = query.snapshots().listen(
      (snapshot) {
        final docs = snapshot.docs;
        final List<Map<String, dynamic>> list = [];

        int present = 0;
        final expectedDates = _getDatesInRange();

        for (final date in expectedDates) {
          final key = DateFormat('yyyy-MM-dd').format(date);
          final doc = docs.firstWhereOrNull((d) => d.id == key);

          if (doc != null && doc.data().containsKey('start_time')) {
            final data = doc.data();
            final startTime = data['start_time'] as Timestamp?;
            final endTime = data['end_time'] as Timestamp?;
            final isLate = _isLate(startTime);

            list.add({
              'date': date,
              'startTime': startTime,
              'endTime': endTime,
              'isLate': isLate,
            });
            present++;
          }
        }

        attendanceList.value = list;
        presentDays.value = present;
        absentDays.value = expectedDates.length - present;
        isLoading.value = false;
      },
      onError: (e) {
        Get.snackbar('Error', 'Failed to load attendance: $e');
        isLoading.value = false;
      },
    );
  }

  // ── Getters for UI ───────────────────────────────────────
  String get fromDateStr => formatDate(fromDate.value);
  String get toDateStr => formatDate(toDate.value);
}
