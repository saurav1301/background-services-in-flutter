// // // import 'dart:async';
// // // import 'package:flutter_background_service/flutter_background_service.dart';
// // // import 'package:geolocator/geolocator.dart';
// // // import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// // // import 'dart:ui';
// // //
// // // Future<void> initializeService() async {
// // //   final service = FlutterBackgroundService();
// // //
// // //   const AndroidNotificationChannel channel = AndroidNotificationChannel(
// // //     "worker_tracker_channel",
// // //     "Trip Tracking",
// // //     description: "Tracks distance during trip",
// // //     importance: Importance.low,
// // //   );
// // //
// // //   final notifPlugin = FlutterLocalNotificationsPlugin();
// // //   await notifPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
// // //
// // //   await service.configure(
// // //     androidConfiguration: AndroidConfiguration(
// // //       onStart: onStart,
// // //       isForegroundMode: true,
// // //       autoStart: false,
// // //       notificationChannelId: "worker_tracker_channel",
// // //       initialNotificationTitle: "Trip Active",
// // //       initialNotificationContent: "Distance: 0.00 km",
// // //       foregroundServiceNotificationId: 999,
// // //     ),
// // //     iosConfiguration: IosConfiguration(),
// // //   );
// // // }
// // //
// // // @pragma('vm:entry-point')
// // // void onStart(ServiceInstance service) async {
// // //   DartPluginRegistrant.ensureInitialized();
// // //
// // //   double totalDistance = 0.0;
// // //   Position? lastPosition;
// // //
// // //   service.on('stopService').listen((_) {
// // //     service.stopSelf();
// // //   });
// // //
// // //   final stream = Geolocator.getPositionStream(
// // //     locationSettings: const LocationSettings(
// // //       accuracy: LocationAccuracy.high,
// // //       distanceFilter: 5,
// // //     ),
// // //   );
// // //
// // //   stream.listen((Position position) {
// // //     if (lastPosition != null) {
// // //       final distance = Geolocator.distanceBetween(
// // //         lastPosition!.latitude,
// // //         lastPosition!.longitude,
// // //         position.latitude,
// // //         position.longitude,
// // //       );
// // //       totalDistance += distance;
// // //     }
// // //     lastPosition = position;
// // //
// // //     service.invoke('update', {'distance': totalDistance});
// // //     _updateNotification(service, totalDistance);
// // //   });
// // // }
// // //
// // // Future<void> _updateNotification(ServiceInstance service, double distance) async {
// // //   if (service is! AndroidServiceInstance) return;
// // //
// // //   final notif = FlutterLocalNotificationsPlugin();
// // //   await notif.initialize(const InitializationSettings());
// // //
// // //   await notif.show(
// // //     999,
// // //     "Trip Active",
// // //     "Distance: ${(distance / 1000).toStringAsFixed(2)} km",
// // //     const NotificationDetails(
// // //       android: AndroidNotificationDetails(
// // //         "worker_tracker_channel",
// // //         "Trip Tracking",
// // //         ongoing: true,
// // //         priority: Priority.low,
// // //         importance: Importance.low,
// // //       ),
// // //     ),
// // //   );
// // // }
// //
// //
// //
// //
// // import 'dart:async';
// // import 'package:flutter_background_service/flutter_background_service.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// // import 'dart:ui';
// //
// // Future<void> initializeService() async {
// //   final service = FlutterBackgroundService();
// //
// //   const AndroidNotificationChannel channel = AndroidNotificationChannel(
// //     "worker_tracker_channel",
// //     "Trip Tracking",
// //     description: "Tracks distance during trip",
// //     importance: Importance.low,
// //   );
// //
// //   final notifPlugin = FlutterLocalNotificationsPlugin();
// //   await notifPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
// //
// //   // Cancel any old notification
// //   await notifPlugin.cancel(999);
// //
// //   await service.configure(
// //     androidConfiguration: AndroidConfiguration(
// //       onStart: onStart,
// //       isForegroundMode: true,
// //       autoStart: false,
// //       autoStartOnBoot: false,
// //       notificationChannelId: "worker_tracker_channel",
// //       initialNotificationTitle: "Trip Active",
// //       initialNotificationContent: "Distance: 0.00 km",
// //       foregroundServiceNotificationId: 999,
// //     ),
// //     iosConfiguration: IosConfiguration(),
// //   );
// // }
// //
// // @pragma('vm:entry-point')
// // void onStart(ServiceInstance service) async {
// //   DartPluginRegistrant.ensureInitialized();
// //
// //   double totalDistance = 0.0;
// //   Position? lastPosition;
// //
// //   // STOP LISTENER
// //   service.on('stopService').listen((_) async {
// //     print("STOP SERVICE RECEIVED");
// //
// //     final notif = FlutterLocalNotificationsPlugin();
// //     await notif.initialize(const InitializationSettings(
// //       android: AndroidInitializationSettings('@mipmap/ic_launcher'),
// //     ));
// //     await notif.cancel(999);
// //
// //     service.stopSelf();
// //     print("stopSelf() CALLED");
// //
// //     // YEHI ZAROORI — STREAM KO BAND KARO
// //     return; // ← Listener band
// //   });
// //
// //   final stream = Geolocator.getPositionStream(
// //     locationSettings: const LocationSettings(
// //       accuracy: LocationAccuracy.high,
// //       distanceFilter: 5,
// //     ),
// //   );
// //
// //   stream.listen((Position position) {
// //     if (lastPosition != null) {
// //       final distance = Geolocator.distanceBetween(
// //         lastPosition!.latitude,
// //         lastPosition!.longitude,
// //         position.latitude,
// //         position.longitude,
// //       );
// //       totalDistance += distance;
// //     }
// //     lastPosition = position;
// //
// //     service.invoke('update', {'distance': totalDistance});
// //     _updateNotification(service, totalDistance);
// //   });
// // }
// //
// // Future<void> _updateNotification(ServiceInstance service, double distance) async {
// //   if (service is! AndroidServiceInstance) return;
// //
// //   final notif = FlutterLocalNotificationsPlugin();
// //   // await notif.initialize(const InitializationSettings());
// //   // const AndroidInitializationSettings androidSettings =
// //   // AndroidInitializationSettings('ic_bg_service_small');
// //   // const InitializationSettings initSettings =
// //   // InitializationSettings(android: androidSettings);
// //   // await notif.initialize(initSettings);
// // // ANDROID SETTINGS DAALO — YEHI THA BUG!
// //   await notif.initialize(const InitializationSettings(
// //     android: AndroidInitializationSettings('ic_bg_service_small'),
// //   ));
// //   await notif.show(
// //     999,
// //     "Trip Active",
// //     "Distance: ${(distance / 1000).toStringAsFixed(2)} km",
// //     const NotificationDetails(
// //       android: AndroidNotificationDetails(
// //         "worker_tracker_channel",
// //         "Trip Tracking",
// //         ongoing: true,
// //         priority: Priority.low,
// //         importance: Importance.low,
// //       ),
// //     ),
// //   );
// // }

