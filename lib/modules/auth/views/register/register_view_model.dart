import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/services/base_view_model.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/translations/locale_keys.g.dart';

class RegisterViewModel extends BaseViewModel {
  RegisterViewModel(super._refresh);

// ============= vars ==========

// ============= init ==========
  void init() {
    // setBusy("body");
  }

// ============= data ==========
  bool get isBodyBusy => isLoading("body");

// ============= validations ==========
  String? validateFirstName(String? txt) => ValidatorsImp.isValidName(txt) ? null : LocaleKeys.enter_a_valid_name.tr();

  String? validateLastName(String? txt) => ValidatorsImp.isValidName(txt) ? null : LocaleKeys.enter_a_valid_name.tr();

  String? validateMobile(String? txt) => ValidatorsImp.isValidPhoneNumber(txt) ? null : LocaleKeys.enter_a_valid_phone.tr();

  String? validateEmail(String? txt) => ValidatorsImp.isValidEmail(txt) ? null : LocaleKeys.enter_a_valid_email.tr();

  String? validatePassword(String? txt) => ValidatorsImp.isValidPassword(txt) ? null : LocaleKeys.enterValidPassword.tr();

// ============= taps ==========
// ============= privet ==========
}
