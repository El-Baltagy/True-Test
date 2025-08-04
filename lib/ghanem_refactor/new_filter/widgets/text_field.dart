
 import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';

class DefaultInPutTextFormField extends StatefulWidget {
  String? hintText,label;
  Widget? prefixIcon;
  Widget? suffixIcon;
  TextEditingController? controller;
  String? Function(String?)? validator;
  void Function()? onTap;
  int? maxLines;
  int? maxLength;
  FocusNode? focusNode;
  Color? fillColor;
  bool? readOnly;
  FocusNode? nextFocusNode;
  TextInputType? keyboardType;
  TextInputAction? inputAction;
  bool secure;
  final void Function(PointerDownEvent)? onTapOutside;
  Color? hintColor;
  bool? autofocus;
  bool? enabled;
  TextAlign textAlign;
  double? fontSize,height;

  final Iterable<String>? autofillHints;
  void Function(String)? onChanged;
  void Function(String)? onFieldSubmitted;
    List<TextInputFormatter>? inputFormatters;
    final InputBorder? border,errorBorder;
    final  AutovalidateMode? autovalidateMode;
  DefaultInPutTextFormField({
    super.key,
    this.prefixIcon,
    this.onTapOutside,
      this.hintText,
       this.controller,
      this.validator,
    this.autofillHints,
    this.errorBorder,
    this.autovalidateMode,
    this.suffixIcon,
    this.border,
    this.fillColor,
    this.hintColor,
    this.textAlign = TextAlign.start,
    this.autofocus,
    this.enabled,
    this.onChanged,
    this.onFieldSubmitted,
    this.readOnly,
    this.height,
    this.onTap,
    this.maxLines = 1,
    this.maxLength,
    this.fontSize,
    this.focusNode,
    this.nextFocusNode,
    this.keyboardType,
    this.inputFormatters,
    this.inputAction,
    this.secure = false,
  });

  @override
  State<DefaultInPutTextFormField> createState() => _DefaultInPutTextFormFieldState();
}

class _DefaultInPutTextFormFieldState extends State<DefaultInPutTextFormField> {



  @override
  Widget build(BuildContext context) {
    return TextFormField(

      autofillHints:widget.autofillHints ,
      autovalidateMode: widget.autovalidateMode?? AutovalidateMode.onUserInteraction,
      controller: widget.controller,
      onTap: widget.onTap,

      autofocus: widget.autofocus ?? false,
      enabled: widget.enabled,
      inputFormatters: widget.inputFormatters,
      textAlign: widget.textAlign,
      textAlignVertical: TextAlignVertical.center,
      validator: widget.validator,
      maxLines: widget.maxLines,
      style: TextStyle(color:AppColor.black,fontSize: widget.fontSize??12.5.sp ),
      focusNode: widget.focusNode,
      maxLength: widget.maxLength,
      onChanged: widget.onChanged,
      onFieldSubmitted: (txt) {
        FocusScope.of(context).requestFocus(widget.nextFocusNode);
        widget.onFieldSubmitted!(txt);
      },
      keyboardType: widget.keyboardType,
      textInputAction: widget.inputAction,
      obscureText: widget.secure,

      readOnly: widget.readOnly ?? false,
      onTapOutside: widget.onTapOutside?? (event) => FocusScope.of(context).unfocus()  ,
        decoration: InputDecoration(
          enabledBorder: widget.border??OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColor.grey), // Grey border when not focused
          ),
            errorBorder:widget.errorBorder  ,
          focusedBorder: widget.border??OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: AppColor.grey), // Grey border when focused
          ),
            hintStyle: TextStyle(color: widget.hintColor?? AppColor.grey,
            // hintStyle: TextStyle(color: widget.hintColor?? Colors.grey ,
                fontSize: widget.fontSize??12.5.sp ),
            labelStyle: TextStyle(color: widget.hintColor?? AppColor.grey ,
                fontSize: widget.fontSize??12.5.sp  ),
          fillColor:widget.fillColor??Colors.white ,
            hintText:widget.label==null? widget.hintText:null,
          label:widget.label==null?null:Text(widget.label!) ,
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          prefixIcon:widget.prefixIcon
            ,suffixIcon:widget.suffixIcon
        )
      // decoration: InputDecoration(
      //     hintText:widget.label==null? widget.hintText:null,
      // label:widget.label==null?null:Text(widget.label!) ,
      // border:widget.border ,
      //     enabledBorder: widget.border,
      //     errorBorder:widget.border ,
      //     focusedBorder:widget.border ,
      //     fillColor: widget.fillColor,
      //     hintStyle: TextStyle(color: widget.hintColor ?? AppColor.black ,
      //         fontSize: widget.fontSize ),
      //     prefixIcon: widget.prefixIcon,suffixIcon:widget.suffixIcon),
    );
  }
}
