import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';

import '../../../../app/utils/uti/uti.dart';
import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../../translations/locale_keys.g.dart';
import '../../../app_layout/views/app_layout.dart';
import '../normal_text_field/normal_Text_field.dart';

class DynamicLocationButton extends StatefulWidget {
  final DynamicLocationButtonController controller;

  const DynamicLocationButton({super.key, required this.controller});

  @override
  State<DynamicLocationButton> createState() => _DynamicLocationButtonState();
}

class _DynamicLocationButtonState extends State<DynamicLocationButton> {
  late final DynamicLocationButtonController _controller = widget.controller;

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              LocaleKeys.yourLocation.tr(),
              style: TextStyle(
                  fontSize: 12.sp
              ),
            ),
            if(_controller.isHaveStar())
              Text(" *",
                style: TextStyle(
                    color: AppColor.colorAppRedPrimary,
                    fontSize: 12.sp
                ),
              ),


                Spacer(),
            Row(
              children: [
                Container(
                  padding: EdgeInsets.all(5),

                  decoration: BoxDecoration(
                    color: AppColor.primary,
                    borderRadius: BorderRadius.all(Radius.circular(4))
                  ),
                  child: Image.asset("assets/images/My Location.png",
                  width: 14,
                    height:14 ,
                  ),
                ),
                SizedBox(width: 3.w),
                Text(
                  LocaleKeys.currentLocation.tr(),

                style: TextStyle(
                  fontSize: 12.sp
                ),
                )
              ],
            )

          ],
        ),

        SizedBox(height: 4.h),

        DefaultInPutTextFormField(
          readOnly: true,
          onTap: () => _controller.onTapLocation(context),
           controller: _controller.textEditingController,

          hintText:  _controller.currentData?.name??LocaleKeys.hintLocation.tr(),
          // hintText:  hintTxt,
          validator: _controller.validateTextField,

        ),

      ],
    );
    // return InkWell(
    //   onTap: () => _controller.onTapLocation(context),
    //   child: Row(
    //     crossAxisAlignment: CrossAxisAlignment.start,
    //     children: [
    //       Expanded(
    //         flex: 40,
    //         child: TextFormField(
    //           readOnly: true,
    //           onTap: () => _controller.onTapLocation(context),
    //           decoration: InputDecoration(label:Text(LocaleKeys.yourLocation.tr()),
    //           // hintText: LocaleKeys.yourLocation.tr(),
    //           // suffixIcon: UTI.clearTextField(_controller.textEditingController,
    //           // onTap: () => setState(() {
    //           //   _controller.textEditingController.clear();
    //           // }))
    //           ),
    //           controller: _controller.textEditingController,
    //           validator: _controller.validateTextField,
    //         ),
    //       ),
    //       10.widthBox,
    //       Expanded(flex: 10, child: locationButton),
    //     ],
    //   ),
    // );
  }

  Widget get locationButton {
    if (_controller.isLoadingLocation) return const Center(child: CircularProgressIndicator());
    return Container(
      height: 55.h,
      decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
      child: const Icon(Icons.location_on_outlined, color: Colors.white),
    );
  }

  // ===============================
  @override
  void initState() {
    _controller.init();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }

  // @override
  // void dispose() {
  //   _controller.dispose();
  //   super.dispose();
  // }
}
