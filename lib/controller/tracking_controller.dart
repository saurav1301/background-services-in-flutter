import 'dart:async';
import 'dart:io';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';

class TrackingController extends GetxController {
  final RxDouble totalDistance = 0.0.obs;
  final RxBool isTracking = false.obs;
  final RxDouble userKmRate = 0.0.obs;
  final RxString userLunchAmount = '0'.obs;
  final RxString currentAttendanceDate = ''.obs;
  final RxString currentDate = ''.obs;
  final RxString currentTime = ''.obs;

  Timer? _clockTimer;

  StreamSubscription<Map<String, dynamic>?>? _streamSubscription;

  @override
  void onInit() {
    super.onInit();
    _startClock();
    print("TrackingController: onInit called");
    fetchUserData(); // Fetch user data from Firebase
    _checkServiceStatus();
    _listenToUpdates();
    // checkAndRequestLocationPermission();
  }

  void _startClock() {
    final now = DateTime.now();
    currentDate.value = DateFormat('MMM dd, yyyy').format(now);
    currentTime.value = DateFormat('h:mm a').format(now);

    _clockTimer = Timer.periodic(const Duration(seconds: 1), (_) {
      final now = DateTime.now();
      currentDate.value = DateFormat('MMM dd, yyyy').format(now);
      currentTime.value = DateFormat('h:mm a').format(now);
    });
  }

  Future<bool> checkLocationPermission() async {
    print("Permission Check: Starting location permission check");

    // सिर्फ चेक करो, request मत करो
    LocationPermission permission = await Geolocator.checkPermission();

    if (permission == LocationPermission.always ||
        permission == LocationPermission.whileInUse) {
      print("Permission Check: Permission already granted");
      return true; // पहले से है, OK
    }

    // अगर नहीं है, तो कस्टम डायलॉग दिखाओ (बिना request के)
    await Get.dialog(
      AlertDialog(
        title: const Text('Location Permission Needed'),
        content: const Text(
          "To start the trip, please allow Location Permission – 'Allow all the time' .\n\n"
          "📱 Follow these steps:\n"
          "1️⃣ Tap 'Go to Settings' below.\n"
          "2️⃣ Select Permissions → Location.\n"
          "3️⃣ Choose 'Allow all the time'.\n\n",
        ),
        actions: [
          TextButton(
            onPressed: () => Get.back(), // Cancel, ट्रिप न शुरू
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Get.back(); // डायलॉग बंद करो
              await Geolocator.openAppSettings(); // सेटिंग्स ओपन करो
              Get.snackbar(
                "Settings Opened",
                "Please enable 'Allow all the time' and restart the app.",
                backgroundColor: Colors.orange,
              );
            },
            child: const Text('Open Settings'),
          ),
        ],
      ),
      barrierDismissible: false,
    );

