import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controller/tracking_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TrackingController trackingController = Get.put(TrackingController());

  @override
  void initState() {
    super.initState();
    print("HomeScreen: initState called");
    // initializeService(); // ← Keep commented if called elsewhere, e.g., in main.dart
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;
    final height = size.height;

    return WillPopScope(
      onWillPop: () async {
        bool? shouldExit = await showDialog(
          context: context,
          builder: (context) => AlertDialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: const Text(
              'Are you sure?',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            content: const Text(
              'Do you really want to go back?',
              style: TextStyle(color: Colors.black87),
            ),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(false); // ❌ Don’t go back
                },
                child: const Text('No', style: TextStyle(color: Colors.red)),
              ),
              TextButton(
                onPressed: () {
                  Navigator.of(context).pop(true); // ✅ Allow back
                },
                child: const Text('Yes', style: TextStyle(color: Colors.green)),
              ),
            ],
          ),
        );
        return shouldExit ?? false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: RefreshIndicator(
          onRefresh: () async {
            print("HomeScreen: RefreshIndicator pulled");
          },
          child: Column(
            children: [
              Container(
                width: width,
                height: height * 0.1,
                color: const Color(0xFF001F5C),
              ),
              Expanded(
                child: SingleChildScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: width * 0.05,
                      vertical: height * 0.03,
                    ),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            _buildCameraButton(
                              width: width,
                              height: height,
                              color: const Color(0xFF2D8A4E),
                              label: 'Start Camera',
                              isStart: true,
                              onTap: () => trackingController.takeStartPhoto(),
                            ),
                            _buildCameraButton(
                              width: width,
                              height: height,
                              color: const Color(0xFFB33939),
                              label: 'End Camera',
                              isStart: false,
                              onTap: () => trackingController.takeEndPhoto(),
                            ),
                          ],
                        ),

                        SizedBox(height: height * 0.04),
                        // SizedBox(height: height * 0.04),
                        // Date and Time Row
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 30),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Date',
                                      style: TextStyle(
                                        fontSize: width * 0.045,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: height * 0.01),
                                    Container(
                                      height: height * 0.05,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: width * 0.05,
                                        vertical: height * 0.008,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8E8E8),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Obx(
                                        () => Text(
                                          trackingController.currentDate.value,
                                          style: TextStyle(
                                            fontSize: width * 0.040,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xFF2196F3),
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
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Time',
                                      style: TextStyle(
                                        fontSize: width * 0.045,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black,
                                      ),
                                    ),
                                    SizedBox(height: height * 0.01),
                                    Container(
                                      height: height * 0.05,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: width * 0.04,
                                        vertical: height * 0.008,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFE8E8E8),
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Obx(
                                        () => Text(
                                          trackingController.currentTime.value,
                                          style: TextStyle(
                                            fontSize: width * 0.040,
                                            fontWeight: FontWeight.w500,
                                            color: const Color(0xFF2196F3),
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: height * 0.04),

                        // TRIP START
                        Obx(
                          () => _buildActionButton(
                            width: width,
                            height: height,
                            label: trackingController.isTracking.value
                                ? 'Trip Running...'
                                : 'Trip Start',
                            color: trackingController.isTracking.value
                                ? Colors.grey
                                : const Color(0xFF001F5C),
                            onTap: trackingController.isTracking.value
                                ? null
                                : () => trackingController.startTracking(),
                          ),
                        ),

                        SizedBox(height: height * 0.02),

                        // TRIP STOP
                        Obx(
                          () => _buildActionButton(
                            width: width,
                            height: height,
                            label: 'Trip Stop',
                            color: trackingController.isTracking.value
                                ? const Color(0xFFB33939)
                                : Colors.grey,
                            onTap: trackingController.isTracking.value
                                ? () => trackingController.stopTracking()
                                : null,
                          ),
                        ),

                        SizedBox(height: height * 0.02),

                        ElevatedButton(
                          onPressed: () => Get.toNamed('/addexpense'),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF001F5C),
                            minimumSize: Size(width * 0.75, height * 0.07),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                          child: Text(
                            'Add Expenses',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: width * 0.05,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),

                        SizedBox(height: height * 0.03),

                        // LIVE DISTANCE
                        Obx(() {
                          final distanceKm =
                              trackingController.totalDistance.value / 1000;
                          final amount =
                              distanceKm * trackingController.userKmRate.value;
                          print(
                            "HomeScreen: Obx updating - Distance: $distanceKm km, Amount: ₹${amount.toStringAsFixed(0)}",
                          );
                          return Row(
                            children: [
                              Expanded(
                                child: Container(
                                  height: height * 0.11,
                                  padding: EdgeInsets.all(width * 0.04),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFF5A942),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Column(
                                    children: [
                                      Text(
                                        '${distanceKm.toStringAsFixed(2)} Km',
                                        style: TextStyle(
                                          fontSize: width * 0.055,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      Text(
                                        '₹ ${amount.toStringAsFixed(0)}',
                                        style: TextStyle(
                                          fontSize: width * 0.05,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              SizedBox(width: width * 0.03),
                              Expanded(
                                child: Container(
                                  height: height * 0.11,
                                  padding: EdgeInsets.all(width * 0.04),
                                  decoration: BoxDecoration(
                                    color: const Color(0xFF87CEEB),
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Center(
                                    child: Text(
                                      '₹ ${trackingController.userLunchAmount.value}',
                                      style: TextStyle(
                                        fontSize: width * 0.055,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          );
                        }),

                        SizedBox(height: height * 0.015),

                        Row(
                          children: [
                            Expanded(
                              child: Center(
                                child: Text(
                                  'KM',
                                  style: TextStyle(
                                    fontSize: width * 0.05,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                            SizedBox(width: width * 0.03),
                            Expanded(
                              child: Center(
                                child: Text(
                                  'Lunch',
                                  style: TextStyle(
                                    fontSize: width * 0.05,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ],
                        ),

                        SizedBox(height: height * 0.02),
                      ],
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

  Widget _buildCameraButton({
    required double width,
    required double height,
    required Color color,
    required String label,
    required bool isStart,
    required VoidCallback onTap,
  }) {
    print("HomeScreen: Building camera button: $label");
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            width: width * 0.2,
            height: width * 0.2,
            decoration: BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.1),
                  blurRadius: 8,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomPaint(painter: CameraShutterPainter(color: color)),
            ),
          ),
          SizedBox(height: height * 0.01),
          Text(
            label,
            style: TextStyle(
              fontSize: width * 0.04,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required double width,
    required double height,
    required String label,
    required Color color,
    required VoidCallback? onTap,
  }) {
    print(
      "HomeScreen: Building action button: $label, onTap: ${onTap != null}",
    );
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width * 0.75,
        height: height * 0.07,
        decoration: BoxDecoration(
          color: onTap == null ? Colors.grey : color,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: width * 0.055,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}

class CameraShutterPainter extends CustomPainter {
  final Color color;
  CameraShutterPainter({required this.color});
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2;
    final innerRadius = radius * 0.3;
    for (int i = 0; i < 6; i++) {
      final path = Path();
      final startAngle = (i * 60) * (3.14159 / 180);
      final sweepAngle = 50 * (3.14159 / 180);
      path.moveTo(center.dx, center.dy);
      path.arcTo(
        Rect.fromCircle(center: center, radius: radius),
        startAngle,
        sweepAngle,
        false,
      );
      path.lineTo(center.dx, center.dy);
      canvas.drawPath(path, paint);
    }
    canvas.drawCircle(center, innerRadius, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
