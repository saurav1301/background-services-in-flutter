// import 'package:flutter/material.dart';

// class TRHistoryScreen extends StatefulWidget {
//   const TRHistoryScreen({Key? key}) : super(key: key);

//   @override
//   State<TRHistoryScreen> createState() => _TRHistoryScreenState();
// }

// class _TRHistoryScreenState extends State<TRHistoryScreen> {
//   bool bmApproval = false;
//   bool approvalPaid = false;

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final width = size.width;
//     final height = size.height;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       appBar: PreferredSize(
//         preferredSize: Size.fromHeight(height * 0.07),
//         child: AppBar(
//           backgroundColor: const Color(0xFF001F5C),
//           elevation: 0,
//           centerTitle: true,
//         ),
//       ),
//       body: Padding(
//         padding: EdgeInsets.symmetric(
//           horizontal: width * 0.06,
//           vertical: height * 0.03,
//         ),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.start,
//           children: [
//             Text(
//               'TR History',
//               style: TextStyle(
//                 color: const Color.fromARGB(255, 0, 0, 0),
//                 fontSize: 22,
//                 fontWeight: FontWeight.bold,
//               ),
//             ),
//             SizedBox(height: height * 0.05),
//             // From Date & To Date
//             Row(
//               children: [
//                 // From Date
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'From Date',
//                         style: TextStyle(
//                           fontSize: width * 0.045,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       SizedBox(height: height * 0.01),
//                       Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: width * 0.05,
//                           vertical: height * 0.015,
//                         ),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE8E8E8),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(color: Colors.grey.shade300),
//                         ),
//                         child: Text(
//                           'Jun 10, 2024',
//                           style: TextStyle(
//                             fontSize: width * 0.045,
//                             color: const Color(0xFF2196F3),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(width: width * 0.06),
//                 // To Date
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         'From To',
//                         style: TextStyle(
//                           fontSize: width * 0.045,
//                           fontWeight: FontWeight.w500,
//                           color: Colors.black87,
//                         ),
//                       ),
//                       SizedBox(height: height * 0.01),
//                       Container(
//                         padding: EdgeInsets.symmetric(
//                           horizontal: width * 0.05,
//                           vertical: height * 0.015,
//                         ),
//                         decoration: BoxDecoration(
//                           color: const Color(0xFFE8E8E8),
//                           borderRadius: BorderRadius.circular(8),
//                           border: Border.all(
//                             color: Colors.grey.shade300,
//                             width: 1, // optional
//                           ),
//                         ),

//                         child: Text(
//                           'Jun 10, 2024',
//                           style: TextStyle(
//                             fontSize: width * 0.045,
//                             color: const Color(0xFF2196F3),
//                             fontWeight: FontWeight.w500,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             SizedBox(height: height * 0.03),

//             // Divider
//             Divider(color: Colors.grey.shade400, thickness: 1),

//             SizedBox(height: height * 0.03),

//             // Date + Total Amount + Checkboxes
//             Row(
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 // Date
//                 Text(
//                   'Jun 10, 2024',
//                   style: TextStyle(
//                     fontSize: width * 0.045,
//                     fontWeight: FontWeight.w500,
//                     color: const Color(0xFF2196F3),
//                   ),
//                 ),

//                 SizedBox(width: width * 0.04),

//                 // Rupee Button
//                 Container(
//                   padding: EdgeInsets.symmetric(
//                     horizontal: width * 0.05,
//                     vertical: height * 0.008,
//                   ),
//                   decoration: BoxDecoration(
//                     color: const Color(0xFF4CAF50),
//                     borderRadius: BorderRadius.circular(8),
//                   ),
//                   child: Text(
//                     '₹____',
//                     style: TextStyle(
//                       fontSize: width * 0.06,
//                       fontWeight: FontWeight.bold,
//                       color: Colors.white,
//                     ),
//                   ),
//                 ),

//                 SizedBox(width: width * 0.04),

