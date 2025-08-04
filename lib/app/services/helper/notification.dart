import 'dart:async';
import 'package:easy_localization/easy_localization.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import '../../../ghanem_refactor/new_filter/screens/chat/chat.dart';
import '../../../ghanem_refactor/new_filter/screens/chat/chat_view_model.dart';
import '../../../ghanem_refactor/new_filter/screens/chat_list/chat_list.dart';
import 'local_notification.dart';

class FCM {
  static late ValueChanged<String?> _onTokenChanged;

  static initializeFCM(
      {required void Function(String? token) onTokenChanged,
      required Function(Map<String, dynamic> data)? onNotificationPressed,
      required BackgroundMessageHandler onNotificationReceived,
      // GlobalKey<NavigatorState>? navigatorKey,
      required String icon}) async {
    _onTokenChanged = onTokenChanged;

    await LocalNotification.initializeLocalNotification(onNotificationPressed: onNotificationPressed, icon: icon);
    await Firebase.initializeApp();
    FirebaseMessaging.instance.getToken().then(onTokenChanged);
    Stream<String> tokenStream = FirebaseMessaging.instance.onTokenRefresh;
    tokenStream.listen(onTokenChanged);

    // Set the background messaging handler early on, as a named top-level function
    FirebaseMessaging.onBackgroundMessage(onNotificationReceived);

    /// Update the iOS foreground notification presentation options to allow
    /// heads up notifications.
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true,
      badge: true,
      sound: true,
    );

    FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
      print('getInitialMessage');
      print(message?.data);
      if (message != null) {
        onNotificationReceived(message);
        onNotificationPressed!(message.data);
      }
    });

    FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
      RemoteNotification? notification = message.notification;

      if (notification != null) {
        LocalNotification.showNotification(notification: notification, payload: message.data, icon: icon);
        if (message.data['type'] == 'Renew') {
          if (message.notification!.body != null) {
            showNotification(navigatorKey.currentContext!, int.tryParse(message.data['product_id'].toString()) ?? 1, message.data['product_name']);
          } else {
            showNotificationDialog(context: navigatorKey.currentContext!, message: LocaleKeys.youHaveNewOrder.tr(), newOrder: true);
          }
        }
        if (message.data['type'] == 'msg') {
          print("new msg");
          try {
            MsgInfo msg = MsgInfo(
              isMe: false,
              msgId: int.tryParse(message.data['message_id'].toString()),
              senderID: int.tryParse(message.data['from_id'].toString()),
              state: MsgState.received,
              time: message.data['created_at'],
              msg: message.data['message'],
            );
            ChatScreen.model.recieveMsg(msg);
            ChatList.model.init();
            print(msg.time);
          } catch (e) {
            print("error $e");
          }
          print("msg : ${message.data['message']}");
        }
      }
    });

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) {
      print('A new onMessageOpenedApp event was published!');
      RemoteNotification? notification = message.notification;
      if (notification != null) {
        LocalNotification.showNotification(notification: notification, payload: message.data, icon: icon);
      }
      onNotificationReceived(message);
      onNotificationPressed!(message.data);
    });

    FirebaseMessaging.onBackgroundMessage((RemoteMessage message) async {
      print('A new onBackgroundMessage event was published!');

      onNotificationReceived(message);
      onNotificationPressed!(message.data);
    });
  }

  //static Future<void> _firebaseMessagingBackgroundHandler
  static deleteRefreshToken() {
    FirebaseMessaging.instance.deleteToken();
    FirebaseMessaging.instance.getToken().then(_onTokenChanged);
  }
}
