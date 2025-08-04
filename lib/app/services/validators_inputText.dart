import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/translations/locale_keys.g.dart';

  class ValidatorsInputText {


    String? errorTextEmail;
    String? errorTextPassword;

    void validateEmail(String value) {
      if (value.isEmpty) {
        errorTextEmail = LocaleKeys.enter_a_valid_email.tr();
      } else if (!ValidatorsImp.isValidEmail(value)) {
        errorTextEmail = LocaleKeys.enter_a_valid_email.tr();
      } else {
        errorTextEmail = null;
      }
    }

    void validatePassword(String value) {
      if (value.isEmpty) {
        errorTextPassword = LocaleKeys.enterYourPassword.tr();
      } else if (value.length < 6) {
        errorTextPassword = LocaleKeys.enterValidPassword.tr();
      } else if (!ValidatorsImp.isValidPassword(value)) {
        errorTextPassword = LocaleKeys.enterValidPassword.tr();
      } else {
        errorTextPassword = null;
      }
    }


    String? errorTextMassage;

    void validateEmailAccess(String value) {
      if (value.isEmpty) {
        errorTextMassage = LocaleKeys.enter_a_valid_email.tr();
      } else if (!ValidatorsImp.isValidEmail(value)) {
        errorTextMassage = LocaleKeys.enter_a_valid_email.tr();
      } else {
        errorTextMassage = null;
      }
    }



    void validateTextInput(String value) {
      if (value.isEmpty) {
        errorTextMassage = LocaleKeys.enter_a_valid_email.tr();
      }else if (ValidatorsImp.isValidName(value)) {
        errorTextMassage = LocaleKeys.chooseProductName.tr();
      } else {
        errorTextMassage = null;
      }
    }

    void validateTextInputs(String value) {
      if (value.isEmpty) {
        errorTextMassage = LocaleKeys.enter_a_valid_email.tr();
      }  else {
        errorTextMassage = null;
      }
    }

    void validPhoneNumberTextInput(String value) {
      if (value.isEmpty) {
        errorTextMassage = LocaleKeys.chooseProductName.tr();
      }else if (ValidatorsImp.isValidPhoneNumber(value)) {
        errorTextMassage = LocaleKeys.enter_a_valid_phone.tr();
      } else {
        errorTextMassage = null;
      }
    }


}
