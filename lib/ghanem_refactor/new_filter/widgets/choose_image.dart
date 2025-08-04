import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/utils/app_palette.dart';
import '../../../modules/puplic/widgets/custom_button.dart';

class ShowDialogChooseImageUser extends StatefulWidget {
final String? txtChooseGallery,txtChooseCamera;
  final void Function()  onTapImageCamera, onTapImageGallery;
  const ShowDialogChooseImageUser({super.key,required this.onTapImageCamera,required this.onTapImageGallery, this.txtChooseGallery, this.txtChooseCamera});

  @override
  State<ShowDialogChooseImageUser> createState() => _ShowDialogChooseImageUserState();
}

class _ShowDialogChooseImageUserState extends State<ShowDialogChooseImageUser> {



  @override
  Widget build(BuildContext context) {

    return Container(
      decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding:
        EdgeInsets.symmetric(horizontal: 10.w),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment:
            CrossAxisAlignment.center,
            children: [
              SizedBox(
                height: 5.h,
              ),
              Padding(
                  padding: EdgeInsets.symmetric(
                      horizontal: 0.w, vertical: 15.h),
                  child: Row(
                    mainAxisAlignment:
                    MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                          flex: 1,
                          child:
                          CustomButton(
                              fontSize: 11.sp,
                              buttonText: widget.txtChooseCamera?? LocaleKeys.chooseImageCamera.tr(),
                              onPressed: widget.onTapImageCamera,
                              bgColor: AppColor.primary)
                      ),
                      SizedBox(
                        width: 10.w,
                      ),
                      Expanded(
                          flex: 1,
                          child:
                          CustomButton(
                              fontSize: 11.sp,
                              buttonText: widget.txtChooseGallery?? LocaleKeys.chooseImageGallery.tr(),
                              onPressed: widget.onTapImageGallery,
                              withBorder: true,
                              bgColor: AppColor.colorApp6)
                      ),
                    ],
                  )),
            ],
          ),
        ),
      ),
    );

  }
}