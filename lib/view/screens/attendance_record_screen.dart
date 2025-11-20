// import 'package:flutter/material.dart';

// class AttendanceRecordScreen extends StatelessWidget {
//   const AttendanceRecordScreen({Key? key}) : super(key: key);

//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final height = size.height;
//     final width = size.width;

//     return Scaffold(
//       backgroundColor: Colors.white,
//       body: Column(
//         children: [
//           // Navy blue header
//           Container(
//             width: width,
//             height: height * 0.1,
//             decoration: const BoxDecoration(color: Color(0xFF0D2B5C)),
//           ),

//           // Content
//           Expanded(
//             child: SingleChildScrollView(
//               child: Padding(
//                 padding: EdgeInsets.symmetric(
//                   horizontal: width * 0.06,
//                   vertical: height * 0.03,
//                 ),
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     // Title
//                     Text(
//                       'Attendance  Record',
//                       style: TextStyle(
//                         fontSize: width * 0.08,
//                         fontWeight: FontWeight.w600,
//                         color: Colors.black,
//                       ),
//                     ),

//                     SizedBox(height: height * 0.03),

//                     // Date row
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'From Date',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.01),
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.05,
//                                   vertical: height * 0.015,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE8E8E8),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   'Jun 10,  2024',
//                                   style: TextStyle(
//                                     fontSize: width * 0.045,
//                                     color: const Color(0xFF007AFF),
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                         SizedBox(width: width * 0.05),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text(
//                                 'From To',
//                                 style: TextStyle(
//                                   fontSize: width * 0.045,
//                                   color: Colors.black,
//                                   fontWeight: FontWeight.w500,
//                                 ),
//                               ),
//                               SizedBox(height: height * 0.01),
//                               Container(
//                                 padding: EdgeInsets.symmetric(
//                                   horizontal: width * 0.05,
//                                   vertical: height * 0.015,
//                                 ),
//                                 decoration: BoxDecoration(
//                                   color: const Color(0xFFE8E8E8),
//                                   borderRadius: BorderRadius.circular(8),
//                                 ),
//                                 child: Text(
//                                   'Jun 10,  2024',
//                                   style: TextStyle(
//                                     fontSize: width * 0.045,
//                                     color: const Color(0xFF007AFF),
//                                     fontWeight: FontWeight.w500,
//                                   ),
//                                 ),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),

//                     SizedBox(height: height * 0.03),

//                     // Total days row
//                     Row(
//                       children: [
//                         Expanded(
//                           child: Text(
//                             'Total Present days -  3',
//                             style: TextStyle(
//                               fontSize: width * 0.04,
//                               color: Colors.black,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                         Expanded(
//                           child: Text(
//                             'Total Absent days -  3',
//                             style: TextStyle(
//                               fontSize: width * 0.040,
//                               color: Colors.black,
//                               fontWeight: FontWeight.w500,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),

//                     SizedBox(height: height * 0.02),

//                     // Attendance entries
//                     _buildAttendanceEntry(
//                       width: width,
//                       height: height,
//                       date: 'Jun 10,  2024',
//                       startTime: '12:00 PM',
//                       endTime: '12:00 AM',
//                       isLate: false,
//                     ),

//                     _buildAttendanceEntry(
//                       width: width,
//                       height: height,
//                       date: 'Jun 10,  2024',
//                       startTime: '12:00 PM',
//                       endTime: '12:00 AM',
//                       isLate: true,
//                     ),

//                     _buildAttendanceEntry(
//                       width: width,
//                       height: height,
//                       date: 'Jun 10,  2024',
//                       startTime: '12:00 PM',
//                       endTime: '12:00 AM',
//                       isLate: false,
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

//   Widget _buildAttendanceEntry({
//     required double width,
//     required double height,
//     required String date,
//     required String startTime,
//     required String endTime,
//     required bool isLate,
//   }) {
//     return Column(
//       children: [
//         Container(width: width, height: 1, color: Colors.black),

//         SizedBox(height: height * 0.02),

//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             Text(
//               date,
//               style: TextStyle(
//                 fontSize: width * 0.048,
//                 color: const Color(0xFF007AFF),
//                 fontWeight: FontWeight.w500,
//               ),
//             ),
//             if (isLate)
//               Text(
//                 'Late Mark',
//                 style: TextStyle(
//                   fontSize: width * 0.048,
//                   color: const Color(0xFFE84855),
//                   fontWeight: FontWeight.w600,
//                 ),
//               ),
//           ],
//         ),

//         SizedBox(height: height * 0.02),

//         Row(
//           children: [
//             Expanded(
//               child: Column(
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.symmetric(vertical: height * 0.02),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFF4CAF50),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Center(
//                       child: Text(
//                         startTime,
//                         style: TextStyle(
//                           fontSize: width * 0.05,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: height * 0.01),
//                   Text(
//                     'Start time',
//                     style: TextStyle(
//                       fontSize: width * 0.045,
//                       color: Colors.black,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//             SizedBox(width: width * 0.05),
//             Expanded(
//               child: Column(
//                 children: [
//                   Container(
//                     width: double.infinity,
//                     padding: EdgeInsets.symmetric(vertical: height * 0.02),
//                     decoration: BoxDecoration(
//                       color: const Color(0xFFE57373),
//                       borderRadius: BorderRadius.circular(8),
//                     ),
//                     child: Center(
//                       child: Text(
//                         endTime,
//                         style: TextStyle(
//                           fontSize: width * 0.05,
//                           color: Colors.black,
//                           fontWeight: FontWeight.w600,
//                         ),
//                       ),
//                     ),
//                   ),
//                   SizedBox(height: height * 0.01),
//                   Text(
//                     'End time',
//                     style: TextStyle(
//                       fontSize: width * 0.045,
//                       color: Colors.black,
//                       fontWeight: FontWeight.w500,
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),

