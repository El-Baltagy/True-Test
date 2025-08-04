import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:shop/app/utils/app_palette.dart';

class InputTextFormField extends StatelessWidget {
  final String hintText;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final TextEditingController textEditingController;
  final Function(String) validator;
  final int maxLines;
  final int? maxLength;

  final FocusNode? focusNode;
  final Color? fillColor,styleColor;
  final String? errorText;

  final bool? readOnly;
  final FocusNode? nextFocusNode;
  final TextInputType? textInputType;
  final TextInputAction? inputAction;
  final bool secure;
  final void Function(String)? onChanged;
  final void Function(String?)? onSaved;
  final String? prefexTxt;
  final void Function()? onTap;
  final List<TextInputFormatter>? inputFormatters;

  const InputTextFormField({
    super.key,
    this.prefixIcon,
    this.prefexTxt,
    required this.hintText,
    required this.textEditingController,
    required this.validator,
    this.errorText,
    this.onSaved,
    this.suffixIcon,
    this.onTap,
    this.styleColor,
    this.fillColor,
    this.onChanged,
    this.readOnly,
    this.maxLines = 1,
    this.maxLength,
    this.focusNode,
    this.nextFocusNode,
    this.textInputType,
    this.inputAction,
    this.secure = false,
    this.inputFormatters,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: MediaQuery.of(context).size.width,
      child: TextFormField(
        inputFormatters: inputFormatters,
        controller: textEditingController,
        /// todo: add this because when on tap on screen close the Keyboard
        onTapOutside: (event) => FocusScope.of(context).unfocus(),
        onTap: onTap ?? (){},
        autovalidateMode: AutovalidateMode.onUserInteraction,
        textAlignVertical: TextAlignVertical.center,
        validator: (val) => validator(val!),
        maxLines: maxLines,
        focusNode: focusNode,
        maxLength: maxLength,
        onChanged: onChanged,
        onSaved: onSaved ?? (_){},
        onFieldSubmitted: (_) => FocusScope.of(context).requestFocus(nextFocusNode),
        keyboardType: textInputType,
        textInputAction: inputAction,
        enabled: readOnly,
        obscureText: secure,
        readOnly: readOnly ?? false,
        style:   TextStyle(color: styleColor ),
        decoration: InputDecoration(
        // labelStyle:  TextStyle(color: AppColor.success),
          hintText: hintText,
          hintStyle: const TextStyle(color: AppColor.lightBlack),
          filled: true,
          errorStyle: TextStyle(
            fontSize: 10.0,
          ),
          errorText: errorText,
          fillColor: fillColor ?? AppColor.lightPrimary,
          focusColor: AppColor.success,

          prefixIcon: prefixIcon,
          suffixIcon: suffixIcon,
          prefixText: prefexTxt,
          // contentPadding: EdgeInsets.zero,
          border: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(5.0)),
          disabledBorder: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(5.0)),
          enabledBorder: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(5.0)),
          focusedBorder: UnderlineInputBorder(borderSide: BorderSide.none, borderRadius: BorderRadius.circular(5.0)),
        ),
        // )
      ),
    );
  }
}