// //
// // import 'dart:async';
// // import 'package:flutter_background_service/flutter_background_service.dart';
// // import 'package:geolocator/geolocator.dart';
// // import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// // import 'dart:ui';
// //
// // Future<void> initializeService() async {
// //   final service = FlutterBackgroundService();
// //
// //   const AndroidNotificationChannel channel = AndroidNotificationChannel(
// //     "worker_tracker_channel",
// //     "Trip Tracking",
// //     description: "Tracks distance during trip",
// //     importance: Importance.low,
// //   );
// //
// //   final notifPlugin = FlutterLocalNotificationsPlugin();
// //   await notifPlugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.createNotificationChannel(channel);
// //   await notifPlugin.cancel(999);
// //
// //   await service.configure(
// //     androidConfiguration: AndroidConfiguration(
// //       onStart: onStart,
// //       isForegroundMode: true,
// //       autoStart: false,
// //       autoStartOnBoot: false,
// //       notificationChannelId: "worker_tracker_channel",
// //       initialNotificationTitle: "Trip Active",
// //       initialNotificationContent: "Distance: 0.00 km",
// //       foregroundServiceNotificationId: 999,
// //     ),
// //     iosConfiguration: IosConfiguration(),
// //   );
// // }
// //
// // @pragma('vm:entry-point')
// // void onStart(ServiceInstance service) async {
// //   DartPluginRegistrant.ensureInitialized();
// //
// //   double totalDistance = 0.0;
// //   Position? lastPosition;
// //
// //   service.on('stopService').listen((_) async {
// //     print("STOP SERVICE RECEIVED");
// //
// //     final notif = FlutterLocalNotificationsPlugin();
// //     await notif.initialize(const InitializationSettings(
// //       android: AndroidInitializationSettings('@mipmap/ic_launcher'),
// //     ));
// //     await notif.cancel(999);
// //
// //     service.stopSelf();
// //     print("SERVICE STOPPED");
// //     return; // ← Stream band
// //   });
// //
// //   final stream = Geolocator.getPositionStream(
// //     locationSettings: const LocationSettings(
// //       accuracy: LocationAccuracy.high,
// //       distanceFilter: 5,
// //     ),
// //   );
// //
// //   stream.listen((Position position) {
// //     if (lastPosition != null) {
// //       final distance = Geolocator.distanceBetween(
// //         lastPosition!.latitude,
// //         lastPosition!.longitude,
// //         position.latitude,
// //         position.longitude,
// //       );
// //       totalDistance += distance;
// //     }
// //     lastPosition = position;
// //
// //     service.invoke('update', {'distance': totalDistance});
// //     _updateNotification(service, totalDistance);
// //   });
// // }
// //
// // Future<void> _updateNotification(ServiceInstance service, double distance) async {
// //   if (service is! AndroidServiceInstance) return;
// //
// //   final notif = FlutterLocalNotificationsPlugin();
// //   await notif.initialize(const InitializationSettings(
// //     android: AndroidInitializationSettings('@mipmap/ic_launcher'),
// //   ));
// //
// //   await notif.show(
// //     999,
// //     "Trip Active",
// //     "Distance: ${(distance / 1000).toStringAsFixed(2)} km",
// //     const NotificationDetails(
// //       android: AndroidNotificationDetails(
// //         "worker_tracker_channel",
// //         "Trip Tracking",
// //         ongoing: true,
// //         priority: Priority.low,
// //         importance: Importance.low,
// //       ),
// //     ),
// //   );
// // }

