// import 'package:engineer/view/widgets/bottom_bar.dart';
// import 'package:flutter/material.dart';
// import 'package:get/get_core/src/get_main.dart';
// import 'package:get/get_navigation/src/extension_navigation.dart';

// class LoginScreen extends StatelessWidget {
//   const LoginScreen({super.key});

//   @override
//   Widget build(BuildContext context) {
//     final screenHeight = MediaQuery.of(context).size.height;
//     final screenWidth = MediaQuery.of(context).size.width;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: SingleChildScrollView(
//         child: Column(
//           children: [
//             Container(
//               height: screenHeight * 0.1,
//               width: double.infinity,
//               color: const Color(0xFF0A1F5C),
//             ),
//             SizedBox(height: screenHeight * 0.05),

//             // Top Login Button
//             Container(
//               width: screenWidth * 0.6,
//               height: screenHeight * 0.07,
//               decoration: BoxDecoration(
//                 color: const Color(0xFF0A1F5C),
//                 borderRadius: BorderRadius.circular(40),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.black.withOpacity(0.2),
//                     offset: const Offset(3, 3),
//                     blurRadius: 5,
//                   ),
//                 ],
//               ),
//               alignment: Alignment.center,
//               child: const Text(
//                 'Login',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   shadows: [
//                     Shadow(
//                       color: Colors.black54,
//                       offset: Offset(1, 1),
//                       blurRadius: 2,
//                     ),
//                   ],
//                 ),
//               ),
//             ),

//             SizedBox(height: screenHeight * 0.07),

//             // Enter ID
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.12),
//               child: const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Enter ID",
//                   style: TextStyle(
//                     fontSize: 20,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.01),
//             Container(
//               margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.12),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFE6EDFF),
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade400,
//                     offset: const Offset(2, 3),
//                     blurRadius: 6,
//                   ),
//                 ],
//               ),
//               child: const TextField(
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 18,
//                   ),
//                 ),
//               ),
//             ),

//             SizedBox(height: screenHeight * 0.05),

//             // Enter Password
//             Padding(
//               padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.12),
//               child: const Align(
//                 alignment: Alignment.centerLeft,
//                 child: Text(
//                   "Enter Password",
//                   style: TextStyle(
//                     fontSize: 20,
//                     color: Colors.black,
//                     fontWeight: FontWeight.w500,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: screenHeight * 0.01),
//             Container(
//               margin: EdgeInsets.symmetric(horizontal: screenWidth * 0.12),
//               decoration: BoxDecoration(
//                 color: const Color(0xFFE6EDFF),
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.shade400,
//                     offset: const Offset(2, 3),
//                     blurRadius: 6,
//                   ),
//                 ],
//               ),
//               child: const TextField(
//                 obscureText: true,
//                 decoration: InputDecoration(
//                   border: InputBorder.none,
//                   contentPadding: EdgeInsets.symmetric(
//                     horizontal: 20,
//                     vertical: 18,
//                   ),
//                 ),
//               ),
//             ),

//             SizedBox(height: screenHeight * 0.08),

//             // Bottom Login >>
//             // ElevatedButton(
//             //   onPressed: () {
//             //     Get.off(() => Bottombar());
//             //   },
//             //   child: const Text(
//             //     'Login  >>',
//             //     style: TextStyle(
//             //       color: Colors.white,
//             //       fontSize: 28,
//             //       fontWeight: FontWeight.bold,
//             //       shadows: [
//             //         Shadow(
//             //           color: Colors.black54,
//             //           offset: Offset(1, 1),
//             //           blurRadius: 2,
//             //         )
//             //       ],
//             //     ),
//             //   ),
//             // ),
//             ElevatedButton(
//               onPressed: () {
//                 Get.offNamed("/bottom");
//               },
//               style: ElevatedButton.styleFrom(
//                 backgroundColor: const Color(0xFF0A1F5C),
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(40),
//                 ),
//                 elevation: 6, // gives the same soft shadow effect
//                 shadowColor: Colors.black.withOpacity(0.3),
//                 fixedSize: const Size(
//                   250,
//                   60,
//                 ), // adjust width/height as per your layout
//               ),
//               child: const Text(
//                 'Login  >>',
//                 style: TextStyle(
//                   color: Colors.white,
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   shadows: [
//                     Shadow(
//                       color: Colors.black54,
//                       offset: Offset(1, 1),
//                       blurRadius: 2,
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }

// screens/login_screen.dart
import 'package:engineer/controller/login_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialise controller (singleton)
    final LoginController ctrl = Get.put(LoginController());

    // Auto-check on screen build
    WidgetsBinding.instance.addPostFrameCallback((_) {
      ctrl.checkAuthAndRedirect();
    });

    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Obx(
        () => Stack(
          children: [
            // ---------- MAIN UI ----------
            if (!ctrl.isLoading.value)
              SingleChildScrollView(
                child: Column(
                  children: [
                    // Header
                    Container(
                      height: screenHeight * 0.1,
                      width: double.infinity,
                      color: const Color(0xFF0A1F5C),
                    ),
                    SizedBox(height: screenHeight * 0.05),

                    // Title button (just UI)
                    Container(
                      width: screenWidth * 0.6,
                      height: screenHeight * 0.07,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0A1F5C),
                        borderRadius: BorderRadius.circular(40),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            offset: const Offset(3, 3),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      alignment: Alignment.center,
                      child: const Text(
                        'Login',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.07),

                    // ---------- EMAIL ----------
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.12,
                      ),
                      child: const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Enter ID",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EDFF),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade400,
                            offset: const Offset(2, 3),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: ctrl.emailController,
                        keyboardType: TextInputType.emailAddress,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          hintText: 'email@example.com',
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.05),

                    // ---------- PASSWORD ----------
                    Padding(
                      padding: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.12,
                      ),
                      child: const Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          "Enter Password",
                          style: TextStyle(
                            fontSize: 20,
                            color: Colors.black,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.01),
                    Container(
                      margin: EdgeInsets.symmetric(
                        horizontal: screenWidth * 0.12,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE6EDFF),
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.shade400,
                            offset: const Offset(2, 3),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                      child: TextField(
                        controller: ctrl.passwordController,
                        obscureText: true,
                        decoration: const InputDecoration(
                          border: InputBorder.none,
                          contentPadding: EdgeInsets.symmetric(
                            horizontal: 20,
                            vertical: 18,
                          ),
                        ),
                      ),
                    ),

                    SizedBox(height: screenHeight * 0.08),

                    // ---------- LOGIN BUTTON ----------
                    ElevatedButton(
                      onPressed: ctrl.isLoading.value ? null : ctrl.login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF0A1F5C),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(40),
                        ),
                        elevation: 6,
                        shadowColor: Colors.black.withOpacity(0.3),
                        fixedSize: const Size(250, 60),
                      ),
                      child: const Text(
                        'Login  >>',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          shadows: [
                            Shadow(
                              color: Colors.black54,
                              offset: Offset(1, 1),
                              blurRadius: 2,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

            // ---------- FULL-SCREEN LOADER ----------
            if (ctrl.isLoading.value)
              Container(
                color: Colors.black.withOpacity(0.4),
                child: const Center(
                  child: CircularProgressIndicator(
                    valueColor: AlwaysStoppedAnimation<Color>(
                      Color(0xFF0A1F5C),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
