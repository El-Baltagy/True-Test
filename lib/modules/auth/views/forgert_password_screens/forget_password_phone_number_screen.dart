import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/strings.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../../../ghanem_refactor/new_filter/screens/auth/change_password_screen.dart';
import '../../../../ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import '../../../puplic/widgets/custom_app_bar_widget2_.dart';
import '../../../puplic/widgets/custom_app_bar_widget_.dart';

class ForgetPasswordPhoneNumberScreen extends StatefulWidget {
  const ForgetPasswordPhoneNumberScreen({super.key});

  @override
  State<ForgetPasswordPhoneNumberScreen> createState() => _ForgetPasswordPhoneNumberScreenState();
}

class _ForgetPasswordPhoneNumberScreenState extends State<ForgetPasswordPhoneNumberScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _phoneController = TextEditingController();

  final bool _isLogin = loginResponse.isHaveToken;

  @override
  void initState() {
    print('AppStrings.isLoginPage ${AppStrings.isLoginPage}');
    if (_isLogin) _phoneController.text = loginResponse?.user?.email ?? '';
    super.initState();
  }

  void backScreen() {
    if(AppStrings.isLoginPage == true){
      navigateTo(widget: const LoginScreen());
    }else {
      navigateTo(widget: const ChangePasswordScreen());
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop)return;
        backScreen();
      },
      child: Scaffold(
        appBar: CustomAppBarWidget(
          title: LocaleKeys.forgotPassword.tr(), onTap: () => backScreen(),
        ),
        body: BlocBuilder<AuthCubit, AuthState>(
          builder: (context, state) {
            AuthCubit authCubit = BlocProvider.of<AuthCubit>(context);
            return Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    Column(
                      children: [
                        // CustomAppBarWidget2(
                        //   title: LocaleKeys.forgotPassword.tr(), onTap: () => backScreen(),
                        // ),
                        // Image.asset("assets/images/resetPassword.png"),
                        SvgPicture.asset("assets/images/svg/Reset password-rafiki.svg", height: 350),
                        // 15.heightBox,
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 5.w),
                          child: Text(LocaleKeys.pleaseEnterYorEmail.tr(),
                              textAlign: TextAlign.center,
                              style: AppTextStyles.poppinsRegular.copyWith(color: AppColor.black, fontWeight: FontWeight.w600)),
                        ),
                        25.heightBox,

                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 20.w),
                          child: TextFormField(
                            /// todo: add this because when on tap on screen close the Keyboard
                            onTapOutside: (event) => FocusScope.of(context).unfocus(),
                            controller: _phoneController,
                            // readOnly: _isLogin,
                            validator: (val) {
                              if (!ValidatorsImp.isValidEmail(val)) return LocaleKeys.enter_a_valid_email.tr();
                              return null;
                            },
                            decoration: InputDecoration(
                              prefixIcon: const Icon(Icons.email_outlined, color: AppColor.primary),
                              hintText: LocaleKeys.email.tr(),
                            ),
                            keyboardType: TextInputType.emailAddress,
                            textInputAction: TextInputAction.done,
                          ),
                          // InputTextFormField(
                          //   // prefexTxt: CloneSettings.staticCodeCountryPrefexTxt,
                          //   hintText: LocaleKeys.email.tr(),
                          //   textEditingController: _phoneController,
                          //   readOnly: _isLogin,
                          //   validator: (val) {
                          //     if (!ValidatorsImp.isValidEmail(val)) {
                          //       return LocaleKeys.enter_a_valid_email.tr();
                          //     } else {
                          //       return null;
                          //     }
                          //   },
                          //   textInputType: TextInputType.emailAddress,
                          //   inputAction: TextInputAction.next,
                          //   prefixIcon: const Icon(Icons.email_outlined, color: AppPalette.primary),
                          // ),
                        ),
                        15.heightBox,
                      ],
                    ),
                    30.heightBox,
                    if (!authCubit.forgetPasswordLoading)
                      Container()
                    else
                      const Center(
                        child: CircularProgressIndicator(
                          color: AppColor.primary,
                        ),
                      ),
                    30.heightBox,
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 15.w),
                      child: CustomButton(
                        buttonText: LocaleKeys.confirm.tr(),
                        height: 48.h,
                        fontSize: Dimensions.fontSizeLarge,
                        onPressed: () => confirm(context, authCubit),
                      ),
                    ),
                    10.heightBox,
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  void confirm(BuildContext context, AuthCubit cubit) async {
    if (_formKey.currentState!.validate()) {
      await cubit.forgetPasswordFunction(
        context,
        phoneNumber: _phoneController.text,
      );
      if (mounted) setState(() {});
    }
  }
}
