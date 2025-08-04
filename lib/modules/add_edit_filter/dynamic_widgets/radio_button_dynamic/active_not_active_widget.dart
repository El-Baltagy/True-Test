import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicRadioButton extends StatefulWidget {
  final Function(int? value) onChange;
    int? selectedValue;
    String? txt;
    DynamicRadioButton({super.key,
      required this.selectedValue,
        this.txt,
      required this.onChange});

  @override
  State<DynamicRadioButton> createState() => _DynamicRadioButtonState();
}

class _DynamicRadioButtonState extends State<DynamicRadioButton> {



  @override
  Widget build(BuildContext context) {
    return  GestureDetector(
      onTap: () {
        widget.selectedValue = (widget.selectedValue==1?0:1);
        widget.onChange(widget.selectedValue);

        setState(() {});
      },
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 5.w),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              // width: 16.w,
              // height: 16.h,
              decoration: BoxDecoration(
                  color: widget.selectedValue == 1 ? AppColor.primary : AppColor.white,
                  // borderRadius: BorderRadius.circular(6.r),
                  shape: BoxShape.rectangle,
              borderRadius: BorderRadius.circular(5),
                  border: Border.all(color: widget.selectedValue == 1 ? AppColor.white : AppColor.darkGrey4, width: 1.w)
              ),
              child:   Center(child: Icon(Icons.done, size: 20.r, color: widget.selectedValue == 1?AppColor.white:
              Colors.transparent
              ))  ,
            ),
            SizedBox(width: 6.w),
            Padding(
              padding: const EdgeInsets.only(top: 1.0),
              child: Text(
                widget.txt??LocaleKeys.isActive.tr(),
                textAlign: TextAlign.center,
                style:   TextStyle(fontSize: 12.sp, color: AppColor.black),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Widget checkItemFabric({required String title, required int value}) =>
  //     GestureDetector(
  //   onTap: () {
  //     widget.selectedValue = value;
  //     widget.onChange(widget.selectedValue);
  //
  //     setState(() {});
  //   },
  //   child: Padding(
  //     padding: EdgeInsets.symmetric(horizontal: 5.w),
  //     child: Row(
  //           children: [
  //             Container(
  //               width: 25.w,
  //               height: 25.h,
  //               decoration: BoxDecoration(
  //                   color: widget.selectedValue == value ? AppColor.primary : AppColor.white,
  //                   // borderRadius: BorderRadius.circular(6.r),
  //                   shape: BoxShape.circle,
  //                   border: Border.all(color: widget.selectedValue == value ? AppColor.white : AppColor.darkGrey4, width: 1.w)),
  //               child: widget.selectedValue == value ? Center(child: Icon(Icons.done, size: 22.r, color: AppColor.white)) : const SizedBox(),
  //             ),
  //             SizedBox(width: 8.w),
  //             Text(
  //               title,
  //               textAlign: TextAlign.center,
  //               style: const TextStyle(fontSize: 13, color: AppColor.black),
  //             ),
  //           ],
  //         ),
  //   ),
  // );
}
