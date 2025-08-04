import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/login_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/auth/verifi_email.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/translations/locale_keys.g.dart';
 import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';

import '../../../puplic/widgets/custom_app_bar_widget_.dart';
import 'register_view_model.dart';


class SignUPScreen extends StatefulWidget {
  const SignUPScreen({super.key});

  @override
  State<SignUPScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUPScreen> with SingleTickerProviderStateMixin {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final FocusNode _firstNameFocus = FocusNode();
  final FocusNode _lastNameFocus = FocusNode();
  final FocusNode _mobileFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  final FocusNode _passwordFocus = FocusNode();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();


    void _refresh() {
        if (mounted) setState(() {});
      }

      late final RegisterViewModel _model = RegisterViewModel(_refresh);

     @override
      void initState() {
        _model.init();
        super.initState();
      }

@override
  void dispose() {
    // TODO: implement dispose
  _firstNameController.dispose();
  _lastNameController.dispose();
  _mobileController.dispose();
  _emailController.dispose();
  _passwordController.dispose();
  _firstNameFocus.dispose();
  _lastNameFocus.dispose();
  _emailFocus.dispose();
  _passwordFocus.dispose();

  super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: CustomAppBarWidget(
        title: LocaleKeys.signUp.tr(), onTap: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        child: NestedScrollView(
          body: LayoutBuilder(
            builder: (BuildContext context, BoxConstraints constraints) {
              return SingleChildScrollView(
                padding: EdgeInsets.fromLTRB(
                  Dimensions.paddingSizeLarge,
                  Dimensions.paddingSizeExtraLarge,
                  Dimensions.paddingSizeLarge,
                  Dimensions.paddingSizeExtraLarge,
                ),
                child: BlocConsumer<AuthCubit, AuthState>(
                  listener: (BuildContext context, AuthState state) async {
                    _handleLoginListener(context, state);
                  },
                  builder: (BuildContext context, AuthState state) {
                    AuthCubit cubit = AuthCubit.get(context);
                    return ConstrainedBox(
                      constraints: BoxConstraints(minHeight: constraints.minHeight),
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: <Widget>[
                            // CustomAppBarWidget2(
                            //   title: LocaleKeys.signUp.tr(), onTap: () => Navigator.of(context).pop(),
                            // ),
                            10.heightBox,
                            buildLoginImageItem(),
                            20.heightBox,
                            RichText(
                              text: TextSpan(text: LocaleKeys.welComeShop.tr(), style: Theme.of(context).textTheme.displaySmall,
                                  children: [
                                    TextSpan(text: " ${LocaleKeys.appName.tr()}", style: Theme.of(context).textTheme.displaySmall?.copyWith(color: AppColor.primary)),
                                    const TextSpan(text: ' !'),
                                  ]),
                            ),
                            // 7.heightBox,
                            // Text(
                            //   LocaleKeys.keepDateSignUp.tr(),
                            //   style: Theme.of(context).textTheme.bodyText1,
                            // ),
                            25.heightBox,
                            InputTextFormField(
                              hintText: LocaleKeys.firstName.tr(),
                              textEditingController: _firstNameController,
                              validator:_model.validateFirstName,
                              // inputFormatters: InputFormatter.name,
                              focusNode: _firstNameFocus,
                              nextFocusNode: _lastNameFocus,
                              textInputType: TextInputType.text,
                              inputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.person, color: AppColor.primary),
                            ),
                            // CustomTextField(
                            //   // hintText: 'first name',
                            //   // controller: _firstNameController,
                            //   focusNode: _firstNameFocus,
                            //   nextFocus: _lastNameFocus,
                            //   inputType: TextInputType.text,
                            //   inputAction: TextInputAction.next,
                            //   prefixIcon: Icons.person,
                            // ),
                            16.heightBox,
                            InputTextFormField(
                              hintText: LocaleKeys.lastName.tr(),
                              textEditingController: _lastNameController,
                              // inputFormatters: InputFormatter.name,
                              validator:_model.validateLastName,
                              focusNode: _lastNameFocus,
                              nextFocusNode: _mobileFocus,
                              textInputType: TextInputType.text,
                              inputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.person, color: AppColor.primary),
                            ),
                            // CustomTextField(
                            //   hintText: 'last name',
                            //   controller: _lastNameController,
                            //   focusNode: _lastNameFocus,
                            //   nextFocus: _mobileFocus,
                            //   inputAction: TextInputAction.next,
                            //   inputType: TextInputType.text,
                            //   prefixIcon: Icons.person,
                            //   onSubmit: (String text) {},
                            // ),
                            16.heightBox,
                            // CustomTextField(
                            //   hintText: 'mobile number',
                            //   controller: _mobileController,
                            //   focusNode: _mobileFocus,
                            //   nextFocus: _emailFocus,
                            //   inputAction: TextInputAction.next,
                            //   inputType: TextInputType.number,
                            //   prefixIcon: Icons.phone_android,
                            //   onSubmit: (String text) {},
                            // ),
                            InputTextFormField(
                              prefexTxt: CloneSettings.staticCodeCountryPrefexTxt,
                              hintText: LocaleKeys.mobileNumber.tr(),
                              textEditingController: _mobileController,
                              inputFormatters: InputFormatter.phone,
                              validator: _model.validateMobile,
                              focusNode: _mobileFocus,
                              nextFocusNode: _emailFocus,
                              textInputType: TextInputType.phone,
                              inputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.phone_android, color: AppColor.primary),
                            ),
                            16.heightBox,
                            // CustomTextField(
                            //   hintText: 'Email',
                            //   controller: _emailController,
                            //   focusNode: _emailFocus,
                            //   nextFocus: _passwordFocus,
                            //   inputAction: TextInputAction.next,
                            //   inputType: TextInputType.emailAddress,
                            //   prefixIcon: Icons.email_outlined,
                            //   onSubmit: (String text) {},
                            // ),
                            InputTextFormField(
                              hintText: LocaleKeys.email.tr(),
                              textEditingController: _emailController,
                              validator: _model.validateEmail,
                              focusNode: _emailFocus,
                              nextFocusNode: _passwordFocus,
                              textInputType: TextInputType.emailAddress,
                              inputAction: TextInputAction.next,
                              prefixIcon: const Icon(Icons.email_outlined, color: AppColor.primary),
                            ),
                            16.heightBox,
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
                            InputTextFormField(
                              hintText: LocaleKeys.password.tr(),
                              textEditingController: _passwordController,
                              validator: _model.validatePassword,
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
                            28.heightBox,
                            state is RegisterLoadingState
                                ?
                            UTI.loading() : CustomButton(
                              buttonText: LocaleKeys.signUp.tr(),
                              height: 48.h,
                              fontSize: Dimensions.fontSizeLarge,
                              onPressed: () {
                                _register(cubit);
                              },
                            ),
                            25.heightBox,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  LocaleKeys.haveAccount.tr(),
                                  style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                                    fontSize: Dimensions.fontSizeSmall,
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {
                                    navigateAndFinish(widget: const LoginScreen(), context: context);

                                  },
                                  child: Text(
                                    LocaleKeys.login.tr(),
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
          headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
            return <Widget>[

            ];
          },
        ),
      ),
    );
  }

  void _register(AuthCubit cubit) async {
    String firstName = _firstNameController.text.trim();
    String lastName = _lastNameController.text.trim();
    String mobile = _mobileController.text.trim();
    String email = _emailController.text.trim();
    String password = _passwordController.text.trim();
    if (_formKey.currentState!.validate()) {
      cubit.registerFunction(context, firstName: firstName, lastName: lastName, email: email, phoneNumber: '${CloneSettings.loginPhoneCode}$mobile', password: password, cPassword: password);
    }
  }

  void _handleLoginListener(BuildContext context, AuthState state) {
    if (state is RegisterErrorState) {
      if(state.error != null) ToastManager.normal(state.error!);
    } else if (state is RegisterSuccessState) {
      if(state.responseModel?.message != null) ToastManager.normal(state.responseModel!.message!);
      _clearFormData();
      navigateAndFinish(widget: const VerifyEmailSuccessView(), context: context);
      // Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (context) => const VerificationCodeScreen()), (route) => false);
    }
  }

  void _clearFormData() {
    _firstNameController.clear();
    _lastNameController.clear();
    _mobileController.clear();
    _emailController.clear();
    _passwordController.clear();

  }

  Widget buildLoginImageItem() => SizedBox(
    // width: 150,
    height: 60,
    child: Image.asset("assets/images/splash.jpeg"),
  );
}
