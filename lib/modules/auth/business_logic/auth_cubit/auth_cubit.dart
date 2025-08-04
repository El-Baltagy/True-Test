import 'package:awesome_dialog/awesome_dialog.dart';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/data/models/response_user_model.dart';
import 'package:shop/data/models/user_data_model.dart';
import 'package:shop/data/webservices/api_services/auth_services.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/modules/auth/views/add_new_password.dart';
import 'package:shop/modules/auth/views/forgert_password_screens/forget_password_otp_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';

import 'package:shop/app/utils/app_palette.dart';
import 'package:pinput/pinput.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> with AuthServices {
  AuthCubit() : super(AuthInitial());

  static AuthCubit get(BuildContext context) => BlocProvider.of(context);

  bool showPassword = true;
  bool showConfirmedPassword = true;
  bool otpLoading = false;
  bool isLoggedOut = false;

  bool loading = false;
  bool forgetPasswordLoading = false;
  bool confirmPasswordOTPLoading = false;
  bool resetPasswordLoading = false;
  String? phoneNum = "";
  String? verifyToken = "";
  SnackBar? snackBar;
  UserDataModel userDataModel = UserDataModel.empty();
  LoginModel? loginModel;
  ResponseModel? responseModel;

  togglePassword() {
    showPassword = !showPassword;
    emit(AuthenticationTogglePasswordState());
  }

  toggleConfirmedPassword() {
    showConfirmedPassword = !showConfirmedPassword;
    emit(AuthenticationToggleConfirmedPasswordState());
  }

  registerFunction(BuildContext context,
      {required String firstName,
      required String lastName,
      required String email,
      required String phoneNumber,
      required String password,
      required String cPassword}) async {
    phoneNum = phoneNumber;

    emit(RegisterLoadingState());
    // var connectivityResult = await Connectivity().checkConnectivity();

    // if (connectivityResult == ConnectivityResult.mobile || connectivityResult == ConnectivityResult.wifi) {
    var value = await AuthServices.registerUserAndSendOtp(firstName, lastName, email, phoneNumber, password, cPassword);

    if (value?.success == true) {
      emit(RegisterSuccessState(value));
    } else {
      emit(RegisterErrorState(value?.message));
    }

    // } else {
    //   AwesomeDialog(
    //     context: context,
    //     dialogType: DialogType.warning,
    //     animType: AnimType.rightSlide,
    //     title: LocaleKeys.warning.tr(),
    //     btnOkText: LocaleKeys.ok.tr(),
    //     btnCancelText: LocaleKeys.cancel.tr(),
    //     desc: LocaleKeys.internetConnection.tr(),
    //     btnCancelOnPress: () {},
    //     btnOkOnPress: () {},
    //   ).show();
    // }
  }

  loginFunction(BuildContext context, {required String phoneNumber, required String password}) async {
    emit(LoginLoadingState());

    try {
      AuthServices.checkLoginUser(phoneNumber, password).then((value) {
        loginModel = value;

        if (loginModel?.success == true) {
          emit(LoginSuccessState(loginModel));
        } else {
          String msg = loginModel?.message ?? LocaleKeys.mobileOrPasswordIsWrong.tr();
          emit(LoginErrorState(msg));
          ToastManager.normal(msg);
        }
      });
    } catch (e) {
      String msg = loginModel?.message ?? LocaleKeys.mobileOrPasswordIsWrong.tr();

      emit(LoginErrorState(msg));
      ToastManager.normal(msg);
    }
  }

  notificationLanguage({required String languageLanguage}) async {

    try {
      AuthServices.notificationLanguage(languageLanguage).then((value) {
        responseModel = value;

        if (responseModel?.success == true) {
          // ToastManager.success(responseModel?.message ?? "");
          // ToastManager.success(responseModel?.data ?? "");
          // emit(LoginSuccessState(responseModel));
        } else {
          // ToastManager.success(responseModel?.message ?? "");
          // String msg = loginModel?.message ?? LocaleKeys.mobileOrPasswordIsWrong.tr();
          // emit(LoginErrorState(msg));
          // ToastManager.normal(msg);
        }
      });
    } catch (e) {
      print('notificationLanguage catch $e');
      // String msg = loginModel?.message ?? LocaleKeys.mobileOrPasswordIsWrong.tr();

      // emit(LoginErrorState(msg));
      // ToastManager.normal(msg);
    }
  }

  updateFCMToken(String? fcmToken) async {
    AuthServices.updateFcmToken(fcmToken).then((value) {
      if (value?.success == true) {
        responseModel = value;
        CacheHelper.saveData(key: 'fcmToken', value: fcmToken);
        // CustomFlutterToast(fcmToken);
        // print('token device updated');
        // print(fcmToken);
        // print(value?.message);
        // CustomFlutterToast(value?.message);
      } else {}
    });
  }

  getPhoneNumber() {
    return phoneNum;
  }

  // void logout() async {
  //   emit(AuthenticationLoading());
  //   // await authRepo.updateFcmToken(unAuthenticate: true);
  //   // await authRepo.deleteUser();
  //   emit(AuthenticationStateUnauthenticated());
  // }

  /// pin code
  // final defaultPinTheme = PinTheme(
  //   width: 56,
  //   height: 56,
  //   textStyle: TextStyle(
  //       fontSize: 20,
  //       color: Color.fromRGBO(30, 60, 87, 1),
  //       fontWeight: FontWeight.w600),
  //   decoration: BoxDecoration(
  //     border: Border.all(color: Color.fromRGBO(234, 239, 243, 1)),
  //     borderRadius: BorderRadius.circular(20),
  //   ),
  // );
  defaultPinTheme() => PinTheme(
        width: 48.w,
        height: 48.h,
        textStyle: const TextStyle(
          fontSize: 15,
          color: AppColor.black,
          fontWeight: FontWeight.w400,
        ),
        decoration: BoxDecoration(
          color: AppColor.lightPrimary,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: AppColor.primary),
        ),
      );

  void verifySupervisorOtp(BuildContext context, {required String phoneNumber, required String code}) async {
    otpLoading = true;
    emit(ResponseLoadingState());
    Connectivity().checkConnectivity().then((connectivityResult) {
      if (connectivityResult==  ConnectivityResult.mobile  ||connectivityResult==  ConnectivityResult.wifi) {
        AuthServices.verifySupervisorOtpNetWork(phoneNumber, code).then((value) {
          responseModel = value;
          if (responseModel?.success == true) {
            emit(ResponseSuccessState(responseModel));
            otpLoading = false;
            navigateReplaceTo(widget: const LoginScreen());
          } else {
            emit(ResponseErrorState('${loginModel?.message.toString()}'));
            otpLoading = false;
          }
        });
      } else {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          animType: AnimType.rightSlide,
          title: LocaleKeys.warning.tr(),
          btnOkText: LocaleKeys.ok.tr(),
          btnCancelText: LocaleKeys.cancel.tr(),
          desc: LocaleKeys.internetConnection.tr(),
          btnCancelOnPress: () {},
          btnOkOnPress: () {},
        ).show();
      }
    });
  }

  //reset password
  Future forgetPasswordFunction(BuildContext context, {required String phoneNumber}) async {
    // phoneNum = "${CloneSettings.loginPhoneCode}$phoneNumber";
    phoneNum = phoneNumber;
    forgetPasswordLoading = true;
    emit(ResponseLoadingState());
    AuthServices.forgetPasswordNetWork(phoneNumber: phoneNum!).then((value) {
      responseModel = value;
      if (responseModel?.success == true) {
        forgetPasswordLoading = false;
        forgetPasswordLoading = false;
        // if(responseModel?.message != null)customFlutterToast(responseModel!.message!, color: Colors.green);
        emit(ResponseSuccessState(responseModel));
        navigateTo(context: context, widget: ForgetPasswordOTPScreen(phone: phoneNumber));
        //   Get.offAll(ForgetPasswordOTPScreen());
      } else {
        forgetPasswordLoading = false;
        emit(ResponseErrorState('${loginModel?.message.toString()}'));
      }
      print("responseModel?.message : ${responseModel?.message}");
      if(responseModel?.message != null)ToastManager.normal(responseModel!.message!);

    });
  }

  resendCondeFunction(BuildContext context, {required String phoneNumber}) async {
    // phoneNum = "${CloneSettings.loginPhoneCode}$phoneNumber";
    phoneNum = phoneNumber;
    print('phoneNum');
    print(phoneNum);
    forgetPasswordLoading = true;
    emit(ResponseLoadingState());
    AuthServices.resendCodeAgainOtpNetWork(phoneNumber: phoneNum!).then((value) {
      responseModel = value;
      forgetPasswordLoading = false;
      forgetPasswordLoading = false;
      if (responseModel?.success == true) {
        if(responseModel?.message != null)ToastManager.normal(responseModel!.message!);
        emit(ResponseSuccessState(responseModel));
      } else {
        ToastManager.normal(responseModel?.message?? LocaleKeys.somethingWentWrong.tr());
        emit(ResponseErrorState(loginModel?.message ?? LocaleKeys.somethingWentWrong.tr()));
      }
    });

  }

  Future confirmPasswordOTPFunction(BuildContext context, {required String phoneNumber, required String code}) async {
    // phoneNum = "${CloneSettings.loginPhoneCode}$phoneNumber";
    phoneNum = phoneNumber;
    print("phoneNum $phoneNum");
    verifyToken = code;
    confirmPasswordOTPLoading = true;
    emit(ResponseLoadingState());
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult==  ConnectivityResult.mobile  ||connectivityResult==  ConnectivityResult.wifi) {
      var value = await AuthServices.confirmPasswordOTPNetWork(phoneNumber: phoneNum!, code: code);
      responseModel = value;
      if (responseModel?.success == true) {
        emit(ResponseSuccessState(responseModel));
        navigateTo(widget: const AddNewPassword());
      } else {
        emit(ResponseErrorState('${loginModel?.message.toString()}'));
      }
    } else {
      if (context.mounted) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          animType: AnimType.rightSlide,
          title: LocaleKeys.warning.tr(),
          btnOkText: LocaleKeys.ok.tr(),
          btnCancelText: LocaleKeys.cancel.tr(),
          desc: LocaleKeys.internetConnection.tr(),
          btnCancelOnPress: () {},
          btnOkOnPress: () {},
        ).show();
      }
    }

    confirmPasswordOTPLoading = false;
  }

  Future resetPasswordFunction(BuildContext context, {required String password}) async {
    resetPasswordLoading = true;
    emit(ResponseLoadingState());
    var connectivityResult = await Connectivity().checkConnectivity();

    if (connectivityResult==  ConnectivityResult.mobile  ||connectivityResult==  ConnectivityResult.wifi) {
      var value = await AuthServices.resetPasswordNetWork(phoneNumber: phoneNum, code: verifyToken, password: password);

      responseModel = value;
      if (responseModel?.success == true) {
        emit(ResponseSuccessState(responseModel));
        ToastManager.success(responseModel?.message);
        navigateAndFinish(widget: const LoginScreen());
      } else {
        emit(ResponseErrorState('${loginModel?.message.toString()}'));
      }
    } else {
      if (context.mounted) {
        AwesomeDialog(
          context: context,
          dialogType: DialogType.warning,
          animType: AnimType.rightSlide,
          title: LocaleKeys.warning.tr(),
          btnOkText: LocaleKeys.ok.tr(),
          btnCancelText: LocaleKeys.cancel.tr(),
          desc: LocaleKeys.internetConnection.tr(),
          btnCancelOnPress: () {},
          btnOkOnPress: () {},
        ).show();
      }
    }
    resetPasswordLoading = false;
    emit(ResponseLoadingState());
    print("resetPasswordLoading $resetPasswordLoading");
  }
}
