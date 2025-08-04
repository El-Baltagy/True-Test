import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';

class CustomAppBarWidget2 extends StatelessWidget  {
  const CustomAppBarWidget2({super.key,required this.onTap,required this.title,this.backgroundColor, this.fontColor, this.iconColor, this.fontSize});

  final void Function()? onTap;
  final String? title;
  final double? fontSize;
  final Color? backgroundColor;
  final Color? fontColor;
  final Color? iconColor;

  @override
  Widget build(BuildContext context) {
    return
      Container(
        width: MediaQuery.of(context).size.width,
        height: 50.h,
        color: backgroundColor ?? AppColor.white,
        child: Row(
          children: [
            InkWell(
              onTap: onTap,
              child:   Icon(Icons.arrow_back_ios, size: 20.0, color: iconColor ?? AppColor.black),
            ),
            Expanded(
              child: Text(
                textAlign: TextAlign.center,
                title ?? "",
                style:   TextStyle(color: fontColor ?? AppColor.black,fontSize: fontSize ?? 13.sp),
              ),
            )
          ],
        ),
      );

  }

}
