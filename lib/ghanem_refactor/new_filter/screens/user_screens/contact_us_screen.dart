import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';
import 'package:shop/ghanem_refactor/business_logic/contact_us_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/contact_us_widgets/contact_avatar.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/input_text_form_field.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';

import 'package:shop/ghanem_refactor/new_filter/widgets/widget_custom.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';

class ContactUsScreen extends StatefulWidget {
  const ContactUsScreen({super.key});

  @override
  State<ContactUsScreen> createState() => _ContactUsScreenState();
}

class _ContactUsScreenState extends State<ContactUsScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  final TextEditingController _nameController = TextEditingController();

  final TextEditingController _emailController = TextEditingController();

  final TextEditingController _messageController = TextEditingController();


  Timer? timer;

  @override
  void dispose() {
    // TODO: implement dispose
    timer?.cancel();
    super.dispose();
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _emailController.text = loginResponse?.user?.email??'';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      body: CustomAppBar(
        onTap: () {
          Navigator.pop(context);
        },
        title: LocaleKeys.contactUs.tr(),
        widgetCustom: BlocConsumer<ContactUsCubit, ContactUsState>(
          listener: (BuildContext context, ContactUsState state) {
            _handleContactUsListener(context, state);
          },
          builder: (BuildContext context, ContactUsState state) {
            ContactUsCubit cubit = ContactUsCubit.get(context);
            return Stack(
              children: [
                //   ContactUsBackground(),
                Align(
                  child: Padding(
                    padding: EdgeInsets.only(
                      top: Dimensions.paddingSizeLarge,
                      left: Dimensions.paddingSizeExtraLarge,
                      right: Dimensions.paddingSizeExtraLarge,
                      bottom: Dimensions.paddingSizeDefault,
                    ),
                    child: Column(
                      children: [
                        Expanded(
                            child: SingleChildScrollView(
                          child: Form(
                            key: _formKey,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const ContactAvatar(),
                                10.heightBox,
                                // const ContactHintWidget(),
                                // 15.heightBox,
                                Card(
                                  shadowColor: AppColor.white,
                                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(Dimensions.radiusSmall)),
                                  elevation: 3,
                                  child: Padding(
                                    padding: EdgeInsets.all(5.sp),
                                    child: Column(
                                      children: [
                                        15.heightBox,
                                        InputTextFormField(
                                          hintText: LocaleKeys.email.tr(),
                                          textEditingController: _emailController,
                                          validator: (val) {
                                            if (!ValidatorsImp.isValidEmail(val)) {
                                              return LocaleKeys.enter_a_valid_email.tr();
                                            } else {
                                              return null;
                                            }
                                          },
                                          // focusNode: _firstNameFocus,
                                          // nextFocusNode: _lastNameFocus,
                                          textInputType: TextInputType.emailAddress,
                                          inputAction: TextInputAction.next,
                                        ),
                                        // 20.heightBox,
                                        // InputTextFormField(
                                        //   hintText: LocaleKeys.email.tr(),
                                        //   textEditingController: _emailController,
                                        //   validator: (val) {
                                        //     if (!RegExp(r"^[a-zA-Z0-9.a-zA-Z0-9.!#$%&'*+-/=?^_`{|}~]+@[a-zA-Z0-9]+\.[a-zA-Z]+").hasMatch(val)) {
                                        //       return LocaleKeys.enter_a_valid_email.tr().toString();
                                        //     } else {
                                        //       return null;
                                        //     }
                                        //   },
                                        //   // focusNode: _emailFocus,
                                        //   // nextFocusNode: _passwordFocus,
                                        //   textInputType: TextInputType.emailAddress,
                                        //   inputAction: TextInputAction.next,
                                        // ),
                                        20.heightBox,
                                        InputTextFormField(
                                          hintText: LocaleKeys.message.tr(),
                                          textEditingController: _messageController,
                                          validator: (val) {
                                            if (val!.length <= 3 || val.length >= 1000) {
                                              return LocaleKeys.enterValidMessage.tr();
                                            } else {
                                              return null;
                                            }
                                          },
                                          // focusNode: _firstNameFocus,
                                          // nextFocusNode: _lastNameFocus,
                                          maxLines: 4,
                                          textInputType: TextInputType.name,
                                          inputAction: TextInputAction.next,
                                        ),
                                        20.heightBox,
                                      ],
                                    ),
                                  ),
                                ),
                                35.heightBox,
                                state is LoadingContactUs
                                    ? UTI.loading()
                                    : CustomButton(
                                  buttonText: LocaleKeys.send.tr(),
                                  onPressed: () => send(cubit),
                                  height: 48.h,
                                  fontSize: Dimensions.fontSizeLarge,
                                ),
                              ],
                            ),
                          ),
                        )),

                        // if (state is LoadingContactUs)
                        //   SpinKitDoubleBounce(
                        //     color: Themes.colorApp13,
                        //     size: 50.0.sp,
                        //   )
                        // else
                        //   Container(),
                        // 15.heightBox,

                      ],
                    ),
                  ),
                ),
              ],
            );
          },
        ), //todo appLayoutState: state,
      ),
    );
  }

  void _handleContactUsListener(BuildContext context, ContactUsState state) {
    if (state is ErrorContactUs) {
       ToastManager.normal(state.error);
    } else if (state is SuccessContactUs) {
      if (state.responseModel.message != null)  ToastManager.success(state.responseModel.message!);
      _clearFormData();
      Navigator.pushNamedAndRemoveUntil(context, AppConstants.appLayout, (_) => false);
    }
  }

  void _clearFormData() {
    _nameController.clear();
    _emailController.clear();
    _messageController.clear();
  }

  void send(ContactUsCubit cubit) {
    cubit.sendContactUsData(context, name: _nameController.text, email: _emailController.text, message: _messageController.text);
  }
}
