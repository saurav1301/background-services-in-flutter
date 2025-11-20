import 'package:engineer/controller/expense_controller.dart';
import 'package:engineer/services/bg_services.dart';
import 'package:engineer/view/screens/addexpense_screen.dart';
import 'package:engineer/view/screens/expense_screen.dart';
import 'package:engineer/view/screens/login_screen.dart';
import 'package:engineer/view/widgets/bottom_bar.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_navigation/get_navigation.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  Get.put(ExpensesController()).ensureTodayTotalsExists();
  ();
  await initializeService(); // ← SIRF YAHAN
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => const LoginScreen()),
        GetPage(name: '/bottom', page: () => const Bottombar()),
        GetPage(name: '/expense', page: () => const ExpensesScreen()),
        GetPage(name: '/addexpense', page: () => const AddExpensesScreen()),
      ],
    );
  }
}
