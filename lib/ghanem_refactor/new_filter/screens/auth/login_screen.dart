import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/data/repositories/auth_repo.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/helpers/cache_helper.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/auth/views/forgert_password_screens/forget_password_phone_number_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';

import '../../../../app/utils/strings.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget2_.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget_.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  String? errorText;
  String? _inputValue;
  @override
  void initState() {
    print('AppStrings.isLoginPage ${AppStrings.isLoginPage}');
    if (kDebugMode  ) {

      // _phoneController.text = "abdallah_mosaad@germaniatek.net";
      // Future.delayed(const Duration(milliseconds: 1000)).then((value) => ConfirmDialog.loginAccount(context).then((value) {
      //       _phoneController.text = value ?? "01066410518";
      //     }));
      // _passwordController.text = "123456";
      _phoneController.text = "e2f561f78e@emailboxi.live";
      _passwordController.text = "Aa##1234";
    }

    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (v){
        if(v) return;
        loginAsGust(context);
      },
      child: Scaffold(
        // appBar: CustomAppBarWidget(
        //   title: LocaleKeys.login.tr(), onTap: () => loginAsGust(context),
        // ),
        // appBar: AppBar(
        //   elevation: 0,
        //   leading: InkWell(onTap: () => loginAsGust(context), child: SizedBox(height: 50, width: 50, child: Icon(Icons.arrow_back_ios, color: Colors.black))),
        //   // actions: [Icon(Icons.arrow_back_ios,color: Colors.black)],
        // ),
        body: SafeArea(
          child: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: Dimensions.paddingSizeLarge),
                  child: SizedBox(
                    height: MediaQuery.of(context).size.height - 35.h,
                    child: BlocConsumer<AuthCubit, AuthState>(
                      listener: (BuildContext context, AuthState state) async {
                        _handleLoginListener(context, state);
                      },
                      builder: (BuildContext context, AuthState state) {
                        AuthCubit cubit = AuthCubit.get(context);
                        return ConstrainedBox(
                          constraints: BoxConstraints(minHeight: constraints.minHeight),
                          child: IntrinsicHeight(
                            child: Form(
                              key: _formKey,
                              child: Column(
                                children: <Widget>[
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  //   children: [
                                  //     InkWell(
                                  //         onTap: () => loginAsGust(context),
                                  //         child: const SizedBox(height: 50, width: 50, child: Icon(Icons.arrow_back_ios, color: Colors.black))),
                                  //     const SizedBox(),
                                  //   ],
                                  // ),
                                  CustomAppBarWidget2(
                                    fontSize: 17.sp,
                                    title: LocaleKeys.login.tr(), onTap: () => loginAsGust(context),
                                  ),
                                  10.h.heightBox,
                                  buildLoginImageItem(),
                                  10.h.heightBox,
                                  RichText(
                                    text: TextSpan(text: LocaleKeys.welComeShop.tr(), style: Theme.of(context).textTheme.displaySmall, children: [
                                      TextSpan(
                                          text: " ${LocaleKeys.appName.tr()}",
                                          style: Theme.of(context).textTheme.displaySmall?.copyWith(color: AppColor.primary)),
                                      const TextSpan(text: " !")
                                    ]),
                                  ),
                                  25.h.heightBox,
                                  // Text(
                                  //   LocaleKeys.keepDate.tr(),
                                  //   style: Theme.of(context).textTheme.bodyText1,
                                  // ),
                                  // 20.h.heightBox,
                                  InputTextFormField(
                                    onChanged: (value) {
                                      // errorText = ValidatorsImp.validateInput(value);
                                      setState(() {});
                                    },
                                    // prefexTxt: _phoneController.text.isNotEmpty? CloneSettings.staticCodeCountryPrefexTxt:null,
                                    hintText: LocaleKeys.email.tr(),
                                    textEditingController: _phoneController,
                                    errorText: errorText,
                                    validator: (val) {
                                      if (!ValidatorsImp.isValidEmail(val)) return LocaleKeys.enter_a_valid_email.tr();
                                      // if (ValidatorsImp.validateInput(val) != null) return LocaleKeys.enter_a_valid_email.tr();
                                    },
                                    onSaved: (value) {
                                      _inputValue = value; // Save the input value
                                    },
                                    focusNode: _mobileFocus,
                                    nextFocusNode: _passwordFocus,
                                    textInputType: TextInputType.emailAddress,
                                    inputAction: TextInputAction.next,
                                    prefixIcon: const Icon(Icons.email_outlined, color: AppColor.primary),
                                  ),

                                  15.h.heightBox,
                                  InputTextFormField(
                                    hintText: LocaleKeys.password.tr(),
                                    textEditingController: _passwordController,
                                    validator: (val) {
                                      if (val.isEmpty) {
                                        return LocaleKeys.enter_a_valid_password.tr();
                                      }else if (val.length < 6) {
                                        return LocaleKeys.password_is_too_short.tr();
                                      } else {
                                        return null;
                                      }
                                    },
                                    focusNode: _passwordFocus,
                                    textInputType: TextInputType.text,
                                    secure: cubit.showPassword,
                                    suffixIcon: InkWell(
                                        onTap: cubit.togglePassword,
                                        child: Icon(
                                          cubit.showPassword ? Icons.visibility : Icons.visibility_off,
                                          color: AppColor.black,
                                        )),
                                    inputAction: TextInputAction.done,
                                    prefixIcon: const Icon(Icons.lock, color: AppColor.primary),
                                  ),
                                  // CustomTextField(
                                  //   hintText: AppStrings.password,
                                  //   controller: _passwordController,
                                  //   focusNode: _passwordFocus,
                                  //   inputAction: TextInputAction.done,
                                  //   inputType: TextInputType.visiblePassword,
                                  //   prefixIcon: Icons.lock,
                                  //   isPassword: true,
                                  //   onSubmit: (String text) {},
                                  // ),
                                  // 15.h.heightBox,
                                  Align(
                                    alignment: Alignment.centerLeft,
                                    child: TextButton(
                                      onPressed: () {
                                        AppStrings.isLoginPage = true;
                                        navigateTo(widget: const ForgetPasswordPhoneNumberScreen());
                                      },
                                      child: Text(
                                        LocaleKeys.forgotPassword.tr(),
                                        style: Theme.of(context).textTheme.bodySmall,
                                      ),
                                    ),
                                  ),
                                  35.h.heightBox,
                                  state is LoginLoadingState
                                  // ? SpinKitDoubleBounce(color: Themes.colorApp9, size: 50.0.sp)
                                      ? UTI.loading()
                                      : CustomButton(
                                    buttonText: LocaleKeys.login.tr(),
                                    height: 48.h,
                                    fontSize: Dimensions.fontSizeLarge,
                                    onPressed: () {
                                      _login(cubit);
                                    },
                                  ),
                                  35.h.heightBox,
                                  // Row(
                                  //   mainAxisAlignment: MainAxisAlignment.center,
                                  //   children: [
                                  //     TextButton(
                                  //       onPressed: () {
                                  //         loginAsGust(context);
                                  //       },
                                  //       child: Text(
                                  //         LocaleKeys.LoginVisitor.tr(),
                                  //         style: Theme.of(context).textTheme.caption,
                                  //       ),
                                  //     ),
                                  //   ],
                                  // ),
                                  // 40.h.heightBox,
                                  // const Spacer(),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(
                                        LocaleKeys.dontHaveAccount.tr(),
                                        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                          fontSize: Dimensions.fontSizeSmall,
                                        ),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.of(context).pushNamed(AppConstants.signUpScreen);
                                        },
                                        child: Text(
                                          LocaleKeys.signUp.tr(),
                                          style: Theme.of(context).textTheme.bodySmall,
                                        ),
                                      ),
                                    ],
                                  ),
                                  20.h.heightBox,
                                ],
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }

  void loginAsGust(BuildContext context) {
    // Navigator.pop(context);
    print('AppStrings.isLoginPage ${AppStrings.isLoginPage}');
    if(Navigator.canPop(context)){
      print('AppStrings.isLoginPage ssss ${AppStrings.isLoginPage}');
      if(AppStrings.isLoginPage == true){
        AppStrings.isLoginPage = false;
        navigateAndFinish(widget: const AppLayout(index: 0),context: context);
      }else {
        AppStrings.isLoginPage = false;
        Navigator.pop(context);
      }
    }else {
      navigateAndFinish(widget: const AppLayout(index: 0),context: context);
    }
    // navigateTo(widget: const AppLayout(index: 0));
    // Navigator.of(context).pushNamed(AppConstants.appLayout);
  }

  void _login(AuthCubit cubit) {
    // navigateReplaceTo(widget: const VerifyEmailSuccessView());

    if (_formKey.currentState!.validate()) {
      // _formKey.currentState!.save();
      // cubit.loginFunction(context, phoneNumber: "${CloneSettings.loginPhoneCode}${_phoneController.text}", password: _passwordController.text);
      cubit.loginFunction(context, phoneNumber: _phoneController.text, password: _passwordController.text);
    }
  }

  void _handleLoginListener(BuildContext context, AuthState state) {
    if (state is LoginErrorState) {
      // customFlutterToast(state.error);
      // AwesomeDialog(
      //   context: context,
      //   dialogType: DialogType.warning,
      //   animType: AnimType.rightSlide,
      //   title: LocaleKeys.warning.tr(),
      //   btnOkText: LocaleKeys.ok.tr(),
      //   btnCancelText: LocaleKeys.cancel.tr(),
      //   // desc: LocaleKeys.mobileOrPasswordIsWrong.tr(),
      //   desc: state.error,
      //   btnCancelOnPress: () {},
      //   btnOkOnPress: () {},
      // ).show();
    } else if (state is LoginSuccessState) {
      // CustomFlutterToast(state.loginModel?.user?.token);
      // CustomFlutterToast(state.loginModel?.user?.userName);
      // CustomFlutterToast(state.loginModel?.user?.phoneNumber);
      // CustomFlutterToast(state.loginModel?.user?.userEmail);
      //  CacheHelper().setToken('${state.loginModel?.user?.token}');
      AuthRepo().setUserToken('${state.loginModel?.user?.token}');
      loginResponse = state.loginModel;
      CacheHelper.saveData(key: 'FirstName', value: '${state.loginModel?.user?.firstName}');
      CacheHelper.saveData(key: 'LastName', value: '${state.loginModel?.user?.lastName}');
      CacheHelper.saveData(key: 'Email', value: '${state.loginModel?.user?.email}');
      CacheHelper.saveData(key: 'UserId', value: '${state.loginModel?.user?.id}');
      CacheHelper.saveData(key: 'phone', value: '${state.loginModel?.user?.phoneNumber}');
      _clearFormData();

      loginResponse = state.loginModel;
      Navigator.pushNamedAndRemoveUntil(context, AppConstants.appLayout, (_) => false);
    }
  }

  void _clearFormData() {
    _phoneController.clear();
    _passwordController.clear();
  }

  Widget buildLoginImageItem() => SizedBox(
    // width: 150,
    height: 100,
    child: Image.asset("assets/images/splash.jpeg"),
  );
}
