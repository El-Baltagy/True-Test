import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_video/dynamic_video_controller.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/video_picker_widget/video_picker_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicVideoRow extends StatefulWidget {
  final DynamicVideoController controller;

  const DynamicVideoRow({super.key, required this.controller});

  @override
  State<DynamicVideoRow> createState() => _DynamicVideoRowState();
}

class _DynamicVideoRowState extends State<DynamicVideoRow> {
  late final DynamicVideoController _controller = widget.controller;

  @override
  Widget build(BuildContext context) {

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          _controller.title??LocaleKeys.addVideo.tr(),
          style: TextStyle(
              fontSize: 12.sp
          ),
        ),
        SizedBox(height: 4.h),
        TextFormField(
          readOnly: true,
          decoration: InputDecoration(
            prefixIcon: imagesWidget(),
            fillColor: Colors.transparent,
          ),
          validator: _controller.validateTextForm,
        ),
      ],
    );
  }

  Widget imagesWidget() => Padding(
        padding: const EdgeInsets.all(2.0),
        child: VideoPickerWidget(controller: _controller.imageController),
      );
}
