import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/app_palette.dart';

class ProductStar extends StatefulWidget {
  final bool isSelect;

  const ProductStar({super.key, required this.isSelect});


  @override
  State<ProductStar> createState() => _ProductStarState();
}

class _ProductStarState extends State<ProductStar> {
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 30.h,
      width: 30.h,
      child: Card(
        shadowColor: AppColor.white,
        elevation: 2.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        color: AppColor.white,
        child: AppLocalStorage.token == null
            ? const Icon(
          Icons.star_border,
          color: AppColor.primary,
        )
            : Icon(
          widget.isSelect ? Icons.star : Icons.star_border,
          color: AppColor.primary,
        ),
      ),
    );
  }
}
