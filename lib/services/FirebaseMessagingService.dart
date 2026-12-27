import 'package:firebase_messaging/firebase_messaging.dart';
import 'NotificationService.dart';

class FirebaseMessagingService {
  static void init()  {
    FirebaseMessaging.onMessage.listen((message) async {
      final notification = message.notification;

      if (notification != null) {

        await NotificationService.showPushNotification(
          notification.title ?? 'Recipe of the day',
          notification.body ?? '',
        );
      }
    });
  }
}