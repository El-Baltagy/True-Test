import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../app/helpers/cache_helper.dart';
import '../../../../app/utils/components.dart';
import '../../../../translations/locale_keys.g.dart';
import '../../../puplic/widgets/custom_button.dart';
import '../../../puplic/widgets/new_custom_button.dart';
import '../package_screen.dart';


class AlertPackageUser extends StatefulWidget {
    AlertPackageUser({super.key,required this.namePaymentType});

    String? namePaymentType;

  @override
  State<AlertPackageUser> createState() => _AlertPackageUserState();
}

class _AlertPackageUserState extends State<AlertPackageUser> {

  var formKey = GlobalKey<FormState>();

  void _refresh() {
    if (mounted) setState(() {});
  }


  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width * 0.024;

    return AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        content: SizedBox(
            height: Localizations.localeOf(context).languageCode == "ar" ? 125.h : 125.h,
            width: MediaQuery.of(context).size.width,
            child: Center(
                child: SingleChildScrollView(
                  child: Column(
                      children: [
                    // SvgPicture.asset('assets/images/exitone.svg'),
                     SizedBox(height: 10.h),
                      Text(widget.namePaymentType ?? '',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: Colors.black,fontSize: 15.sp),),
                     SizedBox(height: 15.h),
                    Form(
                      key: formKey,
                      child: Column(
                        children: [
                          Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Expanded(
                              flex: 1,
                              child: NewCustomButton(
                                  title: LocaleKeys.registerPackage.tr(),
                                  isText: true,
                                  height: 40.h,
                                  fontSize: 15.0,
                                  color: AppColor.primary,
                                  fontColor: AppColor.white,
                                  borderColor: Colors.transparent,
                                  // colorCircularProgress: AppColors.primary,
                                  onTap: () => navigateTo(widget: const PackageScreen(), context: context)),
                            ),
                            SizedBox(width: 10.w,),
                            Expanded(
                              flex: 1,
                              child:
                              NewCustomButton(
                                  title: LocaleKeys.cancel.tr(),
                                  isText: true,
                                  height: 40.h,
                                  fontSize: 15.0,
                                  color: AppColor.white,
                                  fontColor: AppColor.black,
                                  borderColor: Colors.black,
                                  // colorCircularProgress: AppColors.primary,
                                  onTap: () {
                                    Navigator.of(context).pop();
                                    setState(() {});

                                  }),
                            ),
                          ]),
                        ],
                      ),
                    )
                  ]),
                ))));
  }


}
