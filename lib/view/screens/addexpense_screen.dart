// import 'package:flutter/material.dart';

// class AddExpensesScreen extends StatefulWidget {
//   const AddExpensesScreen({Key? key}) : super(key: key);

//   @override
//   State<AddExpensesScreen> createState() => _AddExpensesScreenState();
// }

// class _AddExpensesScreenState extends State<AddExpensesScreen> {
//   final TextEditingController customerNameController = TextEditingController();
//   final TextEditingController purchaseItemController = TextEditingController();
//   final TextEditingController amountController = TextEditingController();
//   String selectedDate = 'Jun 10, 2024';

//   @override
//   void dispose() {
//     customerNameController.dispose();
//     purchaseItemController.dispose();
//     amountController.dispose();
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final width = size.width;
//     final height = size.height;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // Top Blue Header
//           Container(
//             width: width,
//             height: height * 0.1,
//             color: const Color(0xFF001F5C),
//           ),

//           // Main Content
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.06,
//                   vertical: height * 0.02,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Add Expenses Title
//                     Container(
//                       padding: EdgeInsets.symmetric(
//                         horizontal: width * 0.06,
//                         vertical: height * 0.015,
//                       ),
//                       decoration: BoxDecoration(
//                         color: const Color(0xFF001F5C),
//                         borderRadius: BorderRadius.circular(8),
//                         boxShadow: [
//                           BoxShadow(
//                             color: Colors.black.withOpacity(0.2),
//                             blurRadius: 4,
//                             offset: const Offset(0, 2),
//                           ),
//                         ],
//                       ),
//                       child: Text(
//                         'Add Expenses',
//                         style: TextStyle(
//                           color: Colors.white,
//                           fontSize: width * 0.055,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),

//                     SizedBox(height: height * 0.08),

//                     // Select Date and Customer Name Row
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Select Date
//                         Expanded(
//                           flex: 3,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Select  Date',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.002),
//                               Container(
//                                 height: height * 0.05,
//                                 width: width * 0.6,
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.04,
//                                   vertical: height * 0.008,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE8E8E8),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Text(
//                                   selectedDate,
//                                   style: TextStyle(
//                                     fontSize: width * 0.045,
//                                     fontWeight: FontWeight.w500,
//                                     color: const Color(0xFF2196F3),
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         SizedBox(width: width * 0.03),

//                         // Customer Name
//                         Expanded(
//                           flex: 4,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Customer Name',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.002),
//                               Container(
//                                 height: height * 0.05,
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.04,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE8E8E8),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: TextField(
//                                   controller: customerNameController,
//                                   decoration: const InputDecoration(
//                                     border: InputBorder.none,
//                                     isDense: true,
//                                     contentPadding: EdgeInsets.symmetric(
//                                       vertical: 12,
//                                     ),
//                                   ),
//                                   style: TextStyle(
//                                     fontSize: width * 0.045,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     SizedBox(height: height * 0.03),

//                     // Purchase Item and Amount Row
//                     Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         // Purchase Item
//                         Expanded(
//                           flex: 4,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Purchase Item',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.002),
//                               Container(
//                                 height: height * 0.05,
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.04,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE8E8E8),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: TextField(
//                                   controller: purchaseItemController,
//                                   decoration: const InputDecoration(
//                                     border: InputBorder.none,
//                                     isDense: true,
//                                     contentPadding: EdgeInsets.symmetric(
//                                       vertical: 12,
//                                     ),
//                                   ),
//                                   style: TextStyle(
//                                     fontSize: width * 0.045,
//                                     color: Colors.black87,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),

//                         SizedBox(width: width * 0.03),

//                         // Amount
//                         Expanded(
//                           flex: 3,
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'Amount',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   fontWeight: FontWeight.w500,
//                                   color: Colors.black,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.002),
//                               Container(
//                                 height: height * 0.05,
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.04,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFF4CAF50),
//                                   borderRadius: BorderRadius.circular(8),
//                                   boxShadow: [
//                                     BoxShadow(
//                                       color: Colors.black.withOpacity(0.1),
//                                       blurRadius: 4,
//                                       offset: const Offset(0, 2),
//                                     ),
//                                   ],
//                                 ),
//                                 child: Row(
//                                   children: [
//                                     Text(
//                                       '₹',
//                                       style: TextStyle(
//                                         fontSize: width * 0.05,
//                                         fontWeight: FontWeight.bold,
//                                         color: Colors.white,
//                                       ),
//                                     ),
//                                     SizedBox(width: width * 0.02),
//                                     Expanded(
//                                       child: TextField(
//                                         controller: amountController,
//                                         keyboardType: TextInputType.number,
//                                         decoration: const InputDecoration(
//                                           border: InputBorder.none,
//                                           isDense: true,
//                                           contentPadding: EdgeInsets.symmetric(
//                                             vertical: 12,
//                                           ),
//                                         ),
//                                         style: TextStyle(
//                                           fontSize: width * 0.045,
//                                           color: Colors.white,
//                                           fontWeight: FontWeight.w500,
//                                         ),
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     SizedBox(height: height * 0.06),

