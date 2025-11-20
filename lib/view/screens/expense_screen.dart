import 'package:engineer/controller/expense_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';

class ExpensesScreen extends StatefulWidget {
  const ExpensesScreen({Key? key}) : super(key: key);

  @override
  State<ExpensesScreen> createState() => _ExpensesScreenState();
}

class _ExpensesScreenState extends State<ExpensesScreen> {
  bool showCustomerDetails = false;
  bool checkBox1 = false;
  bool checkBox2 = false;
  final ctrl = Get.put(ExpensesController());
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

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return RefreshIndicator(
      onRefresh: () async {
        ctrl.listenToTotals();
        ctrl.listenToCustomerExpenses();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // ── Top Blue Header ───────────────────────────────────────
            Container(
              width: width,
              height: height * 0.1,
              color: const Color(0xFF001F5C),
            ),

            // ── Main Scrollable Content ───────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.05,
                    vertical: height * 0.02,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Expenses Title ───────────────────────────────────
                      Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: width * 0.1,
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
                          'Expenses',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: width * 0.055,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.03),

                      // ── Date ─────────────────────────────────────────────
                      Obx(
                        () => Text(
                          _formatDisplayDate(ctrl.selectedDateKey.value),
                          style: TextStyle(
                            fontSize: width * 0.055,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF2196F3),
                          ),
                        ),
                      ),

                      SizedBox(height: height * 0.02),

