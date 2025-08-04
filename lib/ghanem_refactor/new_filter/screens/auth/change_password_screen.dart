import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/business_logic/profile_cubit/profile_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/modules/app_layout/views/update_profile_v2/update_profile_v2.dart';
import 'package:shop/modules/auth/views/forgert_password_screens/forget_password_phone_number_screen.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';
import 'package:shop/app/utils/images.dart';

import '../../../../app/utils/strings.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget2_.dart';
import '../../../../modules/puplic/widgets/custom_app_bar_widget_.dart';

class ChangePasswordScreen extends StatefulWidget {
  const ChangePasswordScreen({super.key});

  @override
  State<ChangePasswordScreen> createState() => _ChangePasswordScreenState();
}

class _ChangePasswordScreenState extends State<ChangePasswordScreen> {
  final TextEditingController _newPasswordController = TextEditingController();

  final TextEditingController _oldPasswordController = TextEditingController();

  var formKey = GlobalKey<FormState>();

  @override
  void dispose() {
    // TODO: implement dispose
    _newPasswordController.dispose();
    _oldPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if (didPop) return;
        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const UpdateProfileV2()));
      },
      child: Scaffold(
        extendBodyBehindAppBar: true,
        appBar: CustomAppBarWidget(
          title: LocaleKeys.changePassword.tr(), onTap: () => Navigator.of(context).pop(),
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
                  child: BlocBuilder<ProfileCubit, ProfileState>(
                    builder: (context, state) {
                      ProfileCubit profileCubit = ProfileCubit.get(context);
                      return ConstrainedBox(
                        constraints: BoxConstraints(minHeight: 500.h),
                        child: IntrinsicHeight(
                          child: Form(
                            key: formKey,
                            child: Column(
                              children: [
                                Image.asset(
                                  Images.addNewPass,
                                  height: 100.h,
                                  // width: 239.w,
                                ),
                                40.heightBox,
                                Text(
                                  LocaleKeys.enterYourPassword.tr(),
                                  style: AppTextStyles.poppinsRegular.copyWith(
                                    fontSize: Dimensions.fontSizeLarge,
                                    color: Colors.black,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                                38.heightBox,
                                InputTextFormField(
                                  hintText: LocaleKeys.oldPassword.tr(),
                                  textEditingController: _oldPasswordController,
                                  validator: (val) {
                                    if (val!.isNotEmpty) {
                                      if (val.length < 6) {
                                        return LocaleKeys.password_is_too_short.tr();
                                      } else {
                                        return null;
                                      }
                                    } else {
                                      return LocaleKeys.mustNotEmpty.tr();
                                    }
                                  },
                                  textInputType: TextInputType.text,
                                  secure: profileCubit.showOldPassword,
                                  suffixIcon: InkWell(
                                      onTap: () {
                                        profileCubit.toggleOldPassword();
                                      },
                                      child: Icon(
                                        profileCubit.showOldPassword ? Icons.visibility : Icons.visibility_off,
                                        color: AppColor.black,
                                      )),
                                  inputAction: TextInputAction.done,
                                  prefixIcon: const Icon(Icons.lock, color: AppColor.primary),
                                ),
                                15.heightBox,
                                InputTextFormField(
                                  hintText: LocaleKeys.newPassword.tr(),
                                  textEditingController: _newPasswordController,
                                  validator: (val) {
                                    if (val!.isNotEmpty) {
                                      if (val.length < 6) {
                                        return LocaleKeys.password_is_too_short.tr();
                                      } else {
                                        return null;
                                      }
                                    } else {
                                      return LocaleKeys.mustNotEmpty.tr();
                                    }
                                  },
                                  textInputType: TextInputType.text,
                                  secure: profileCubit.showNewPassword,
                                  suffixIcon: InkWell(
                                      onTap: () {
                                        profileCubit.toggleNewPassword();
                                      },
                                      child: Icon(
                                        profileCubit.showNewPassword ? Icons.visibility : Icons.visibility_off,
                                        color: AppColor.black,
                                      )),
                                  inputAction: TextInputAction.done,
                                  prefixIcon: const Icon(Icons.lock, color: AppColor.primary),
                                ),
                                35.heightBox,
                                state is updateChangePasswordLoadingState
                                    ? const CircularProgressIndicator(
                                        color: AppColor.primary,
                                      )
                                    : Container(),
                                25.heightBox,
                                GestureDetector(
                                  onTap: () {
                                    AppStrings.isLoginPage = false;
                                    navigateTo(widget: const ForgetPasswordPhoneNumberScreen());
                                  },
                                  child: Text(
                                    LocaleKeys.forgetPassword.tr(),
                                    style: AppTextStyles.poppinsRegular.copyWith(
                                      fontSize: Dimensions.fontSizeLarge,
                                      color: AppColor.primary,
                                    ),
                                    textAlign: TextAlign.center,
                                  ),
                                ),
                                15.heightBox,
                                const Spacer(),
                                CustomButton(
                                  buttonText: LocaleKeys.save.tr(),
                                  height: 45.h,
                                  fontSize: Dimensions.fontSizeLarge,
                                  onPressed: () async {
                                    if (formKey.currentState!.validate()) {
                                      print('new password');
                                      print(_newPasswordController.text);
                                      print('old password');
                                      print(_oldPasswordController.text);

                                      bool res = await profileCubit.changePassword(context, _newPasswordController.text, _oldPasswordController.text);
                                      print("res is $res");
                                      if (res) {
                                        Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context) => const UpdateProfileV2()));
                                      }
                                    }
                                  },
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    },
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
}
