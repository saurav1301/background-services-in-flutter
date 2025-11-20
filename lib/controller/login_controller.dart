// // controller/login_controller.dart
// import 'package:firebase_auth/firebase_auth.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';

// class LoginController extends GetxController {
//   // ---------- Controllers ----------
//   final emailController = TextEditingController();
//   final passwordController = TextEditingController();

//   // ---------- Observable ----------
//   var isLoading = false.obs;

//   @override
//   void onClose() {
//     emailController.dispose();
//     passwordController.dispose();
//     super.onClose();
//   }

//   // ---------------------------------------------------------
//   // 1. Check if a user is already signed-in (auto-login)
//   // ---------------------------------------------------------
//   Future<void> checkAuthAndRedirect() async {
//     isLoading.value = true;
//     try {
//       final user = FirebaseAuth.instance.currentUser;
//       if (user != null) {
//         // already logged-in → go to home
//         Get.offAllNamed('/bottom');
//         return;
//       }
//     } finally {
//       isLoading.value = false;
//     }
//   }

//   // ---------------------------------------------------------
//   // 2. Perform login
//   // ---------------------------------------------------------
//   Future<void> login() async {
//     final email = emailController.text.trim();
//     final password = passwordController.text;

//     if (email.isEmpty || password.isEmpty) {
//       Get.snackbar(
//         'Error',
//         'Please fill both fields',
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//       return;
//     }

//     isLoading.value = true;
//     try {
//       await FirebaseAuth.instance.signInWithEmailAndPassword(
//         email: email,
//         password: password,
//       );

//       Get.offAllNamed('/bottom'); // success → home
//     } on FirebaseAuthException catch (e) {
//       String msg;
//       if (e.code == 'user-not-found' || e.code == 'wrong-password') {
//         msg = 'Invalid email or password';
//       } else if (e.code == 'invalid-email') {
//         msg = 'Invalid email format';
//       } else {
//         msg = e.message ?? 'Login failed';
//       }
//       Get.snackbar(
//         'Login Failed',
//         msg,
//         backgroundColor: Colors.redAccent,
//         colorText: Colors.white,
//       );
//     } finally {
//       isLoading.value = false;
//     }
//   }
// }

// controller/login_controller.dart
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginController extends GetxController {
  // ---------- Controllers ----------
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // ---------- Observable ----------
  var isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // ---------------------------------------------------------
  // 1. Check if a user is already signed-in (auto-login)
  // ---------------------------------------------------------
  Future<void> checkAuthAndRedirect() async {
    isLoading.value = true;
    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user != null) {
        final allowed = await _checkUserRole(user.uid);
        if (allowed) {
          Get.offAllNamed('/bottom');
        } else {
          await FirebaseAuth.instance.signOut();
          Get.snackbar(
            'Access Denied',
            'You are not assigned the "Site Engineer" role.',
            backgroundColor: Colors.redAccent,
            colorText: Colors.white,
            duration: const Duration(seconds: 4),
          );
        }
      }
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------------------------------------------------
  // 2. Perform login + role check
  // ---------------------------------------------------------
  Future<void> login() async {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar(
        'Error',
        'Please fill both fields',
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
      return;
    }

    isLoading.value = true;
    try {
      // 1. Sign in with Firebase Auth
      final credential = await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: email,
        password: password,
      );

      final uid = credential.user?.uid;
      if (uid == null) throw Exception('User not found');

      // 2. Check role in Firestore
      final allowed = await _checkUserRole(uid);
      if (allowed) {
        Get.offAllNamed('/bottom'); // Success → Home
      } else {
        // Deny access + log out
        await FirebaseAuth.instance.signOut();
        Get.snackbar(
          'Access Denied',
          'You are not assigned the "Site Engineer" role.',
          backgroundColor: Colors.redAccent,
          colorText: Colors.white,
          duration: const Duration(seconds: 4),
          mainButton: TextButton(
            onPressed: () => Get.back(),
            child: const Text('OK', style: TextStyle(color: Colors.white)),
          ),
        );
      }
    } on FirebaseAuthException catch (e) {
      String msg;
      if (e.code == 'user-not-found' || e.code == 'wrong-password') {
        msg = 'Invalid email password';
      } else if (e.code == 'invalid-email') {
        msg = 'Invalid email format';
      } else {
        msg = e.message ?? 'Login failed';
      }
      Get.snackbar(
        'Login Failed',
        msg,
        backgroundColor: Colors.redAccent,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar('Error', 'Something went wrong');
    } finally {
      isLoading.value = false;
    }
  }

  // ---------------------------------------------------------
  // Helper: Check role from Firestore
  // ---------------------------------------------------------
  Future<bool> _checkUserRole(String uid) async {
    try {
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(uid)
          .get();

      if (!doc.exists) return false;

      final role = doc.get('role')?.toString().trim();
      return role == 'Site Engineer';
    } catch (e) {
      print('Role check error: $e');
      return false;
    }
  }
}
