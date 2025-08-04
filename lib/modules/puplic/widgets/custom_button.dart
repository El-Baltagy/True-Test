import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../../ghanem_refactor/new_filter/widgets/ticker_widget.dart';

class CustomButton extends StatelessWidget {
  final Function()? onPressed;
  final String buttonText;
  final EdgeInsets? margin;
  final double? height;
  final double? width;
  final double? fontSize;
  final IconData? icon;
  final String? svgIcon;
  final Color? bgColor;
  final bool withBorder;

  const CustomButton({
    super.key,
    this.onPressed,
    required this.buttonText,
    this.margin,
    this.width,
    this.height,
    this.fontSize,
    this.icon,
    this.svgIcon,
    this.bgColor,
    this.withBorder = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
        width: width,
        height: height ?? 45.h,
        padding: withBorder ? const EdgeInsets.all(1) : null,
        decoration: withBorder ? BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(5)) : null,
        child: Padding(
          padding: margin ?? EdgeInsets.zero,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
                backgroundColor: withBorder ? Colors.white : bgColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(5.0),
                )),
            onPressed: onPressed,
            child: Row(mainAxisAlignment: MainAxisAlignment.center, children: <Widget>[
              icon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: 0),
                      child: Icon(
                        icon,
                        color: Colors.white,
                        size: 22.sp,
                      ),
                    )
                  : const SizedBox(),
              svgIcon != null
                  ? Padding(
                      padding: EdgeInsets.only(right: Dimensions.paddingSizeExtraSmall),
                      child: SizedBox(
                        height: 22.sp,
                        width: 22.sp,
                        child: SvgPicture.asset(svgIcon!, fit: BoxFit.scaleDown, color: AppColor.white),
                      ),
                    )
                  : const SizedBox(),
              TickerWidget(
                txt: buttonText,
                fontSize: Dimensions.fontSizeSemiSmall,
                textStyle: AppTextStyles.poppinsRegular.copyWith(
                  color: withBorder ? Colors.black : Colors.white,
                  fontSize: fontSize ?? Dimensions.fontSizeDefault,
                ),
              ),
            ]),
          ),
        ));
  }
}
