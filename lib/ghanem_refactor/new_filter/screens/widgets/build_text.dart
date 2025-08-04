import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/utils/app_constants_proxy.dart';

class BuildTextWidget extends StatelessWidget {
  const BuildTextWidget({super.key,this.txt,this.center = false,this.color =AppConstants.txtColor,this.fontSize,this.fontWeight = FontWeight.w600,this.underline = false});
  final String? txt;
  final Color? color;
  final double? fontSize;
  final FontWeight? fontWeight;
  final bool? underline;
  final bool? center;
  @override
  Widget build(BuildContext context) {
    return AutoSizeText(
      txt!,
      textAlign: center == true ?TextAlign.center : TextAlign.start,
maxLines: 2,
      overflow: TextOverflow.ellipsis,
      minFontSize: 8,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontWeight: fontWeight,
        decoration: underline == true ? TextDecoration.underline : TextDecoration.none
      ),
    );
  }
}
