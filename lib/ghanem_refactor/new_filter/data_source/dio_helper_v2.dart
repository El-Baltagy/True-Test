import 'dart:io';
import 'package:dio/dio.dart';
import 'package:dio/io.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/logger_helper.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';
import 'package:shop/aaa_clone/currency_change_screen.dart';
import 'package:shop/main.dart';
import 'package:easy_localization/easy_localization.dart';


class DioHelperV2 {
  static late Dio dio;

  // static CancelToken? cancelToken = CancelToken();

  static init() {
    dio = Dio(
      BaseOptions(
        baseUrl: ApiConstantsV2.baseUrl,
        receiveDataWhenStatusError: true,
        receiveTimeout: const Duration(seconds: 600),
        sendTimeout: const Duration(seconds: 600),
        validateStatus: (_)=>true,
        //to skip exception and continue in code
        // validateStatus: (int? status) => true,
      ),
    );

    // customization
    dio.interceptors.add(PrettyDioLogger(
        requestHeader: true,
        requestBody: true,
        responseBody: true,
        responseHeader: false,
        error: true,
        compact: true,
        maxWidth: 999));

// todo proxy
    if (false) {
      dio.httpClientAdapter = IOHttpClientAdapter(
        createHttpClient: () {
          final client = HttpClient();
          client.findProxy = (uri) => 'PROXY 192.168.137.1:8888';
          return client;
        },
        validateCertificate: (_,__,___)=>true,
      );
    }
  }

  static Future<dynamic> getData({required String uri, Map<String, dynamic>? query, Map<String, dynamic>? headers,
    CancelToken? cancelToken}) async {
    _setInfo(uri, qyery: query.toString(),headers: headers);
    return (await dio.get(uri, queryParameters: query,cancelToken: cancelToken));
  }

  static Future<dynamic> postData({required String uri, dynamic data, Map<String, dynamic>? query, Map<String, dynamic>? headers,
    CancelToken? cancelToken}) async {
    _setInfo(uri, qyery: query.toString(),headers: headers);
    return (await dio.post(uri, data: data,cancelToken: cancelToken,queryParameters: query));
  }

  static Future<dynamic> deleteData({required String uri, dynamic data, Map<String, dynamic>? query, Map<String, dynamic>? headers,
    CancelToken? cancelToken}) async {
    _setInfo(uri, qyery: query.toString(),headers: headers);
    return (await dio.delete(uri, data: data, cancelToken: cancelToken,queryParameters: query));
  }

  // ========================================================

  static void _setInfo(String uri, {Map<String, dynamic>? headers, String qyery = ""}) {
    LoggerHelper.loggerNoStack.i('Api Call : $uri  |  $qyery');
    dio.options.headers = _getHeaders(headerAdd: headers);
  }

  static Map<String, dynamic> _getHeaders({Map<String, dynamic>? headerAdd}) {
    String? token = AppLocalStorage.token;
    Map<String, dynamic> headers = {
      'Content-Type': 'application/json',
      'Accept': 'application/json',
      if(token!=null)
      'Authorization': 'Bearer $token',
      'lang': navigatorKey.currentContext?.locale.languageCode.toLowerCase() ?? 'en',
      'currency': CurrencyChangeScreen.getCurrentCurrencyCode,
    };
    if (headerAdd != null) headers.addAll(headerAdd);
    return headers;
  }
}
