
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../app/utils/dimensions.dart';
import '../../../../modules/puplic/widgets/custom_button.dart';
import '../../../../translations/locale_keys.g.dart';

class AlertDialogWariningDeleteProduct extends StatelessWidget {
  const AlertDialogWariningDeleteProduct({super.key,});


  @override
  Widget build(BuildContext context) {
    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
        insetPadding: EdgeInsets.symmetric(horizontal: 25.w),
        contentPadding: EdgeInsets.zero,
        clipBehavior: Clip.antiAliasWithSaveLayer,
        content: SizedBox(
            width: MediaQuery.of(context).size.width,
            child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Padding(
                    padding: EdgeInsets.symmetric(vertical: 15.h, horizontal: 10.w),
                    child: SingleChildScrollView(
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Text(
                            LocaleKeys.chooseResonDeleteProduct.tr(),
                            style: const TextStyle(color: Colors.black, overflow: TextOverflow.ellipsis),
                            maxLines: 2,
                            textAlign: TextAlign.center,
                          ),
                          SizedBox(height: 15.h,),
                          CustomButton(
                            buttonText: LocaleKeys.ok.tr(),
                            height: 48.h,
                            width: 200.w,
                            fontSize: Dimensions.fontSizeLarge,
                            onPressed: () => Navigator.pop(context),
                          )
                        ]))))));
  }
}