//                     // Save and Cancel Buttons
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         // Save Button
//                         Container(
//                           width: width * 0.25,
//                           height: height * 0.05,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFF2E7D32),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.2),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: () {
//                                 // Save action
//                               },
//                               borderRadius: BorderRadius.circular(8),
//                               child: Center(
//                                 child: Text(
//                                   'Save',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: width * 0.055,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),

//                         SizedBox(width: width * 0.06),

//                         // Cancel Button
//                         Container(
//                           width: width * 0.25,
//                           height: height * 0.05,
//                           decoration: BoxDecoration(
//                             color: const Color(0xFFD32F2F),
//                             borderRadius: BorderRadius.circular(8),
//                             boxShadow: [
//                               BoxShadow(
//                                 color: Colors.black.withOpacity(0.2),
//                                 blurRadius: 4,
//                                 offset: const Offset(0, 2),
//                               ),
//                             ],
//                           ),
//                           child: Material(
//                             color: Colors.transparent,
//                             child: InkWell(
//                               onTap: () {
//                                 // Cancel action
//                                 Navigator.pop(context);
//                               },
//                               borderRadius: BorderRadius.circular(8),
//                               child: Center(
//                                 child: Text(
//                                   'Cancel',
//                                   style: TextStyle(
//                                     color: Colors.white,
//                                     fontSize: width * 0.055,
//                                     fontWeight: FontWeight.w600,
//                                   ),
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
// }

