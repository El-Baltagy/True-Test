import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

import '../../../modules/puplic/widgets/ticker_widget.dart';

class AppBodyTemplateWidget extends StatelessWidget {
  final Widget child;
  final String? title;
  final Function()? onBack;
  final Widget? icon;

  const AppBodyTemplateWidget({super.key, required this.child, this.title, this.onBack, this.icon});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.primary,
      appBar: buildAppBar(context),
      body: buildBody(),
    );
  }

  Container buildBody() {
    return Container(
      height: double.infinity,
      width: double.infinity,
      padding: EdgeInsets.only(
        top: Dimensions.paddingSizeDefault,
        right: Dimensions.paddingSmall,
        left: Dimensions.paddingSmall,
      ),
      decoration: const BoxDecoration(color: AppColor.white, borderRadius: BorderRadius.only(topLeft: Radius.circular(25), topRight: Radius.circular(25))),
      child: child,
    );
  }

  AppBar buildAppBar(BuildContext context) {
    return AppBar(
      backgroundColor: AppColor.primary,
      elevation: 0,
      actions: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: icon ?? const SizedBox(),
        )
      ],
      title:
      TickerWidget(
        txt: title ?? "",
        fontSize: Dimensions.fontSizeSemiSmall,
        textStyle: Theme.of(context).textTheme.displayMedium!.copyWith(color: AppColor.white, fontWeight: FontWeight.w400, fontSize: 15.0),
      ),
      // AutoSizeText(
      //   title ?? "",
      //   style: Theme.of(context).textTheme.displayMedium!.copyWith(color: AppColor.white, fontWeight: FontWeight.w400, fontSize: 15.0),
      // ),
      leading: GestureDetector(
        onTap: onBack ?? () => Navigator.of(context).pop(),
        child: Icon(Icons.arrow_back_ios, color: AppColor.white, size: 25.sp),
      ),
    );
  }
}