// // new code

// import 'dart:async';
// import 'package:flutter_background_service/flutter_background_service.dart';
// import 'package:geolocator/geolocator.dart';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'dart:ui';

// Future<void> initializeService() async {
//   print("BackgroundService: initializeService called");
//   final service = FlutterBackgroundService();

//   const AndroidNotificationChannel channel = AndroidNotificationChannel(
//     "worker_tracker_channel",
//     "Trip Tracking",
//     description: "Tracks distance during trip",
//     importance: Importance.low,
//   );

//   final notifPlugin = FlutterLocalNotificationsPlugin();
//   await notifPlugin
//       .resolvePlatformSpecificImplementation<
//         AndroidFlutterLocalNotificationsPlugin
//       >()
//       ?.createNotificationChannel(channel);
//   await notifPlugin.cancel(999);
//   print(
//     "BackgroundService: Notification channel created and notification 999 canceled",
//   );

//   await service.configure(
//     androidConfiguration: AndroidConfiguration(
//       onStart: onStart,
//       isForegroundMode: true,
//       autoStart: false,
//       autoStartOnBoot: false,
//       notificationChannelId: "worker_tracker_channel",
//       initialNotificationTitle: "Trip Active",
//       initialNotificationContent: "Distance: 0.00 km",
//       foregroundServiceNotificationId: 999,
//     ),
//     iosConfiguration: IosConfiguration(),
//   );
//   print("BackgroundService: Service configured");
// }

