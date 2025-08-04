import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/data/webservices/api_constants.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/main.dart';
import 'logger_helper.dart';
import 'package:easy_localization/easy_localization.dart';

class DioHelper {

  static late Dio dio;

  static CancelToken cancelToken = CancelToken();

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstants.baseUrl,
        receiveDataWhenStatusError: true,
        receiveTimeout: const Duration(seconds:  180),
        sendTimeout: const Duration(seconds:  180),
        connectTimeout: const Duration(seconds:  180),
        followRedirects: false,
        //to skip exception and continue in code
        validateStatus: (int? status) => true,
      ),
    );

    // todo proxy
    if (false) {
      dio.httpClientAdapter = IOHttpClientAdapter(
        createHttpClient: () {
          final client = HttpClient();
          // Config the client.
          client.findProxy = (uri) => 'PROXY 192.168.137.1:8888';
          return client;
        },
        validateCertificate: (_,__,___)=>true,
      );
    }
  }

  static Map<String, dynamic> _getHeaders(String? token) {
    Map<String, dynamic>  headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    print('token token $token');
    if (token!=null) headers['Authorization'] = 'Bearer $token';
    String lang = navigatorKey.currentContext?.locale.languageCode.toLowerCase() ?? 'en';
    headers['lang'] = lang;
    headers['currency'] = CurrencyChangeScreen.getCurrentCurrencyCode;
    return headers;
}

  static Future<dynamic> getData(
      {required String uri,
      String? token,
      dynamic query}) async {
     LoggerHelper.loggerNoStack.i('Api Call : $uri');
    dio.options.headers = _getHeaders(token);
    return await dio.get(uri, queryParameters: query,
        cancelToken: cancelToken,
        options: Options(
      receiveTimeout: const Duration(seconds:  60),
      sendTimeout: const Duration(seconds:  60),));
  }

  static Future<dynamic> postData(
      {required String uri,
      dynamic data,
      String? token = '',
      Map<String, dynamic>? query}) async {
     LoggerHelper.loggerNoStack.i('Api Call : $uri');
      dio.options.headers = _getHeaders(token);
      print("uri123456789");
      print(uri);

    return await dio.post(uri, data: data, queryParameters: query, cancelToken: cancelToken,);
  }

  static Future<dynamic> postUpdateImage(
      {required String uri,
        dynamic data,
        String lang = 'de',
        String? token = '',
        Map<String, dynamic>? query}) async {
    LoggerHelper.loggerNoStack.i('Api Call : $uri');
      dio.options.headers = _getHeaders(token);

      return await dio.post(uri, data: data, queryParameters: query, cancelToken: cancelToken,options: Options(
      receiveTimeout: const Duration(seconds:  60),
      sendTimeout: const Duration(seconds:  60),
    ));
  }

  static Future<dynamic> deleteData(
      {required String uri,
      dynamic data,
      String? token = '',
      Map<String, dynamic>? query}) async {
    // LoggerHelper.loggerNoStack.i('Api Call : ' + uri);
    dio.options.headers = _getHeaders(token);

    return dio.delete(uri, data: data, queryParameters: query, cancelToken: cancelToken,options: Options(
      receiveTimeout: const Duration(seconds:  60),
      sendTimeout: const Duration(seconds:  60),
    ));
  }


}