//                 // Checkboxes Column
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           SizedBox(
//                             width: 24,
//                             height: 24,
//                             child: Checkbox(
//                               value: bmApproval,
//                               onChanged: null,
//                               materialTapTargetSize:
//                                   MaterialTapTargetSize.shrinkWrap,
//                               visualDensity: VisualDensity.compact,
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             'BM approval',
//                             style: TextStyle(
//                               fontSize: width * 0.03,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: height * 0.005),
//                       Row(
//                         children: [
//                           SizedBox(
//                             width: 24,
//                             height: 24,
//                             child: Checkbox(
//                               value: approvalPaid,
//                               onChanged: null,
//                               materialTapTargetSize:
//                                   MaterialTapTargetSize.shrinkWrap,
//                               visualDensity: VisualDensity.compact,
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Text(
//                             'Approval Paid',
//                             style: TextStyle(
//                               fontSize: width * 0.03,
//                               color: Colors.grey,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),

//             SizedBox(height: height * 0.02),

//             // Total Amount Label
//             Center(
//               child: Text(
//                 'Total Amount',
//                 style: TextStyle(
//                   fontSize: width * 0.04,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//               ),
//             ),

//             // Extra space to match image layout
//             const Spacer(),
//           ],
//         ),
//       ),
//     );
//   }
// }

// screens/tr_history_screen.dart
import 'package:engineer/controller/tr_history_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TRHistoryScreen extends StatelessWidget {
  const TRHistoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(TRHistoryController());
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return RefreshIndicator(
      onRefresh: () => ctrl.loadFilteredData(), // ← Pull-to-refresh
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: PreferredSize(
          preferredSize: Size.fromHeight(height * 0.07),
          child: AppBar(
            backgroundColor: const Color(0xFF001F5C),
            elevation: 0,
            centerTitle: true,
            title: Text(
              'TR History',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            horizontal: width * 0.06,
            vertical: height * 0.03,
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // From & To Date Pickers
              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'From Date',
                          style: TextStyle(
                            fontSize: width * 0.045,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        GestureDetector(
                          onTap: () => ctrl.pickFromDate(context),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.05,
                              vertical: height * 0.015,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Obx(
                              () => Text(
                                ctrl.fromDateStr,
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  color: const Color(0xFF2196F3),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: width * 0.06),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'To Date',
                          style: TextStyle(
                            fontSize: width * 0.045,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: height * 0.01),
                        GestureDetector(
                          onTap: () => ctrl.pickToDate(context),
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.05,
                              vertical: height * 0.015,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFFE8E8E8),
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            child: Obx(
                              () => Text(
                                ctrl.toDateStr,
                                style: TextStyle(
                                  fontSize: width * 0.045,
                                  color: const Color(0xFF2196F3),
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              SizedBox(height: height * 0.03),
              Divider(color: Colors.grey.shade400, thickness: 1),
              SizedBox(height: height * 0.03),

              // List of Daily Totals
              Expanded(
                child: Obx(() {
                  if (ctrl.isLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (ctrl.totalExpenses.isEmpty) {
                    return const Center(
                      child: Text(
                        'No records found',
                        style: TextStyle(fontSize: 16, color: Colors.grey),
                      ),
                    );
                  }

                  return ListView.separated(
                    itemCount: ctrl.totalExpenses.length,
                    separatorBuilder: (_, __) =>
                        SizedBox(height: height * 0.02),
                    itemBuilder: (context, index) {
                      final item = ctrl.totalExpenses[index];
                      final date = item['date_key'] as String;
                      final amount = item['total_amount'] as double;
                      final bm = item['bm_approval'] as bool;
                      final paid = item['approval_paid'] as bool;

                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Date
                          Text(
                            _formatDisplayDate(date),
                            style: TextStyle(
                              fontSize: width * 0.035,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF2196F3),
                            ),
                          ),
                          SizedBox(width: width * 0.04),

                          // Amount
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: width * 0.05,
                              vertical: height * 0.008,
                            ),
                            decoration: BoxDecoration(
                              color: const Color(0xFF4CAF50),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Text(
                              '₹ ${amount.toStringAsFixed(2)}',
                              style: TextStyle(
                                fontSize: width * 0.04,
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.04),

                          // Checkboxes
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Checkbox(
                                        value: bm,
                                        onChanged: null,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'BM approval',
                                      style: TextStyle(
                                        fontSize: width * 0.03,
                                        color: bm ? Colors.green : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                                SizedBox(height: height * 0.005),
                                Row(
                                  children: [
                                    SizedBox(
                                      width: 24,
                                      height: 24,
                                      child: Checkbox(
                                        value: paid,
                                        onChanged: null,
                                        visualDensity: VisualDensity.compact,
                                      ),
                                    ),
                                    SizedBox(width: 4),
                                    Text(
                                      'Approval Paid',
                                      style: TextStyle(
                                        fontSize: width * 0.03,
                                        color: paid
                                            ? Colors.green
                                            : Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  );
                }),
              ),

              // Grand Total
              Container(
                padding: EdgeInsets.symmetric(vertical: height * 0.015),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Center(
                  child: Obx(
                    () => Text(
                      'Total Amount: ₹ ${ctrl.grandTotal.toStringAsFixed(2)}',
                      style: TextStyle(
                        fontSize: width * 0.045,
                        fontWeight: FontWeight.bold,
                        color: Colors.black87,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  String _formatDisplayDate(String key) {
    final parts = key.split('-');
    final year = parts[0];
    final month = int.parse(parts[1]);
    final day = int.parse(parts[2]);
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
    return '${months[month - 1]} $day, $year';
  }
}
