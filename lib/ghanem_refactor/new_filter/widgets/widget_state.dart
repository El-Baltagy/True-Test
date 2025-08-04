import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';

Widget updateLine() => const LinearProgressIndicator(color: AppColor.primary, backgroundColor: Colors.transparent);

Widget loadingWidget([Color color = AppColor.primary]) =>  Center(child: CircularProgressIndicator(color: color));

Widget dataEmptyWidget({required String noData, required String imageName,double? width,double? height}) => Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(height: 35.h),
          SvgPicture.asset("assets/images/svg/$imageName.svg", fit: BoxFit.cover,width: width,height: height,),
          10.heightBox,
          SizedBox(height: 20.h),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 25.r),
            child: Text(
              noData,
              style: const TextStyle(fontWeight: FontWeight.w300),
            ),
          ),
          10.heightBox,
        ],
      ),
    );