//         SizedBox(height: height * 0.025),
//       ],
//     );
//   }
// }

// screens/attendance_record_screen.dart
import 'package:engineer/controller/attendance_recorde_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AttendanceRecordScreen extends StatelessWidget {
  const AttendanceRecordScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final ctrl = Get.put(AttendanceRecordController());
    final size = MediaQuery.of(context).size;
    final height = size.height;
    final width = size.width;

    return RefreshIndicator(
      onRefresh: () async {
        ctrl.listenToAttendance();
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Column(
          children: [
            // Navy blue header
            Container(
              width: width,
              height: height * 0.1,
              decoration: const BoxDecoration(color: Color(0xFF0D2B5C)),
            ),

            // Content
            Expanded(
              child: SingleChildScrollView(
                physics: AlwaysScrollableScrollPhysics(),
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.06,
                    vertical: height * 0.03,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Title
                      Text(
                        'Attendance Record',
                        style: TextStyle(
                          fontSize: width * 0.08,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),

                      SizedBox(height: height * 0.03),

                      // Date Filters
                      Row(
                        children: [
                          Expanded(
                            child: _buildDateField(
                              label: 'From Date',
                              value: ctrl.fromDateStr,
                              onTap: () => ctrl.pickFromDate(context),
                              width: width,
                              height: height,
                            ),
                          ),
                          SizedBox(width: width * 0.05),
                          Expanded(
                            child: _buildDateField(
                              label: 'To Date',
                              value: ctrl.toDateStr,
                              onTap: () => ctrl.pickToDate(context),
                              width: width,
                              height: height,
                            ),
                          ),
                        ],
                      ),

                      SizedBox(height: height * 0.03),

                      // Total Present / Absent
                      Obx(
                        () => Row(
                          children: [
                            Expanded(
                              child: Text(
                                'Total Present days - ${ctrl.presentDays}',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                'Total Absent days - ${ctrl.absentDays}',
                                style: TextStyle(
                                  fontSize: width * 0.04,
                                  color: Colors.black,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),

                      SizedBox(height: height * 0.02),

                      // Loading
                      Obx(
                        () => ctrl.isLoading.value
                            ? const Center(child: CircularProgressIndicator())
                            : const SizedBox(),
                      ),

                      // Attendance List
                      Obx(
                        () => Column(
                          children: ctrl.attendanceList.map((entry) {
                            return _buildAttendanceEntry(
                              width: width,
                              height: height,
                              date: ctrl.formatDate(entry['date']),
                              startTime: ctrl.formatTime(entry['startTime']),
                              endTime: ctrl.formatTime(entry['endTime']),
                              isLate: entry['isLate'],
                            );
                          }).toList(),
                        ),
                      ),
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

  Widget _buildDateField({
    required String label,
    required String value,
    required VoidCallback onTap,
    required double width,
    required double height,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: width * 0.045,
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: height * 0.01),
        GestureDetector(
          onTap: onTap,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: width * 0.05,
              vertical: height * 0.015,
            ),
            decoration: BoxDecoration(
              color: const Color(0xFFE8E8E8),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              value,
              style: TextStyle(
                fontSize: width * 0.045,
                color: const Color(0xFF007AFF),
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildAttendanceEntry({
    required double width,
    required double height,
    required String date,
    required String startTime,
    required String endTime,
    required bool isLate,
  }) {
    return Column(
      children: [
        Container(width: width, height: 1, color: Colors.black),
        SizedBox(height: height * 0.02),

        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              date,
              style: TextStyle(
                fontSize: width * 0.048,
                color: const Color(0xFF007AFF),
                fontWeight: FontWeight.w500,
              ),
            ),
            if (isLate)
              Text(
                'Late Mark',
                style: TextStyle(
                  fontSize: width * 0.048,
                  color: const Color(0xFFE84855),
                  fontWeight: FontWeight.w600,
                ),
              ),
          ],
        ),

        SizedBox(height: height * 0.02),

        Row(
          children: [
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: const Color(0xFF4CAF50),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        startTime,
                        style: TextStyle(
                          fontSize: width * 0.05,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Text(
                    'Start time',
                    style: TextStyle(
                      fontSize: width * 0.045,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(width: width * 0.05),
            Expanded(
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(vertical: height * 0.02),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE57373),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text(
                        endTime,
                        style: TextStyle(
                          fontSize: width * 0.05,
                          color: Colors.white,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: height * 0.01),
                  Text(
                    'End time',
                    style: TextStyle(
                      fontSize: width * 0.045,
                      color: Colors.black,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),

        SizedBox(height: height * 0.025),
      ],
    );
  }
}