// screens/add_expenses_screen.dart
import 'package:engineer/controller/add_expense_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExpensesScreen extends StatelessWidget {
  const AddExpensesScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(AddExpenseController());
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Top Blue Header
          Container(
            width: width,
            height: height * 0.1,
            color: const Color(0xFF001F5C),
          ),

          // Main Content
          Expanded(
            child: SingleChildScrollView(
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: width * 0.06,
                  vertical: height * 0.02,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Add Expenses Title
                    Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: width * 0.06,
                        vertical: height * 0.015,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF001F5C),
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Text(
                        'Add Expenses',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.055,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),

                    SizedBox(height: height * 0.08),

                    // Select Date and Customer Name Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Select Date
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Select  Date',
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: height * 0.002),
                              GestureDetector(
                                onTap: () => controller.pickDate(context),
                                child: Container(
                                  height: height * 0.05,
                                  width: width * 0.6,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: width * 0.04,
                                    vertical: height * 0.008,
                                  ),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFE8E8E8),
                                    borderRadius: BorderRadius.circular(8),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.1),
                                        blurRadius: 4,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Obx(
                                    () => Text(
                                      controller.selectedDate.value,
                                      style: TextStyle(
                                        fontSize: width * 0.045,
                                        fontWeight: FontWeight.w500,
                                        color: const Color(0xFF2196F3),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: width * 0.03),

                        // Customer Name
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Customer Name',
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: height * 0.002),
                              Container(
                                height: height * 0.05,
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.04,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8E8E8),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: controller.customerNameController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: width * 0.045,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.03),

                    // Purchase Item and Amount Row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Purchase Item
                        Expanded(
                          flex: 4,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Purchase Item',
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: height * 0.002),
                              Container(
                                height: height * 0.05,
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.04,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFE8E8E8),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: TextField(
                                  controller: controller.purchaseItemController,
                                  decoration: const InputDecoration(
                                    border: InputBorder.none,
                                    isDense: true,
                                    contentPadding: EdgeInsets.symmetric(
                                      vertical: 12,
                                    ),
                                  ),
                                  style: TextStyle(
                                    fontSize: width * 0.045,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),

                        SizedBox(width: width * 0.03),

                        // Amount
                        Expanded(
                          flex: 3,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Amount',
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.black,
                                ),
                              ),
                              SizedBox(height: height * 0.002),
                              Container(
                                height: height * 0.05,
                                padding: EdgeInsets.symmetric(
                                  horizontal: width * 0.04,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF4CAF50),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Row(
                                  children: [
                                    Text(
                                      '₹',
                                      style: TextStyle(
                                        fontSize: width * 0.05,
                                        fontWeight: FontWeight.bold,
                                        color: Colors.white,
                                      ),
                                    ),
                                    SizedBox(width: width * 0.02),
                                    Expanded(
                                      child: TextField(
                                        controller: controller.amountController,
                                        keyboardType: TextInputType.number,
                                        decoration: const InputDecoration(
                                          border: InputBorder.none,
                                          isDense: true,
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 12,
                                          ),
                                        ),
                                        style: TextStyle(
                                          fontSize: width * 0.045,
                                          color: Colors.white,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: height * 0.06),

                    // Save and Cancel Buttons
                    // Row(
                    //   mainAxisAlignment: MainAxisAlignment.center,
                    //   children: [
                    //     // Save Button
                    //     Container(
                    //       width: width * 0.25,
                    //       height: height * 0.05,
                    //       decoration: BoxDecoration(
                    //         color: const Color(0xFF2E7D32),
                    //         borderRadius: BorderRadius.circular(8),
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.2),
                    //             blurRadius: 4,
                    //             offset: const Offset(0, 2),
                    //           ),
                    //         ],
                    //       ),
                    //       child: Material(
                    //         color: Colors.transparent,
                    //         child: InkWell(
                    //           onTap: controller.saveExpense,
                    //           borderRadius: BorderRadius.circular(8),
                    //           child: Center(
                    //             child: Text(
                    //               'Save',
                    //               style: TextStyle(
                    //                 color: Colors.white,
                    //                 fontSize: width * 0.055,
                    //                 fontWeight: FontWeight.w600,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ),

                    //     SizedBox(width: width * 0.06),

                    //     // Cancel Button
                    //     Container(
                    //       width: width * 0.25,
                    //       height: height * 0.05,
                    //       decoration: BoxDecoration(
                    //         color: const Color(0xFFD32F2F),
                    //         borderRadius: BorderRadius.circular(8),
                    //         boxShadow: [
                    //           BoxShadow(
                    //             color: Colors.black.withOpacity(0.2),
                    //             blurRadius: 4,
                    //             offset: const Offset(0, 2),
                    //           ),
                    //         ],
                    //       ),
                    //       child: Material(
                    //         color: Colors.transparent,
                    //         child: InkWell(
                    //           onTap: () {
                    //             Get.back();
                    //           },
                    //           borderRadius: BorderRadius.circular(8),
                    //           child: Center(
                    //             child: Text(
                    //               'Cancel',
                    //               style: TextStyle(
                    //                 color: Colors.white,
                    //                 fontSize: width * 0.055,
                    //                 fontWeight: FontWeight.w600,
                    //               ),
                    //             ),
                    //           ),
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    Obx(() {
                      final controller = Get.find<AddExpenseController>();
                      final bool saving = controller.isSaving.value;

                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          // Save Button (with loader)
                          Container(
                            width: width * 0.25,
                            height: height * 0.05,
                            decoration: BoxDecoration(
                              color: saving
                                  ? Colors.grey
                                  : const Color(0xFF2E7D32),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: saving ? null : controller.saveExpense,
                                borderRadius: BorderRadius.circular(8),
                                child: Center(
                                  child: saving
                                      ? SizedBox(
                                          width: 20,
                                          height: 20,
                                          child: CircularProgressIndicator(
                                            color: Colors.white,
                                            strokeWidth: 2,
                                          ),
                                        )
                                      : Text(
                                          'Save',
                                          style: TextStyle(
                                            color: Colors.white,
                                            fontSize: width * 0.055,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: width * 0.06),

                          // Cancel Button (disabled during save)
                          Container(
                            width: width * 0.25,
                            height: height * 0.05,
                            decoration: BoxDecoration(
                              color: saving
                                  ? Colors.grey
                                  : const Color(0xFFD32F2F),
                              borderRadius: BorderRadius.circular(8),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.2),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                ),
                              ],
                            ),
                            child: Material(
                              color: Colors.transparent,
                              child: InkWell(
                                onTap: saving ? null : () => Get.back(),
                                borderRadius: BorderRadius.circular(8),
                                child: Center(
                                  child: Text(
                                    'Cancel',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: width * 0.055,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
