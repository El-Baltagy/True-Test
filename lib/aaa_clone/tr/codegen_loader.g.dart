import 'dart:ui';
import 'package:easy_localization/easy_localization.dart' show AssetLoader;
import 'package:shop/aaa_clone/tr/ar.dart';
import 'package:shop/aaa_clone/tr/de.dart';
import 'package:shop/aaa_clone/tr/ru.dart';
import 'package:shop/translations/en.dart';
import 'package:shop/aaa_clone/tr/tr.dart';
import 'package:shop/aaa_clone/tr/sq.dart';
import 'package:shop/translations/el.dart';


class CodegenLoader extends AssetLoader {
  const CodegenLoader();

  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) {
    return Future.value(mapLocales[locale.toString()]);
  }

  static const Map<String, Map<String, dynamic>> mapLocales = {
    "tr": trJson,
    "en": enJson,
    "ar": arJson,
    "ru": ruJson,
    "de": deJson,
    "el": grJson,
    "sq": sqJson,
  };
}
