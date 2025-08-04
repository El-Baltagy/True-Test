import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/images_picker_widget2/images_picker_widget2.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_images_row/dynamic_images_controller.dart';

import '../../../../app/utils/app_palette.dart';
import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../../translations/locale_keys.g.dart';

class DynamicImagesRow extends StatefulWidget {
  final DynamicImagesController controller;

  const DynamicImagesRow({super.key, required this.controller});

  @override
  State<DynamicImagesRow> createState() => _DynamicImagesRowState();
}

class _DynamicImagesRowState extends State<DynamicImagesRow> {
  late final   DynamicImagesController _controller = widget.controller;

  // @override
  // void dispose() {
  //   _controller.imageController.initImages?.clear();
  //   super.dispose();
  // }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              LocaleKeys.addPhotos.tr(),
              style: TextStyle(
                  fontSize: 12.sp
              ),
            ),

              Text(" *",
                style: TextStyle(
                    color: AppColor.colorAppRedPrimary,
                    fontSize: 12.sp
                ),
              ),

          ],
        ),

        SizedBox(height: 4.h),

        DefaultInPutTextFormField(
          border:OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: BorderSide(color: Colors.transparent), // Grey border when focused
          ),
          key: _controller.textFieldKey,
          readOnly: true,
          fillColor: Colors.transparent,
        prefixIcon:  Padding(
          padding: const EdgeInsets.all(2.0),
          child: ImagesPickerWidget2(
              controller: _controller.imageController),
        ),
          validator: _controller.validateTextForm,

        ),

      ],
    );
    // return Row(
    //   children: [
    //     // Add Video and Photos *
    //     TextFormField(
    //       key: _controller.textFieldKey,
    //       readOnly: true,
    //       controller: _textEditingController,
    //       decoration: InputDecoration(
    //         prefixIcon: Padding(
    //           padding: const EdgeInsets.all(2.0),
    //           child: ImagesPickerWidget2(
    //               controller: ImagesPickerController2(
    //                   maxImageCount: widget.catId == 2 || widget.catId == 3 ? 10 : 5,
    //                   initImages: _controller.imageController.initImages,
    //                   onChange: _controller.imageController.onChange)),
    //         ),
    //         fillColor: Colors.transparent,
    //       ),
    //       validator: _controller.validateTextForm,
    //     ),
    //   ],
    // );
  }
}
