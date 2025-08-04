// import 'dart:io';
//
// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:shop/main.dart';
// // import 'package:upgrader/upgrader.dart';
//
// class Upgrader3{
//   static Widget upgrade({required Widget child}) {
//     String lang = navigatorKey.currentContext!.locale.toLanguageTag().toString();
//     print("gg $lang ");
//     return UpgradeAlert(
//       upgrader: Upgrader(
//           // dialogStyle: UpgradeDialogStyle.material,
//           canDismissDialog: true,
//           shouldPopScope: () => false,
//           showIgnore: false,
//           showLater: false,
//           debugDisplayAlways: true,
//
//           // debugDisplayAlways: true,
//           messages: UpgraderMessages(code: lang),
//           // messages: MySpanishMessages(lang),
//           onUpdate: (){
//             Future.delayed(const Duration(seconds: 1)).then((value) {
//               exit(0);
//               // ToastManager.success("msg");
//               // SystemChannels.platform.invokeMethod('SystemNavigator.pop');
//             });
//             return true;
//           },
//           // countryCode: "ar",
//           durationUntilAlertAgain: const Duration(seconds: 5)),
//
//       child: child);
//   }
// }
//
// class MySpanishMessages extends UpgraderMessages {
//   /// Override the message function to provide custom language localization.
//
//
//   final String code;
//
//   MySpanishMessages(this.code);
//   @override
//   String? message(UpgraderMessage messageKey) {
//     return super.message(messageKey);
//
//     if (code == 'de') {
//       switch (messageKey) {
//         case UpgraderMessage.body:
//           return 'Eine neue Version von {{appName}} ist verfügbar!';
//         case UpgraderMessage.buttonTitleIgnore:
//           return 'IGNORIEREN';
//         case UpgraderMessage.buttonTitleLater:
//           return 'SPÄTER';
//         case UpgraderMessage.buttonTitleUpdate:
//           return 'AKTUALISIEREN';
//         case UpgraderMessage.prompt:
//           return 'Bitte jetzt aktualisieren';
//         case UpgraderMessage.releaseNotes:
//           return 'Versionshinweise';
//         case UpgraderMessage.title:
//           return 'App aktualisieren';
//       }
//     }
//     // Messages that are not provided above can still use the default values.
//   }
// }
//
