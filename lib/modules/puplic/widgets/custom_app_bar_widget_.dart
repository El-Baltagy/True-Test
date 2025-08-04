import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/app/utils/styles.dart';

import '../../../translations/locale_keys.g.dart';

class CustomAppBarWidget extends StatelessWidget implements PreferredSizeWidget {
  @override
  final Size preferredSize;
  const CustomAppBarWidget({super.key,required this.onTap,required this.title,this.backgroundColor, this.fontColor, this.iconColor})
      : preferredSize = const Size.fromHeight(kToolbarHeight);

  final void Function()? onTap;
  final String? title;
  final Color? backgroundColor;
  final Color? fontColor;
  final Color? iconColor;
  @override
  Widget build(BuildContext context) {
    return AppBar(
      elevation: 0,
      iconTheme: Theme.of(context).iconTheme,
      backgroundColor: backgroundColor ?? AppColor.white,
      title: Text(
        title ?? "",
        style:   TextStyle(color: fontColor ?? AppColor.black),
      ),
      leading: InkWell(
        onTap: onTap,
        child:   Icon(Icons.arrow_back_ios, size: 20.0, color: iconColor ?? AppColor.black),
      ),
    );
  }

}
