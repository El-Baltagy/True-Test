import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
 import 'package:shop/app/services/validators.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../../../app/utils/components.dart';
import 'forget_password_phone_number_screen.dart';

class ForgetPasswordOTPScreen extends StatefulWidget {
  const ForgetPasswordOTPScreen({super.key,this.phone});
  final String? phone;

  @override
  State<ForgetPasswordOTPScreen> createState() => _ForgetPasswordOTPScreenState();
}

class _ForgetPasswordOTPScreenState extends State<ForgetPasswordOTPScreen> {
  final formKey = GlobalKey<FormState>();

  final pinController = TextEditingController();

  final focusNode = FocusNode();

  String value = "";

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    print('phone number');
    print(widget.phone);
    startTimer();
  }

  late Timer _timer;
  int _start = 60;

  void startTimer() {
    const oneSec = Duration(seconds: 1);
    _timer = Timer.periodic(
      oneSec,
          (Timer timer) {
        if (_start == 0) {
          setState(() {
            timer.cancel();
          });
        } else {
          setState(() {
            _start--;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop) return;
        navigateTo(widget: const ForgetPasswordPhoneNumberScreen(),context: context);
      },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          iconTheme: Theme.of(context).iconTheme,
          title: Text(
            LocaleKeys.forgotPassword.tr(),
          ),
          leading: InkWell(
            onTap: () =>  navigateTo(widget: const ForgetPasswordPhoneNumberScreen(),context: context),
            child: const Icon(Icons.arrow_back_ios,
                size: 20.0, color: AppColor.black),
          ),
        ),
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);

          //  print("sssssssssss ${authCubit.phoneNum} ");
            return
                // authCubit.confirmPasswordOTPLoading
                //   ? Container()
                //   :
                Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Image.asset(
                        "assets/images/otp.png",
                          height: 250.h
                      ),
                      15.heightBox,
                      Text(LocaleKeys.pleaseEnterTheCode.tr(),
                          textAlign: TextAlign.center,
                          style: AppTextStyles.poppinsRegular.copyWith(
                              color: AppColor.black,
                              fontWeight: FontWeight.w600)),
                      5.heightBox,
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 5.w),
                        child: Text(
                            "${LocaleKeys.email.tr()} ${authCubit.getPhoneNumber()}",
                            textAlign: TextAlign.center,
                            style: AppTextStyles.poppinsRegular.copyWith(
                                color: AppColor.black,
                                fontWeight: FontWeight.w600)),
                      ),
                      15.heightBox,
                      Form(
                          key: formKey,
                          child: Pinput(
                            forceErrorState: false,
                            controller: pinController,
                            onTapOutside: (event) => FocusScope.of(context).unfocus(),
                            length: 4,
                            // errorText: 'Error',
                            // androidSmsAutofillMethod:
                            //     AndroidSmsAutofillMethod.smsRetrieverApi,
                            defaultPinTheme: authCubit.defaultPinTheme(),
                            validator: (value) {
                              if (value != null) {
                                return ValidatorsImp.validatePinCode(value);
                              }
                              return null;
                            },
                            onClipboardFound: (value) {
                              debugPrint('onClipboardFound: $value');
                              pinController.setText(value);
                            },
                            hapticFeedbackType: HapticFeedbackType.lightImpact,
                            onCompleted: (String val) {
                              value = val;
                              if (val.length == 4) {
                                authCubit.confirmPasswordOTPFunction(
                                  context,
                                  phoneNumber: authCubit.phoneNum!,
                                  code: val,
                                ).then((value) {
                                  if(mounted) setState(() {});
                                });
                              }
                            },
                            cursor: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                Container(
                                  width: 22,
                                  height: 1,
                                  color: Colors.grey,
                                  margin: const EdgeInsets.only(bottom: 9),
                                ),
                              ],
                            ),
                            // focusedPinTheme: defaultPinTheme(size).copyWith(
                            //   decoration:
                            //       defaultPinTheme(size).decoration!.copyWith(
                            //             borderRadius: BorderRadius.circular(8),
                            //             border: Border.all(color: Colors.grey),
                            //           ),
                            // ),
                            // submittedPinTheme: defaultPinTheme(size).copyWith(
                            //   decoration:
                            //       defaultPinTheme(size).decoration!.copyWith(
                            //             color: inputBorderColor,
                            //             borderRadius: BorderRadius.circular(8),
                            //             border: Border.all(color: inputBorderColor),
                            //           ),
                            // ),
                            // errorPinTheme: defaultPinTheme(size).copyBorderWith(
                            //   border: Border.all(color: Colors.redAccent),
                            // ),
                            pinputAutovalidateMode:
                                PinputAutovalidateMode.onSubmit,
                          )),
                      48.heightBox,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureDetector(
                            onTap: () {
                              if(_start == 0){
                                authCubit.resendCondeFunction(context, phoneNumber: '${widget.phone}');
                                _start = 60;
                                startTimer();
                              }else {
                                // startTimer();
                              }
                              setState(() {});
                            },
                            child: Text(LocaleKeys.resendCode.tr(),
                              style: TextStyle(color: _start == 0 ? AppColor.black : AppColor.lightGrey1,fontSize: 15.sp),),
                          ),
                          SizedBox(width: 10.w,),
                          Text('00:${_start == 0 ? '00' : _start < 10 ? '0$_start' : _start}',
                            style: TextStyle(color: _start != 0 ? AppColor.black : AppColor.lightGrey1,fontSize: 15.sp),),
                        ],
                      ),
                    ],
                  ),
                ),
                30.heightBox,
                if (!authCubit.confirmPasswordOTPLoading)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: CustomButton(
                        buttonText: LocaleKeys.verify.tr(),
                        height: 48.h,
                        fontSize: Dimensions.fontSizeLarge,
                        onPressed: () async{
                          if(pinController.text.isEmpty) return ToastManager.warning(LocaleKeys.pleaseEnterCode.tr());
                          if (value.length == 4) {
                            await authCubit.confirmPasswordOTPFunction(
                              context,
                              phoneNumber: authCubit.phoneNum!,
                              code: value,
                            );
                            if(mounted) setState(() {});

                          }else {
                            ToastManager.warning(LocaleKeys.pleaseEnterCode.tr());
                          }
                        }),
                  )
                else
                  const Center(
                    child: CircularProgressIndicator(
                      color: AppColor.primary,
                    ),
                  ),
                30.heightBox,
              ],
            );
          },
        ),
      ),
    );
  }
}
