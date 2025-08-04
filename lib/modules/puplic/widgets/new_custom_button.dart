import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../app/utils/styles.dart';

class NewCustomButton extends StatelessWidget {
    NewCustomButton({Key? key, required this.title, required this.onTap,this.height,
    this.isText,this.colorCircularProgress,this.widthButton,this.fontSize,this.borderRadius,
    required this.color, required this.fontColor, required this.borderColor}) : super(key: key);

  final String title;
  final void Function()? onTap;
  final Color? fontColor;
  final Color? color;
  final double? fontSize;
  final double? height;
  final Color borderColor;
  final Color? colorCircularProgress;
  final double? widthButton;
  final double? borderRadius;
  bool? isText = true;

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width * 0.024;
    return InkWell(
      onTap: onTap,
      child: Card(
          color: color,
          elevation: 1,
          shape: RoundedRectangleBorder(side: BorderSide(color: borderColor, width: 0.6),
              borderRadius: BorderRadius.circular(borderRadius ?? 11)),
          child: SizedBox(
            width: widthButton ?? width * 19.5,
            height: height ?? 50,
            child: isText == true ? Center(
              child: Text(
                title,
                textAlign: TextAlign.center,
                style: TextStyle(color: fontColor,
                    fontSize: fontSize ?? 17.5, fontWeight: FontWeight.normal, fontFamily: Fonts.poppins),
              ),
            ) :
              SizedBox(
                width: 25,height: 25,
                child: CircularProgressIndicator(color: colorCircularProgress ??AppColor.white)),
          )),
    );
  }
}
