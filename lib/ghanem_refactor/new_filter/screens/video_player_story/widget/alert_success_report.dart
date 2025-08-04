import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../app/utils/app_palette.dart';
import '../../../../../modules/puplic/widgets/custom_button.dart';
import '../../../../../translations/locale_keys.g.dart';
class AlertSuccessReport extends StatelessWidget {
  const AlertSuccessReport({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(backgroundColor: Colors.white,elevation: 5,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(6)),
    content: SizedBox(height: 255.h,width:MediaQuery.of(context).size.width.w,child: Column(children: [
      SvgPicture.asset("assets/images/svg/notesreport.svg"),
      SizedBox(height: 10.h),
      Text(LocaleKeys.textDialogReport.tr(),style: TextStyle(fontSize: 12),textAlign: TextAlign.center,),
      SizedBox(height: 10.h),
      CustomButton( buttonText: LocaleKeys.ok.tr(),
           bgColor: AppColor.primary,height: 50, onPressed: ()async{Navigator.pop(context);})
    ])));
  }
}
