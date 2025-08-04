import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/change_image_profile.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/toggle_radio_button.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/app_layout/views/update_profile_v2/update_profile_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

class UpdateProfileV2 extends StatefulWidget {
  const UpdateProfileV2({super.key});

  @override
  State<UpdateProfileV2> createState() => _UpdateProfileV2State();
}

class _UpdateProfileV2State extends State<UpdateProfileV2> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final UpdateProfileViewModel _model = UpdateProfileViewModel(_refresh);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (v)async{
        if (v) return;
        _model.onTapBack();
      },
      child: AppBodyTemplateWidget(
        onBack: _model.onTapBack,
        title: LocaleKeys.profile.tr(),
        child: _model.isBodyBusy ? loadingWidget() : body(),
      ),
    );
  }

  Padding body() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: SingleChildScrollView(
        child: Form(
          key: _model.formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(child: profileImage()),
              box(),
              ...editUserInfo(),
              box(),
              buildChangePassword(),
              box(),
              ToggleRadioButton(onChange: _model.onChangeUserType, items: _model.userTypes, initValue: _model.initUserType),
              box(),
              if (_model.isShop) ...editShopInfo(),
              saveButton(),
              box(),
            ],
          ),
        ),
      ),
    );
  }

  Widget box() => const SizedBox(height: 15);

  Widget profileImage() => ChangeImageProfileWidget(oldImage: _model.initProfileImage, onChange: _model.onChangePhoto, initFile: _model.initFile);

  List<Widget> editUserInfo() => [
        textField(LocaleKeys.firstName.tr(),TextInputType.name, _model.controllers.firstName, _model.validateName2, _model.onChangeFirstName, Icons.person),
        box(),
        textField(LocaleKeys.lastName.tr(),TextInputType.name, _model.controllers.lastName, _model.validateName2, _model.onChangeLastName, Icons.person),
        box(),
        textField(
          LocaleKeys.mobileNumber.tr(),
          TextInputType.phone,
          _model.controllers.phoneName,
          _model.validateMobile,
          _model.onChangePhone,
          Icons.phone_android_outlined,
          true,
        ),
        box(),
        textFieldEmailWidget(LocaleKeys.email.tr(), _model.controllers.email,
            _model.validateEmail, _model.onChangeEmail, Icons.email_outlined),
        box(),
        buildPassword(),
      ];

  List<Widget> editShopInfo() => [
        textField(
            LocaleKeys.shopName.tr(), TextInputType.name,_model.controllers.shopName, _model.validateName, _model.onChangeShopName, Icons.shopping_basket_outlined),
        box(),
        InkWell(
          onTap: () => _model.onTapLocation(context),
          child: Row(
            children: [
              Expanded(
                  child: IgnorePointer(
                      child: textField(LocaleKeys.shopLocation.tr(), TextInputType.name,_model.controllers.shopLocation,
                          _model.validateNormal,
                          _model.onChangeShopLocation, Icons.location_on))),
              const SizedBox(width: 10),
              Container(
                height: 45.h,
                width: 60.h,
                decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
                child: const Icon(Icons.location_on_outlined, color: Colors.white),
              ),
            ],
          ),
        ),
        box(),
        textField(
            LocaleKeys.shopPhone.tr(), TextInputType.phone,_model.controllers.shopPhone, _model.validateMobile, _model.onChangeShopPhone, Icons.phone_android, true),
        box(),
      ];

  IgnorePointer buildPassword() {
    return IgnorePointer(
      child: TextFormField(
        initialValue: "********",
        decoration: const InputDecoration(
          prefixIcon: Icon(Icons.lock_open_rounded, color: AppColor.primary),
          suffixIcon: Icon(Icons.visibility_off, color: AppColor.primary),
        ),
      ),
    );
  }

  Widget buildChangePassword() => GestureDetector(
        onTap: _model.onTapChangePass,
        child: Row(
          children: [
            Text(
              "${LocaleKeys.changePassword.tr()} ${Localizations.localeOf(context).languageCode == "en" ? "?" : "؟"}",
              style: AppTextStyles.poppinsRegular,
            ),
          ],
        ),
      );

  Widget saveButton() => CustomButton(buttonText: LocaleKeys.save.tr(), onPressed: _model.onTapConfirm);

  Widget textField(String? label, TextInputType? keyboardType,TextEditingController controller, String? Function(String? value) validator, Function(String? value) onChange,
          IconData? icon,
          [bool isPhone = false]) =>
      TextFormField(
        /// todo: add this because when on tap on screen close the Keyboard
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        keyboardType: keyboardType,
        decoration: InputDecoration(
          label: Text(label ?? ''),
          prefixIcon: Icon(icon, color: AppColor.primary),
          prefixText: isPhone ? CloneSettings.staticCodeContry : null,
        ),
        controller: controller,
        validator: validator,
        onChanged: onChange,
      );

  Widget textFieldEmailWidget(String? label, TextEditingController controller, String? Function(String? value) validator, Function(String? value) onChange,
      IconData? icon) =>
      TextFormField(
        /// todo: add this because when on tap on screen close the Keyboard
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        readOnly: true,
        decoration: InputDecoration(
          label: Text(label ?? ''),
          prefixIcon: Icon(icon, color: AppColor.primary),
        ),
        controller: controller,
        validator: validator,
        onChanged: onChange,
      );

}