                      // ── Info Cards Row ───────────────────────────────────
                      Row(
                        children: [
                          // KM Card
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                horizontal: width * 0.03,
                                vertical: height * 0.015,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF5A942),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Column(
                                children: [
                                  Text(
                                    '${ctrl.km.value.toStringAsFixed(0)} Km',
                                    style: TextStyle(
                                      fontSize: width * 0.035,
                                      fontWeight: FontWeight.w600,
                                      color: Colors.black,
                                    ),
                                  ),
                                  Text(
                                    '₹ ${ctrl.km.value.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          SizedBox(width: width * 0.03),

                          // Expenses Card (tap to toggle details)
                          Expanded(
                            child: GestureDetector(
                              onTap: () => setState(
                                () =>
                                    showCustomerDetails = !showCustomerDetails,
                              ),
                              child: Container(
                                padding: EdgeInsets.symmetric(
                                  vertical: height * 0.025,
                                ),
                                decoration: BoxDecoration(
                                  color: const Color(0xFFB8B8A0),
                                  borderRadius: BorderRadius.circular(8),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.1),
                                      blurRadius: 4,
                                      offset: const Offset(0, 2),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: Text(
                                    '₹ ${ctrl.expense.value.toStringAsFixed(2)}',
                                    style: TextStyle(
                                      fontSize: width * 0.03,
                                      fontWeight: FontWeight.bold,
                                      color: Colors.black,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: width * 0.03),

                          // Lunch Card
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: height * 0.025,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFF87CEEB),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 4,
                                    offset: const Offset(0, 2),
                                  ),
                                ],
                              ),
                              child: Center(
                                child: Text(
                                  '₹ ${ctrl.lunch.value.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: width * 0.03,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(width: width * 0.02),

                          // Equals Sign
                          Text(
                            '=',
                            style: TextStyle(
                              fontSize: width * 0.06,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),

                          SizedBox(width: width * 0.02),

                          // Amount Card
                          Expanded(
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                vertical: height * 0.025,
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
                              child: Center(
                                child: Text(
                                  '₹ ${ctrl.total.value.toStringAsFixed(2)}',
                                  style: TextStyle(
                                    fontSize: width * 0.03,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.015),

                      // ── Labels Row ───────────────────────────────────────
                      Row(
                        children: [
                          Expanded(
                            child: Center(
                              child: Text(
                                'KM',
                                style: TextStyle(
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.08),
                          Expanded(
                            child: Center(
                              child: Text(
                                'Expenses',
                                style: TextStyle(
                                  fontSize: width * 0.033,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.03),
                          Expanded(
                            child: Center(
                              child: Text(
                                'lunch',
                                style: TextStyle(
                                  fontSize: width * 0.035,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                          SizedBox(width: width * 0.01),
                          const Expanded(child: SizedBox()),
                          Expanded(
                            child: Center(
                              child: Text(
                                'Amount',
                                style: TextStyle(
                                  fontSize: width * 0.03,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.03),

                      // ── Checkboxes (shown only when details are hidden) ──
                      if (!showCustomerDetails)
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Obx(
                              () => Checkbox(
                                value: ctrl.bmApproval.value,
                                onChanged: null, // read-only for now
                              ),
                            ),
                            const Text(
                              'BM approval',
                              style: TextStyle(color: Colors.grey),
                            ),
                            SizedBox(width: width * 0.1),
                            Obx(
                              () => Checkbox(
                                value: ctrl.approvalPaid.value,
                                onChanged: null,
                              ),
                            ),
                            const Text(
                              'Approval Paid',
                              style: TextStyle(color: Colors.grey),
                            ),
                          ],
                        ),
                      // ── Customer Details (shown only when tapped) ───────
                      if (showCustomerDetails) ...[
                        // SizedBox(height: height * 0.01),
                        Padding(
                          padding: EdgeInsets.all(width * 0.04),
                          child: Obx(() {
                            if (ctrl.customerExpenses.isEmpty) {
                              return Center(
                                child: Text(
                                  'No expenses for this date',
                                  style: TextStyle(
                                    fontSize: width * 0.04,
                                    color: Colors.grey,
                                  ),
                                ),
                              );
                            }

                            return ListView.separated(
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemCount: ctrl.customerExpenses.length,
                              separatorBuilder: (_, __) =>
                                  Divider(height: height * 0.03),
                              itemBuilder: (context, index) {
                                final exp = ctrl.customerExpenses[index];
                                final customerName =
                                    exp['customer_name'] ?? 'N/A';
                                final purchaseItem =
                                    exp['purchase_item'] ?? 'N/A';
                                final amount =
                                    (exp['amount'] as num?)?.toDouble() ?? 0.0;
                                final date = exp['date'] ?? 'N/A';

                                return Padding(
                                  padding: EdgeInsets.symmetric(
                                    vertical: height * 0.01,
                                  ), // space between cards

                                  child: Container(
                                    padding: EdgeInsets.all(width * 0.04),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.25),
                                          spreadRadius: 1,
                                          blurRadius: 6,
                                          offset: const Offset(2, 3),
                                        ),
                                      ],
                                    ),
                                    child: Column(
                                      children: [
                                        // Customer Name + Description
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Customer Name',
                                                    style: TextStyle(
                                                      fontSize: width * 0.045,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: height * 0.005,
                                                  ),
                                                  Container(
                                                    height: height * 0.05,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal:
                                                              width * 0.04,
                                                          vertical:
                                                              height * 0.008,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFE8E8E8,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withOpacity(0.1),
                                                          blurRadius: 4,
                                                          offset: const Offset(
                                                            0,
                                                            2,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Text(
                                                        customerName,
                                                        style: TextStyle(
                                                          fontSize:
                                                              width * 0.04,
                                                          color: Colors.black87,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: width * 0.05),
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Description',
                                                    style: TextStyle(
                                                      fontSize: width * 0.045,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: height * 0.005,
                                                  ),
                                                  Container(
                                                    height: height * 0.05,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal:
                                                              width * 0.04,
                                                          vertical:
                                                              height * 0.008,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFE8E8E8,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withOpacity(0.1),
                                                          blurRadius: 4,
                                                          offset: const Offset(
                                                            0,
                                                            2,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Align(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      child: Text(
                                                        purchaseItem,
                                                        style: TextStyle(
                                                          fontSize:
                                                              width * 0.04,
                                                          color: Colors.black87,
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

                                        // Amount + Date
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    'Amount',
                                                    style: TextStyle(
                                                      fontSize: width * 0.045,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                      color: Colors.black,
                                                    ),
                                                  ),
                                                  SizedBox(
                                                    height: height * 0.005,
                                                  ),
                                                  Container(
                                                    height: height * 0.05,
                                                    padding:
                                                        EdgeInsets.symmetric(
                                                          horizontal:
                                                              width * 0.04,
                                                          vertical:
                                                              height * 0.008,
                                                        ),
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFF4CAF50,
                                                      ),
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            8,
                                                          ),
                                                      boxShadow: [
                                                        BoxShadow(
                                                          color: Colors.black
                                                              .withOpacity(0.1),
                                                          blurRadius: 4,
                                                          offset: const Offset(
                                                            0,
                                                            2,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                    child: Center(
                                                      child: Text(
                                                        '₹ ${amount.toStringAsFixed(2)}',
                                                        style: TextStyle(
                                                          fontSize:
                                                              width * 0.045,
                                                          fontWeight:
                                                              FontWeight.bold,
                                                          color: Colors.white,
                                                        ),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            SizedBox(width: width * 0.05),
                                            Expanded(
                                              child: Align(
                                                alignment:
                                                    Alignment.centerRight,
                                                child: Padding(
                                                  padding: EdgeInsets.only(
                                                    top: height * 0.05,
                                                  ),
                                                  child: Text(
                                                    date,
                                                    style: TextStyle(
                                                      fontSize: width * 0.055,
                                                      fontWeight:
                                                          FontWeight.w500,
                                                      color: const Color(
                                                        0xFF2196F3,
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              },
                            );
                          }),
                        ),
                        SizedBox(height: height * 0.02),
                      ],
                    ],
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