// @pragma('vm:entry-point')
// void onStart(ServiceInstance service) async {
//   print("BackgroundService: onStart called");
//   DartPluginRegistrant.ensureInitialized();

//   double totalDistance = 0.0;
//   Position? lastPosition;

//   // Set up stop listener FIRST to ensure it catches invokes quickly
//   print("BackgroundService: Setting up stopService listener");
//   service.on('stopService').listen((event) async {
//     print("BackgroundService: STOP SERVICE RECEIVED - event: $event");

//     // Cancel notification in service context
//     final notif = FlutterLocalNotificationsPlugin();
//     await notif.initialize(
//       const InitializationSettings(
//         android: AndroidInitializationSettings('@mipmap/ic_launcher'),
//       ),
//     );
//     await notif.cancel(999);
//     print("BackgroundService: Notification 999 canceled in service");

//     // Stop the service
//     print("BackgroundService: Calling service.stopSelf()");
//     service.stopSelf();
//     print(
//       "BackgroundService: service.stopSelf() called - SERVICE SHOULD STOP NOW",
//     );
//   });

//   // Initialize notification for updates
//   final notif = FlutterLocalNotificationsPlugin();
//   await notif.initialize(
//     const InitializationSettings(
//       android: AndroidInitializationSettings('@mipmap/ic_launcher'),
//     ),
//   );
//   print("BackgroundService: Notification plugin initialized in service");

//   // Initial notification
//   await _updateNotification(service, totalDistance);
//   print("BackgroundService: Initial notification updated");

//   print("BackgroundService: Starting position stream");
//   final stream = Geolocator.getPositionStream(
//     locationSettings: const LocationSettings(
//       accuracy: LocationAccuracy.high,
//       distanceFilter: 5,
//     ),
//   );

//   await for (final Position position in stream) {
//     print(
//       "BackgroundService: New position received: lat=${position.latitude}, lng=${position.longitude}",
//     );
//     if (lastPosition != null) {
//       final distance = Geolocator.distanceBetween(
//         lastPosition!.latitude,
//         lastPosition!.longitude,
//         position.latitude,
//         position.longitude,
//       );
//       totalDistance += distance;
//       print(
//         "BackgroundService: Distance increment: $distance meters. Total: $totalDistance meters",
//       );
//     }
//     lastPosition = position;

//     // Invoke update to controller
//     print("BackgroundService: Invoking update with distance: $totalDistance");
//     service.invoke('update', {'distance': totalDistance});

//     // Update notification
//     await _updateNotification(service, totalDistance);
//   }
// }

// Future<void> _updateNotification(
//   ServiceInstance service,
//   double distance,
// ) async {
//   print(
//     "BackgroundService: Updating notification with distance: ${(distance / 1000).toStringAsFixed(2)} km",
//   );
//   if (service is! AndroidServiceInstance) {
//     print(
//       "BackgroundService: Not AndroidServiceInstance, skipping notification update",
//     );
//     return;
//   }

//   final notif = FlutterLocalNotificationsPlugin();

//   await notif.show(
//     999,
//     "Trip Active",
//     "Distance: ${(distance / 1000).toStringAsFixed(2)} km",
//     const NotificationDetails(
//       android: AndroidNotificationDetails(
//         "worker_tracker_channel",
//         "Trip Tracking",
//         ongoing: true,
//         priority: Priority.low,
//         importance: Importance.low,
//       ),
//     ),
//   );
//   print("BackgroundService: Notification updated successfully");
// }

import 'dart:async';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'dart:ui';

