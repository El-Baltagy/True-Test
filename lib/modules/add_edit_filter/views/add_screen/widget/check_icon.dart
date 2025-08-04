 import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/utils/app_palette.dart';
import '../../../dynamic_widgets/radio_button_dynamic/active_not_active_widget.dart';



class CheckedIcon extends StatelessWidget {
    CheckedIcon({super.key,   required this.valueNotifier, required this.mainTitle,
      required this.subtitle, this.checkValue=1,  this.onTap});

    ValueNotifier<int>valueNotifier;
 final String mainTitle,subtitle;
 final int  checkValue;
    final   void Function(int)?  onTap;
  @override
  Widget build(BuildContext context) {

    return    ValueListenableBuilder(valueListenable: valueNotifier,
        builder: (context, value, child) =>  checkItemFabric(
          title:mainTitle ,
          color: value==checkValue ? AppColor.primary : AppColor.white,
          colorBorder: value==checkValue ? AppColor.white : AppColor.darkGrey4,

          noteText:subtitle ,
          selectedIndex:   value
              // ==checkValue ?
          // Center(child: Icon(Icons.done,size: 22.r,color: AppColor.white,)) :
          // const SizedBox.shrink()
          ,
          onTap: (){
            valueNotifier.value =(value==0?1:0);
            if(onTap!=null){
              onTap!(value);
            }
          }  ,
        ));
  }


    Widget checkItemFabric({required void Function()? onTap,required String title,
      String? noteText , required Color color,required Color colorBorder,required int selectedIndex}) =>
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Row(
            children: [
              DynamicRadioButton(onChange: (value) => onTap!(),
                selectedValue:selectedIndex,
              txt: title,
              ),
              // GestureDetector(
              //   onTap: onTap,
              //   child: Container(
              //     width: 25.w,
              //     height: 25.h,
              //     decoration: BoxDecoration(
              //         color: color,
              //         // borderRadius: BorderRadius.circular(6.r),
              //         shape: BoxShape.circle,
              //         border: Border.all(
              //           color: colorBorder ,
              //           width: 1.w,
              //         )
              //     ),
              //     child: widgetChild,
              //   ),
              // ),
              SizedBox(width: 8.w,),
              RichText(
                  text: TextSpan(
                      text: "",
                      style:   TextStyle(

                          fontSize: 12.sp, color: AppColor.black),
                      children: [
                        // const WidgetSpan(
                        //   child: SizedBox(width: 10), // Adjust the width for your desired spacing
                        // ),
                        if (noteText!=null)
                          ...[
                            TextSpan(
                              text: "(",
                              style: TextStyle(
                                  fontSize: 12.sp, color: AppColor.black),
                            ),
                            TextSpan(
                                text: " $noteText ",
                                style: TextStyle(

                                    fontSize: 12.sp, color: AppColor.colorApps7),
                                 ),
                            TextSpan(
                              text: ") ",
                              style: TextStyle(
                                  fontSize: 12.sp, color: AppColor.black),
                            )
                          ]

                      ]))
              // Text(
              //   title,
              //   textAlign: TextAlign.center,
              //   style: const TextStyle(
              //       fontSize: 13, color: AppColor.black),
              // ),
             //  if (noteText!=null)
             // ...[
             //   30.horizontalSpace,
             //   Text(
             //     noteText,
             //     maxLines: 2,
             //     overflow: TextOverflow.ellipsis,
             //     textAlign: TextAlign.start,
             //     style: const TextStyle(
             //         fontSize: 12, color: AppColor.colorApps7),
             //   ),
             // ]
            ],
          ),
        );
}
