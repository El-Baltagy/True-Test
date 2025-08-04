import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:shop/app/utils/components.dart';
import '../../../ghanem_refactor/new_filter/screens/chat_list/chat_list.dart';
import '../../../ghanem_refactor/new_filter/screens/onboarding/splash_screen.dart';
import '../../../main.dart';
import 'notification.dart';

class Messaging {
  static Future<void> onNotificationReceived(RemoteMessage message) async {
    await Firebase.initializeApp();
    print('Handling a message ${message.messageId}');
  }

  static String? token;
  static initFCM() async {
    try {
      await FCM.initializeFCM(
        onNotificationPressed: (Map<String, dynamic> data) {
          if (data.isNotEmpty) {

            handlingFCMNavigator(data);
          }
        },
        onTokenChanged: (String? token) {
          Messaging.token = token;

        },
        icon: '@mipmap/ic_launcher',
        onNotificationReceived: onNotificationReceived,
      );
    } catch (e) {
      print(e.toString());
    }
  }

  static void handlingFCMNavigator(Map<String,dynamic> data) {

    if (data['type'] == "msg") {
     navigateTo(widget: const ChatList());

    }
    else {
      print("getting a new notification");
      navigateTo(context: navigatorKey.currentContext,widget:  const SplashScreen());
    }

  }
}