Future<void> initializeService() async {
  print("BackgroundService: initializeService called");
  final service = FlutterBackgroundService();

  const AndroidNotificationChannel channel = AndroidNotificationChannel(
    "worker_tracker_channel",
    "Trip Tracking",
    description: "Tracks distance during trip",
    importance: Importance.low,
  );

  final notifPlugin = FlutterLocalNotificationsPlugin();
  await notifPlugin
      .resolvePlatformSpecificImplementation<
        AndroidFlutterLocalNotificationsPlugin
      >()
      ?.createNotificationChannel(channel);
  await notifPlugin.cancel(999);
  print(
    "BackgroundService: Notification channel created and notification 999 canceled",
  );

  await service.configure(
    androidConfiguration: AndroidConfiguration(
      onStart: onStart,
      isForegroundMode: true,
      autoStart: false,
      autoStartOnBoot: false,
      notificationChannelId: "worker_tracker_channel",
      initialNotificationTitle: "Trip Active",
      initialNotificationContent: "Distance: 0.00 km",
      foregroundServiceNotificationId: 999,
    ),
    iosConfiguration: IosConfiguration(),
  );
  print("BackgroundService: Service configured");
}

@pragma('vm:entry-point')
void onStart(ServiceInstance service) async {
  print("BackgroundService: onStart called");
  DartPluginRegistrant.ensureInitialized();

  double totalDistance = 0.0;
  Position? lastPosition;

  // Set up stop listener FIRST to ensure it catches invokes quickly
  print("BackgroundService: Setting up stopService listener");
  service.on('stopService').listen((event) async {
    print("BackgroundService: STOP SERVICE RECEIVED - event: $event");

    // Cancel notification in service context
    final notif = FlutterLocalNotificationsPlugin();
    await notif.initialize(
      const InitializationSettings(
        android: AndroidInitializationSettings('@mipmap/ic_launcher'),
      ),
    );
    await notif.cancel(999);
    print("BackgroundService: Notification 999 canceled in service");

    // Stop the service
    print("BackgroundService: Calling service.stopSelf()");
    service.stopSelf();
    print(
      "BackgroundService: service.stopSelf() called - SERVICE SHOULD STOP NOW",
    );
  });

  // Initialize notification for updates
  final notif = FlutterLocalNotificationsPlugin();
  await notif.initialize(
    const InitializationSettings(
      android: AndroidInitializationSettings('@mipmap/ic_launcher'),
    ),
  );
  print("BackgroundService: Notification plugin initialized in service");

  // Initial notification
  await _updateNotification(service, totalDistance);
  print("BackgroundService: Initial notification updated");

  print("BackgroundService: Starting position stream");
  final stream = Geolocator.getPositionStream(
    locationSettings: const LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 10,
    ),
  );

  await for (final Position position in stream) {
    print(
      "BackgroundService: New position received: lat=${position.latitude}, lng=${position.longitude}",
    );
    if (lastPosition != null) {
      final distance = Geolocator.distanceBetween(
        lastPosition!.latitude,
        lastPosition!.longitude,
        position.latitude,
        position.longitude,
      );
      if (distance > 15) {
        // Ignore small GPS noise
        totalDistance += distance;
      }
      // totalDistance += distance;
      print(
        "BackgroundService: Distance increment: $distance meters. Total: $totalDistance meters",
      );
    }
    lastPosition = position;

    // Invoke update to controller
    print("BackgroundService: Invoking update with distance: $totalDistance");
    service.invoke('update', {'distance': totalDistance});

    // Update notification
    await _updateNotification(service, totalDistance);
  }
}

Future<void> _updateNotification(
  ServiceInstance service,
  double distance,
) async {
  print(
    "BackgroundService: Updating notification with distance: ${(distance / 1000).toStringAsFixed(2)} km",
  );
  if (service is! AndroidServiceInstance) {
    print(
      "BackgroundService: Not AndroidServiceInstance, skipping notification update",
    );
    return;
  }

  final notif = FlutterLocalNotificationsPlugin();

  await notif.show(
    999,
    "Trip Active",
    "Distance: ${(distance / 1000).toStringAsFixed(2)} km",
    const NotificationDetails(
      android: AndroidNotificationDetails(
        "worker_tracker_channel",
        "Trip Tracking",
        ongoing: true,
        priority: Priority.low,
        importance: Importance.low,
      ),
    ),
  );
  print("BackgroundService: Notification updated successfully");
}
