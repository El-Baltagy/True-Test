import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/images.dart';
import 'package:shop/modules/auth/business_logic/auth_cubit/auth_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/modules/auth/views/forgert_password_screens/forget_password_phone_number_screen.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import '../../../../modules/puplic/widgets/custom_button.dart';
import '../../../../modules/puplic/widgets/custom_text_field.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../puplic/widgets/custom_app_bar_widget2_.dart';
import '../../puplic/widgets/custom_app_bar_widget_.dart';

class AddNewPassword extends StatefulWidget {
  const AddNewPassword({super.key});

  @override
  State<AddNewPassword> createState() => _AddNewPasswordState();
}

class _AddNewPasswordState extends State<AddNewPassword> {
  final FocusNode _passwordFocus = FocusNode();

  final TextEditingController _passwordController = TextEditingController();

  late final AuthCubit authCubit = AuthCubit.get(context);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop) return;
        navigateTo(widget: const ForgetPasswordPhoneNumberScreen());
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: CustomAppBarWidget(
          title: LocaleKeys.forgetPassword.tr(), onTap: () => navigateTo(widget: const ForgetPasswordPhoneNumberScreen()),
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
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minHeight: 500.h),
                    child: IntrinsicHeight(
                      child: Column(
                        children: [
                          Image.asset(
                            Images.addNewPass,
                            height: 100.h,
                            // width: 239.w,
                          ),
                          40.heightBox,
                          Text(
                            LocaleKeys.enterNewPassword.tr(),
                            style: AppTextStyles.poppinsRegular.copyWith(
                              fontSize: Dimensions.fontSizeLarge,
                              color: Colors.black,
                            ),
                            textAlign: TextAlign.center,
                          ),
                          38.heightBox,
                          CustomTextField(
                            hintText: LocaleKeys.password.tr(),
                            controller: _passwordController,
                            focusNode: _passwordFocus,
                            inputAction: TextInputAction.done,
                            inputType: TextInputType.visiblePassword,
                            prefixIcon: Icons.lock,
                            isPassword: true,
                            onSubmit: (String text) {},
                          ),
                          // const Spacer(),
                          SizedBox(height: 50.h,),
                          if (loading)
                            UTI.loading()
                          else
                            CustomButton(
                              buttonText: LocaleKeys.save.tr(),
                              height: 45.h,
                              fontSize: Dimensions.fontSizeLarge,
                              onPressed: () async {
                                loading = true;
                                setState(() {});
                                await authCubit.resetPasswordFunction(context, password: _passwordController.text);
                                loading = false;
                                if(mounted )setState(() {});

                                // Navigator.popAndPushNamed(
                                //   context,
                                //   AppConstants.loginScreen,
                                // );
                              },
                            )
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            headerSliverBuilder: (BuildContext context, bool innerBoxIsScrolled) {
              return <Widget>[];
            },
          ),
        ),
      ),
    );
  }

  bool loading = false;
}
