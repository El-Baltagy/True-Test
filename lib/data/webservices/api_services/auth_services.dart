import 'package:dio/dio.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/response_user_model.dart';
import 'package:shop/data/webservices/api_constants.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/helpers/dio_helper.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/defualt_response.dart';

import '../../../ghanem_refactor/new_filter/data_source/api_constants_v2.dart';
import '../../models/login_model.dart';

mixin AuthServices {
  static Future<ResponseModel?> registerUserAndSendOtp(
      String firstName, String lastName, String email, String phoneNumber, String password, String cPassword) async {
    ResponseModel? responseModel;
    var fromData = FormData.fromMap(
        {"email": email, "phone_number": phoneNumber, "password": password, "c_password": cPassword, 'first_name': firstName, 'last_name': lastName});
    try {
      Response response = await DioHelper.postData(uri: ApiConstants.registerUrl, data: fromData);

      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        // CustomFlutterToast(response.data["success"].toString());
        ToastManager.normal(response.data["message"]);
      }

      // Response response = await Dio().post(baseUrl +ApiConstants.loginUrl, data: fromData,options: Options(
      //     receiveTimeout: 10000,
      //     sendTimeout: 10000
      // ));
    } on DioError catch (e) {
      if (e.response != null) {
        // print('Dio error!');
        // print('STATUS: ${e.response?.statusCode}');
        // print('DATA: ${e.response?.data}');
        // print('HEADERS: ${e.response?.headers}');
      } else {
        // Error due to setting up or sending the request
        // print('Error sending request!');
        // print(e.message);
      }
    }
    return responseModel;
  }

  // Future registerAndSendOtp(
  //     {required String userName,
  //     required String email,
  //     required String phoneNumber,
  //     required String password}) async {
  //   return await DioHelper.postData(
  //     uri: ApiConstants.registerUrl,
  //     data: {
  //       "user_name": userName,
  //       "email": email,
  //       "phone_number": phoneNumber,
  //       "password": password
  //     },
  //   );
  // }

  static Future<LoginModel?> checkLoginUser(String phoneNumber, String password) async {
    LoginModel? loginUserModel;

    var fromData = FormData.fromMap({
      'email': phoneNumber,
      'password': password,
    });

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.loginUrl, data: fromData);
      // print(phoneNumber);
      // print(password);
      print(response.data);
      // print(response.statusCode);
      // if(response.statusCode == 200){
      return LoginModel.fromJson(response.data);
      // }
    } catch (e, s) {
      print("ERRORRORORORO $e$s");
    }
    return loginUserModel;
  }

  static Future<ResponseModel?> notificationLanguage(String lang) async {
    ResponseModel? responseModel;

    var fromData = {
      'lang': lang,
    };

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.notificationLanguage, data: fromData,
      token: AppLocalStorage.token);
      // print(phoneNumber);
      // print(password);
      print(response.data);
      print('AppLocalStorage.token $lang');
      print('AppLocalStorage.token ${AppLocalStorage.token}');
      // print(response.statusCode);
      // if(response.statusCode == 200){
      return ResponseModel.fromJson(response.data);
      // }
    } catch (e, s) {
      print("ERRORRORORORO $e$s");
    }
    return responseModel;
  }

  static Future<ResponseModel?> updateFcmToken(String? fcmToken) async {
    ResponseModel? responseModel;


    try {
      Response response = await DioHelper.postData(uri: ApiConstants.updateFCMTokenUri,
          data: FormData.fromMap({
        'fcm_token': fcmToken,
      }), token: AppLocalStorage.token);
      // print('fcmToken');
      // print(fcmToken);
      // print(response.data);
      // print(response.statusCode);
      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
         // ToastManager.normal(response.data["message"]);

        // CustomFlutterToast(response.statusCode.toString());
      }
    } catch (e) {
      print("Error $e");
    }
    return responseModel;
  }

  static Future<ResponseModel?> verifySupervisorOtpNetWork(String phoneNumber, String code) async {
    ResponseModel? responseModel;

    var fromData = FormData.fromMap({"phone": phoneNumber, "otp": code});

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.verifyUrl, data: fromData);
      // print(phoneNumber);
      // print(code);
      // print(response.data);
      // print(response.statusCode);
      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else if (response.statusCode == 404) {
        //  CustomFlutterToast(response.data["success"].toString());
        ToastManager.normal(response.data["message"]);

        // CustomFlutterToast(response.statusCode.toString());
      }
    } on DioError catch (e) {
      if (e.response != null) {
        // print('Dio error!');
        // print('STATUS: ${e.response?.statusCode}');
        // print('DATA: ${e.response?.data}');
        // print('HEADERS: ${e.response?.headers}');
      } else {
        // Error due to setting up or sending the request
        // print('Error sending request!');
        // print(e.message);
      }
    }
    return responseModel;
  }

  static Future<ResponseModel?> resendCodeAgainOtpNetWork({required String phoneNumber}) async {
    ResponseModel? responseModel;

    FormData data = FormData.fromMap({"email": phoneNumber});

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.resendVerifyCode, data: data);

      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else {
        ToastManager.normal(response.data["message"]);

      }
    } on DioError catch (e) {
      if (e.response != null) {
        // print('Dio error!');
        // print('STATUS: ${e.response?.statusCode}');
        // print('DATA: ${e.response?.data}');
        // print('HEADERS: ${e.response?.headers}');
      } else {
        // Error due to setting up or sending the request
        // print('Error sending request!');
        // print(e.message);
      }
    }

    return responseModel;
  }

  // Future verifySupervisorOtpNetWork(String phoneNumber, String code) async {
  //   return await DioHelper.postData(
  //     uri: ApiConstants.verifyUrl,
  //     data: {"phone": phoneNumber, "otp": code},
  //   );
  // }

  static Future<ResponseModel?> forgetPasswordNetWork({required String phoneNumber}) async {
    ResponseModel? responseModel;
    FormData data = FormData.fromMap({"email": phoneNumber});
    try {
      Response response = await DioHelper.postData(uri: ApiConstants.forgotPasswordUrl, data: data);
      print(response);
       return ResponseModel.fromJson(response.data);
    } catch (e, s) {
      print("$e$s");
    }

    return responseModel;
  }

  static Future<ResponseModel?> confirmPasswordOTPNetWork({required String phoneNumber, required String code}) async {
    ResponseModel? responseModel;

    FormData data = FormData.fromMap({"email": phoneNumber, "reset_token": code});

    try {
      Response response = await DioHelper.postData(uri: ApiConstants.confirmPasswordOTPUrl, data: data);

      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else {
        ToastManager.normal(response.data["message"]);

      }
    } on DioError catch (e) {
      if (e.response != null) {
        // print('Dio error!');
        // print('STATUS: ${e.response?.statusCode}');
        // print('DATA: ${e.response?.data}');
        // print('HEADERS: ${e.response?.headers}');
      } else {
        // Error due to setting up or sending the request
        // print('Error sending request!');
        // print(e.message);
      }
    }

    return responseModel;
  }

  static Future<ResponseModel?> resetPasswordNetWork({required String? phoneNumber, required String? code, required String password}) async {
    ResponseModel? responseModel;

    try {
      Response response = await DioHelper.postData(
        uri: ApiConstants.resetPasswordUrl,
        data: {
          "email": phoneNumber,
          "reset_token": code,
          "password": password,
          "confirm_password": password,
        },
      );

      if (response.statusCode == 200) {
        return ResponseModel.fromJson(response.data);
      } else {
        ToastManager.normal(response.data["message"]);

      }
    } catch (e, s) {
      print("$e$s");
    }

    return responseModel;
  }
}
