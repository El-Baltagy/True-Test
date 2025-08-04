import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/services.dart';
import 'package:shop/translations/locale_keys.g.dart';

abstract class InputFormatter {
  static List<TextInputFormatter>? phone = [FilteringTextInputFormatter.digitsOnly];
  // static List<TextInputFormatter>? phone = [FilteringTextInputFormatter.allow(r'^[0-9]{10}$')];
  // static List<TextInputFormatter>? name = [FilteringTextInputFormatter.allow(RegExp(r'^[a-zA-Z\u0600-\u06FF]*$'))];
  // static List<TextInputFormatter>? name = [FilteringTextInputFormatter.deny(RegExp(r'^[0-9 ]*$'))];
  static List<TextInputFormatter>? name = [];
}

abstract class ValidatorsImp {
  static int maxNameLength = 20;
  static int maxPasswordLength = 32;
  static int minPasswordLength = 8;



  // ---------------------- email ----------------------

  static String? validateInput(String? email) {
    if (email?.isEmpty ?? true) return LocaleKeys.enter_a_valid_email.tr(); //
    // Check if the email matches a basic email pattern
    final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    if(emailRegex.hasMatch(email??'')) return LocaleKeys.enter_a_valid_email.tr();
    return null;
  }

  static bool isValidEmail(String? email) {
    if (email?.isEmpty ?? true) return false; //
    // Check if the email matches a basic email pattern
    final RegExp emailRegex = RegExp(r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$');
    return emailRegex.hasMatch(email??'');
  }

  // ---------------------- password ----------------------
  static bool isValidPassword(String? password) {
    if (password?.isEmpty ?? true) return false; // Check if the string is not empty
    // Check if the password meets the criteria
    final bool hasUppercase = password!.contains(RegExp(r'[A-Z]'));
    final bool hasLowercase = password.contains(RegExp(r'[a-z]'));
    final bool hasDigits = password.contains(RegExp(r'[0-9]'));
    final bool hasSpecialCharacters = password.contains(RegExp(r'[!@#$%^&*(),.?":{}|<>]'));
    final bool hasMinLength = password.length >= minPasswordLength; // Adjust the minimum length as needed
    final bool hasMaxLength = password.length <= maxPasswordLength; // Adjust the maximum length as needed

    return  hasMinLength && hasMaxLength;
  }

  // ---------------------- phone ----------------------
  static bool isValidPhoneNumber(String? phoneNumber) {
    if (phoneNumber?.isEmpty ?? true) return false; // Check if the string is not empty
    // Check if the string is exactly 10 characters long and contains only English numbers
    final RegExp phoneNumberRegex = RegExp(r'^[0-9\u0660-\u0669]{8,12}$');
    return phoneNumberRegex.hasMatch(phoneNumber!);
  }

  // ---------------------- name ----------------------
  static bool isValidName(String? firstName) {
    if (firstName?.isEmpty ?? true) return false; // Check if the string is not empty
    if (firstName!.length > maxNameLength) return false; // Check is less than 20

    // Check if the string contains only letters
    final RegExp nameRegex = RegExp(r'^(?! +$)[a-zA-Z\u0600-\u06FF\s]+$');
    // final RegExp nameRegex = RegExp(r'^(?! +$)[A-Za-z\s]+$');
    // final RegExp nameRegex = RegExp(r'^[a-zA-Z]+$');
    return nameRegex.hasMatch(firstName);
  }

  static  String? isEmptyField(context,String? val){
    if (val == null || val.isEmpty) return LocaleKeys.chooseProductName.tr();
    return null;
  }

  // ---------------------- pin code ----------------------
  static String? validatePinCode(String? field) {
    RegExp pinRegex = RegExp(r'^[0-9]{4}$');

    if (field?.isEmpty ?? true) return 'fieldRequired';

    if (!pinRegex.hasMatch(field!)) return 'pinCodeValidation';

    return null;
  }
}
