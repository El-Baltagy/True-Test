import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

class RowButton extends StatelessWidget {
  final String title;
  final String imgUrl;
  final Function()? onTap;
  const RowButton({super.key, required this.title, required this.imgUrl, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        // border: border,
        color: AppColor.white,
        boxShadow: const [
          BoxShadow(
            color: AppColor.shadowColor2,
            spreadRadius: 0.7,
            blurRadius: 3,
            offset: Offset(0, 2), // changes position of shadow
          ),
        ],
      ),
      margin: EdgeInsets.symmetric(
          horizontal: Dimensions.paddingSize, vertical: Dimensions.paddingSmall),
      child: ListTile(
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios,
            size: 22.0, color: AppColor.black),
        leading: CachedNetworkImage(
            imageUrl: imgUrl,
            height: 24.sp,
            width: 24.sp,
            fit: BoxFit.cover),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(Dimensions.radiusDefault),
        ),
      ),
    );
  }
}
