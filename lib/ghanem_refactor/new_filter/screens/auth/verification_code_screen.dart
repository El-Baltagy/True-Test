import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pinput/pinput.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/modules/auth/views/register/signup_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class VerificationCodeScreen extends StatefulWidget {
  const VerificationCodeScreen({super.key});

  @override
  State<VerificationCodeScreen> createState() => _VerificationCodeScreenState();
}

class _VerificationCodeScreenState extends State<VerificationCodeScreen> {
  /// Create key
  final formKey = GlobalKey<FormState>();

  final pinController = TextEditingController();

  final focusNode = FocusNode();

  String value = "";

  // formKey.currentState!.validate();
  @override
  Widget build(BuildContext context) {
    return
      PopScope(
        canPop: false,
        onPopInvoked: (didPop) {
          if (didPop) return;
          navigateAndFinish(context: context, widget: const LoginScreen());
        },
      child: Scaffold(
        appBar: AppBar(
          elevation: 0,
          iconTheme: Theme.of(context).iconTheme,
          title: Text(
            LocaleKeys.OTP.tr(),
          ),
          leading: InkWell(
            onTap: () => navigateAndFinish(widget: const SignUPScreen(), context: context),
            child: const Icon(Icons.arrow_back_ios, size: 20.0, color: AppColor.black),
          ),
          // backgroundColor: AppPalette.primary,
        ),
        // otpBackground.svg
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);

            return
                // authCubit.registerLoading
                //   ? Container()
                //   :
                Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      Image.asset(
                        "assets/images/otp.png",
                        height: context.height * .3,
                      ),
                      15.heightBox,
                      Text(LocaleKeys.pleaseEnterTheCode.tr(),
                          textAlign: TextAlign.center,
                          style: AppTextStyles.poppinsRegular.copyWith(color: AppColor.black, fontWeight: FontWeight.w600)),
                      5.heightBox,
                      Text("${LocaleKeys.email.tr()} ${authCubit.getPhoneNumber()}",
                          textAlign: TextAlign.center,
                          style: AppTextStyles.poppinsRegular.copyWith(color: AppColor.black, fontWeight: FontWeight.w600)),
                      15.heightBox,
                      Form(
                          key: formKey,
                          child: Pinput(
                            forceErrorState: false,
                            controller: pinController,
                            length: 4,
                            // errorText: 'Error',
                            // androidSmsAutofillMethod: AndroidSmsAutofillMethod.smsRetrieverApi,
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
                                authCubit.verifySupervisorOtp(
                                  context,
                                  phoneNumber: authCubit.phoneNum!,
                                  code: val,
                                );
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
                            pinputAutovalidateMode: PinputAutovalidateMode.onSubmit,
                          )),
                      48.heightBox,
                      InkWell(
                        // onTap: ,
                        child: Text(
                          LocaleKeys.resendCode.tr(),
                          style: AppTextStyles.poppinsRegular,
                          textAlign: TextAlign.center,
                        ),
                      ),
                    ],
                  ),
                ),
                30.heightBox,
                if (!authCubit.otpLoading)
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.w),
                    child: CustomButton(
                        buttonText: LocaleKeys.verify.tr(),
                        height: 48.h,
                        fontSize: Dimensions.fontSizeLarge,
                        onPressed: () {
                          if (value.length == 4) {
                            authCubit.verifySupervisorOtp(
                              context,
                              phoneNumber: authCubit.phoneNum!,
                              code: value,
                            );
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
