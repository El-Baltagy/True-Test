import 'package:flutter/material.dart';
import 'package:shop/app/utils/uti/show_hide_password.dart';

import '../../services/shared_methods.dart';
import 'clear_text.dart';

abstract class UTI {
  static Widget unFocus({Widget? child}) => GestureDetector( onTap: unFocusKeyboard, child: child);

  static Widget clearTextField(TextEditingController controller,{void Function()? onTap}) =>
      ClearTextFieldWidget(controller: controller,onTap: onTap ,);

  static Widget showHidePassword({required Function(bool isPasswordShow) onChange}) => ShowHidePasswordWidget(onChange: onChange);
}