    print("Permission Check: Permission not granted, user must set manually");
    return false; // परमिशन नहीं है, ट्रिप मत शुरू करो
  }

  Future<void> fetchUserData() async {
    print("TrackingController: Fetching user data from Firebase");
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) {
        print("TrackingController: No current user found");
        return;
      }

      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(user.uid)
          .get();

      if (doc.exists) {
        final data = doc.data()!;
        print("TrackingController: User data fetched: ${data.toString()}");
        userKmRate.value =
            double.tryParse(data['kmAmount']?.toString() ?? '0') ?? 0.0;
        userLunchAmount.value = data['lunchAmount']?.toString() ?? '0';
        print(
          "TrackingController: Set userKmRate to ${userKmRate.value}, userLunchAmount to ${userLunchAmount.value}",
        );
      } else {
        print("TrackingController: User document does not exist");
      }
    } catch (e) {
      print("TrackingController: Error fetching user data: $e");
      Get.snackbar("Error", "Failed to fetch user data: $e");
    }
  }

  Future<bool> takeStartPhoto() async {
    print("TrackingController: takeStartPhoto called");
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "User not authenticated");
      return false;
    }

    final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final attendanceRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('attendance')
        .doc(date);
    final doc = await attendanceRef.get();
    if (doc.exists && doc.data()?['start_image'] != null) {
      Get.snackbar(
        'Already Taken',
        'Start photo already taken for today',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }

    final picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo == null) {
      Get.snackbar('Cancelled', 'Photo taking cancelled');
      return false;
    }

    // Show loading dialog
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      final fileName = '${date}_start.jpg';
      final storageRef = FirebaseStorage.instance.ref().child(
        'attendance_selfies/${user.uid}/$fileName',
      );
      final uploadTask = storageRef.putFile(File(photo.path));
      final snapshot = await uploadTask.whenComplete(() {});
      final url = await snapshot.ref.getDownloadURL();

      await attendanceRef.set({
        'start_image': url,
        'user_id': user.uid,
      }, SetOptions(merge: true));

      currentAttendanceDate.value = date;
      Get.back(); // Close loading dialog
      Get.snackbar(
        'Success',
        'Start photo uploaded!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      return true;
    } catch (e) {
      Get.back(); // Close loading dialog
      print("TrackingController: Error in start photo upload: $e");
      Get.snackbar(
        'Error',
        'Failed to upload photo: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
  }

  Future<bool> takeEndPhoto() async {
    print("TrackingController: takeEndPhoto called");
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "User not authenticated");
      return false;
    }

    final date = currentAttendanceDate.value;
    if (date.isEmpty) {
      Get.snackbar('Error', 'No active trip to end');
      return false;
    }

    final attendanceRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('attendance')
        .doc(date);
    final doc = await attendanceRef.get();
    if (doc.exists && doc.data()?['end_image'] != null) {
      Get.snackbar(
        'Already Taken',
        'End photo already taken for today',
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
      return false;
    }

    final picker = ImagePicker();
    final XFile? photo = await picker.pickImage(source: ImageSource.camera);
    if (photo == null) {
      Get.snackbar('Cancelled', 'Photo taking cancelled');
      return false;
    }

    // Show loading dialog
    Get.dialog(
      const Center(child: CircularProgressIndicator()),
      barrierDismissible: false,
    );

    try {
      final fileName = '${date}_end.jpg';
      final storageRef = FirebaseStorage.instance.ref().child(
        'attendance_selfies/${user.uid}/$fileName',
      );
      final uploadTask = storageRef.putFile(File(photo.path));
      final snapshot = await uploadTask.whenComplete(() {});
      final url = await snapshot.ref.getDownloadURL();

      await attendanceRef.update({'end_image': url});

      Get.back(); // Close loading dialog
      Get.snackbar(
        'Success',
        'End photo uploaded!',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      return true;
    } catch (e) {
      Get.back(); // Close loading dialog
      print("TrackingController: Error in end photo upload: $e");
      Get.snackbar(
        'Error',
        'Failed to upload photo: $e',
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
      return false;
    }
  }

  void _listenToUpdates() {
    print("TrackingController: Setting up stream listener for updates");
    final service = FlutterBackgroundService();
    _streamSubscription = service.on('update').listen((event) {
      print("TrackingController: Received update event: $event");
      if (event != null && event['distance'] is num) {
        final newDistance = (event['distance'] as num).toDouble();
        print("TrackingController: Updating totalDistance to $newDistance");
        totalDistance.value = newDistance;
      }
    });
  }

  Future<void> _checkServiceStatus() async {
    print("TrackingController: Checking service status");
    final service = FlutterBackgroundService();
    final isRunning = await service.isRunning();
    print("TrackingController: Service isRunning: $isRunning");
    isTracking.value = isRunning;
  }

  Future<void> _startService() async {
    print("TrackingController: _startService called");
    final service = FlutterBackgroundService();
    final isRunning = await service.isRunning();
    print("TrackingController: Service isRunning before start: $isRunning");
    if (isRunning) {
      print("TrackingController: Service already running, showing snackbar");
      Get.snackbar("Already Running", "Trip already started!");
      return;
    }

    // Ensure user data is fetched before starting (kmRate needed for calculations)
    if (userKmRate.value == 0.0) {
      await fetchUserData();
    }

    print("TrackingController: Starting service");
    await service.startService(); // Await the start
    print("TrackingController: Service startService completed");

    // Double-check after await
    final started = await service.isRunning();
    print("TrackingController: Service isRunning after start: $started");
    if (started) {
      isTracking.value = true;
      print("TrackingController: Set isTracking to true");
      Get.snackbar(
        "Trip Started",
        "Background tracking active",
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
    } else {
      print("TrackingController: Warning: Service failed to start");
      Get.snackbar(
        "Error",
        "Failed to start tracking!",
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  Future<void> _stopService() async {
    print("TrackingController: _stopService called");
    final service = FlutterBackgroundService();

    final isRunning = await service.isRunning();
    print("TrackingController: Service isRunning before stop: $isRunning");
    if (!isRunning) {
      print("TrackingController: Service not running, showing snackbar");
      Get.snackbar("Not Running", "No trip to stop!");
      return;
    }

    print("TrackingController: Invoking stopService");
    service.invoke('stopService'); // Await the invoke
    print("TrackingController: stopService invoke completed");

    // Cancel notification immediately
    print("TrackingController: Canceling notification 999");
    final notif = FlutterLocalNotificationsPlugin();
    await notif.cancel(999);
    print("TrackingController: Notification 999 canceled");

    // Force wait until service is dead with prints
    print("TrackingController: Starting wait loop for service to stop");
    int attempts = 0;
    while (await service.isRunning() && attempts < 15) {
      print(
        "TrackingController: Wait attempt $attempts: Service still running",
      );
      await Future.delayed(const Duration(milliseconds: 400));
      attempts++;
    }
    final finalRunning = await service.isRunning();
    print(
      "TrackingController: Wait loop ended. Final isRunning: $finalRunning. Attempts: $attempts",
    );

    if (finalRunning) {
      print(
        "TrackingController: Warning: Service did not stop after 15 attempts",
      );
      Get.snackbar(
        "Warning",
        "Service may still be running in background!",
        backgroundColor: Colors.orange,
        colorText: Colors.white,
      );
    } else {
      print("TrackingController: Service confirmed stopped");
    }

    isTracking.value = false;
    totalDistance.value = 0.0;
    print(
      "TrackingController: Set isTracking to false and totalDistance to 0.0",
    );
  }

  Future<void> startTracking() async {
    print("TrackingController: startTracking called");
    if (isTracking.value) {
      Get.snackbar("Already Running", "Trip already started!");
      return;
    }

    bool hasPermission = await checkLocationPermission();
    if (!hasPermission) {
      return; // अगर परमिशन नहीं, तो आगे मत बढ़ो
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "User not authenticated");
      return;
    }
    //
    final date = DateFormat('yyyy-MM-dd').format(DateTime.now());
    final attendanceRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('attendance')
        .doc(date);
    final doc = await attendanceRef.get();
    final bool photoTaken = doc.exists && doc.data()?['start_image'] != null;

    if (photoTaken) {
      Get.snackbar(
        'Photo already taken',
        'Starting trip...',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await attendanceRef.update({'start_time': Timestamp.now()});
      currentAttendanceDate.value = date;
      await _startService();
    } else {
      Get.dialog(
        AlertDialog(
          title: const Text('Start Trip'),
          content: const Text('Please take a photo to start the trip.'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            TextButton(onPressed: () => Get.back(), child: const Text('OK')),
          ],
        ),
      );
    }
  }

  Future<void> stopTracking() async {
    print("TrackingController: stopTracking called");
    if (!isTracking.value) {
      Get.snackbar("Not Running", "No trip to stop!");
      return;
    }

    final user = FirebaseAuth.instance.currentUser;
    if (user == null) {
      Get.snackbar("Error", "User not authenticated");
      return;
    }

    final date = currentAttendanceDate.value;
    if (date.isEmpty) {
      Get.snackbar('Error', 'No active attendance record');
      return;
    }

    final attendanceRef = FirebaseFirestore.instance
        .collection('users')
        .doc(user.uid)
        .collection('attendance')
        .doc(date);
    final doc = await attendanceRef.get();
    final bool endPhotoTaken = doc.exists && doc.data()?['end_image'] != null;

    if (endPhotoTaken) {
      Get.snackbar(
        'End photo already taken',
        'Stopping trip...',
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );

      // Calculate earnings before stopping the service
      final double earnings = totalDistance.value * userKmRate.value;

      await attendanceRef.update({
        'end_time': Timestamp.now(),
        'total_distance': totalDistance.value,
        'earnings': earnings,
      });

      // Updated Expense Logic: Fetch current doc, update km_amount, recalculate total_amount
      final expenseDate = DateFormat('yyyy-MM-dd').format(DateTime.now());
      final docRef = FirebaseFirestore.instance
          .collection(
            'users',
          ) // Assuming 'total_expense' or 'total_expenses' – adjust if needed
          .doc(user.uid)
          .collection(
            'total_expense',
          ) // Change to 'total_expenses' if that's the exact name
          .doc(expenseDate);

      try {
        // Get current document to fetch existing values
        final expenseDoc = await docRef.get();
        double currentKm = 0.0;
        double currentLunch = 0.0;
        double currentExpense = 0.0;

        if (expenseDoc.exists) {
          final data = expenseDoc.data()!;
          currentKm = 10.0;
          // double.tryParse(data['km_amount']?.toString() ?? '0') ?? 0.0;
          currentLunch =
              double.tryParse(data['lunch_amount']?.toString() ?? '0') ?? 0.0;
          currentExpense =
              double.tryParse(data['expense_amount']?.toString() ?? '0') ?? 0.0;
          print(
            "TrackingController: Current expense values - km: $currentKm, lunch: $currentLunch, expense: $currentExpense",
          );
        } else {
          // If doc doesn't exist, create with defaults (lunch from user data if needed)
          currentLunch = double.tryParse(userLunchAmount.value) ?? 0.0;
          print(
            "TrackingController: New expense doc created with lunch: $currentLunch",
          );
        }

        // New km_amount = current + earnings (increment)
        final newKmAmount = currentKm + earnings;
        // Recalculate total_amount
        final newTotalAmount = newKmAmount + currentLunch + currentExpense;

        // Update doc with merge (to keep booleans, timestamps, date_key etc.)
        await docRef.set({
          'km_amount': newKmAmount,
          'total_amount': newTotalAmount,
          // Add date_key if not exists (for new docs)
          if (!expenseDoc.exists) 'date_key': expenseDate,
          if (!expenseDoc.exists) 'created_at': Timestamp.now(),
          if (!expenseDoc.exists) ...{
            // Defaults for new doc – adjust as per your schema
            'approval_paid': false,
            'bm_approval': false,
            'expense_amount': 0.0,
            'lunch_amount': currentLunch,
          },
        }, SetOptions(merge: true));

        print(
          "TrackingController: Updated km_amount to $newKmAmount, total_amount to $newTotalAmount",
        );
      } catch (e) {
        print("TrackingController: Error updating expense: $e");
        Get.snackbar(
          "Error",
          "Failed to update earnings: $e",
          backgroundColor: Colors.red,
        );
      }

      // Show earnings in snackbar
      // Get.snackbar(
      //   'Trip Ended',
      //   'Total Distance: ${totalDistance.value.toStringAsFixed(2)} km\nEarnings: ₹${earnings.toStringAsFixed(2)}\nNew Total: ₹${(earnings + double.tryParse(userLunchAmount.value) ?? 0.0)}', // Quick preview
      //   backgroundColor: Colors.green,
      //   colorText: Colors.white,
      //   duration: const Duration(seconds: 5),
      // );

      await _stopService();
      currentAttendanceDate.value = '';
    } else {
      Get.dialog(
        AlertDialog(
          title: const Text('Stop Trip'),
          content: const Text('Please take a photo to end the trip.'),
          actions: [
            TextButton(
              onPressed: () => Get.back(),
              child: const Text('Cancel'),
            ),
            TextButton(onPressed: () => Get.back(), child: const Text('OK')),
          ],
        ),
      );
    }
  }

  @override
  void onClose() {
    print("TrackingController: onClose called");
    _streamSubscription?.cancel();
    print("TrackingController: Stream subscription canceled");
    super.onClose();
  }
}
