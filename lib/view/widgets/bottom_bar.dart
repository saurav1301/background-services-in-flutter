import 'package:engineer/view/screens/TR_history_screen.dart';
import 'package:engineer/view/screens/attendance_record_screen.dart';
import 'package:engineer/view/screens/expense_screen.dart';
import 'package:engineer/view/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import '../../controller/bottom_nav_controller.dart';
// import 'adspage.dart';

class Bottombar extends StatelessWidget {
  const Bottombar({super.key});

  @override
  Widget build(BuildContext context) {
    final BottomNavController controller = Get.put(BottomNavController());

    // List of pages to navigate
    final List<Widget> pages = [
      const HomeScreen(),
      const ExpensesScreen(),
      const TRHistoryScreen(),
      const AttendanceRecordScreen(),
      // const ProfilePage(),
    ];

    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) {
        if (didPop) return;
        if (controller.history.length > 1) {
          controller.history.removeLast();
          controller.selectedIndex.value = controller.history.last;
        } else {
          SystemNavigator.pop();
        }
      },
      child: Scaffold(
        body: Obx(() => pages[controller.selectedIndex.value]),
        bottomNavigationBar: Container(
          height: 80,
          decoration: BoxDecoration(
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                spreadRadius: 0,
                blurRadius: 10,
                offset: const Offset(0, -2),
              ),
            ],
          ),
          child: Obx(
            () => BottomNavigationBar(
              currentIndex: controller.selectedIndex.value,
              onTap: controller.changeTab,
              type: BottomNavigationBarType.fixed,
              backgroundColor: Colors.transparent,
              selectedItemColor: Colors.blue,
              unselectedItemColor: Colors.black54,
              showUnselectedLabels: true,
              elevation: 0,
              selectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w600,
                fontSize: 12,
                fontFamily: 'Roboto', // Use a custom font (optional)
              ),
              unselectedLabelStyle: const TextStyle(
                fontWeight: FontWeight.w400,
                fontSize: 12,
                fontFamily: 'Roboto',
              ),
              selectedIconTheme: const IconThemeData(
                size: 28, // Larger selected icon
                color: const Color(0xFF001F5C),
              ),
              unselectedIconTheme: const IconThemeData(
                size: 23, // Slightly smaller unselected icon
                color: Colors.black54,
              ),
              items: [
                BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.credit_card),
                  activeIcon: Icon(
                    Icons.credit_card,
                  ), // Can use a different icon if desired
                  label: 'Expense',
                ),
                BottomNavigationBarItem(
                  icon: Icon(Icons.receipt_long),
                  activeIcon: Icon(Icons.receipt_long),
                  label: 'TR History',
                ),
                const BottomNavigationBarItem(
                  icon: Icon(Icons.people),
                  activeIcon: Icon(Icons.people),
                  label: 'Attendance',
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
