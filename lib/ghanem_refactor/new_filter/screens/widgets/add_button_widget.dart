import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class AddButtonWidget extends StatelessWidget {
  final Widget child;
  final void Function()? onTap;
  final Color? colorBackground;
  const AddButtonWidget({super.key, required this.child,   this.onTap,  this.colorBackground});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        height: 40.r,
        width: 40.r,
        child: Material(
          color: colorBackground??AppColor.primary,
          shadowColor: AppColor.shadowColor2,
          elevation: 3.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
          ),
          child: child,
        ),
      ),
    );
  }
}
