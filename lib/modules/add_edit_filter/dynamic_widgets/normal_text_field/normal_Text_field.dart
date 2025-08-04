 import 'package:flutter/material.dart';
 import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/details_handler.dart';
 import '../../../../app/utils/app_palette.dart';
import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../app_layout/views/app_layout.dart';

class ProductNameWidget extends StatefulWidget {
  final DynamicDTextFieldController controller;
  final Widget? widgetRadioButton;

  const ProductNameWidget({super.key,
    required this.controller,
      this.widgetRadioButton,
  });

  @override
  State<ProductNameWidget> createState() => _ProductNameWidgetState();
}

class _ProductNameWidgetState extends State<ProductNameWidget> {
  late final DynamicDTextFieldController _controller = widget.controller;

  @override
  Widget build(BuildContext context) {

    if(_controller.isHide)
      return const SizedBox();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(

           _controller.title??
              DynamicDTextFieldWidgetHandler.getTitle(_controller.normalTFType)
              ,style: TextStyle(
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
            if(widget.widgetRadioButton!=null)
           ...[
             Spacer(),
             widget.widgetRadioButton!
           ]
          ],
        ),

        SizedBox(height: 4.h),

        DefaultInPutTextFormField(
          // autovalidateMode: AutovalidateMode.always,
          onChanged: _controller.onChangeLocal,
            controller:  _controller.controllerTxt,
            maxLines: DynamicDTextFieldWidgetHandler.getMaxLine(_controller.normalTFType),
            keyboardType: DynamicDTextFieldWidgetHandler.getKeyBoardType(_controller.normalTFType),
            inputFormatters: [
                 ...?DynamicDTextFieldWidgetHandler.getInputFormatters(_controller.normalTFType),
             ],

             hintText: _controller.title2??
                 DynamicDTextFieldWidgetHandler.getTitle2(_controller.normalTFType) ,
             validator: _controller.validation,

        ),
        // TextFormField(
        //   // autovalidateMode: AutovalidateMode.onUserInteraction,
        //   /// todo: add this because when on tap on screen close the Keyboard
        //   // onTapOutside: (event) => FocusScope.of(context).unfocus(),
        //   // onChanged: _controller.onChangeLocal,
        //   // validator: _controller.validation,
        //   // controller: _controller.controllerTxt,
        //   // inputFormatters:
        //   // [
        //   //   ...?DynamicDTextFieldWidgetHandler.getInputFormatters(_controller.normalTFType),
        //   // ],
        //   // keyboardType: TextInputType,
        //   // keyboardType: DynamicDTextFieldWidgetHandler.getKeyBoardType(_controller.normalTFType),
        //   // maxLines: DynamicDTextFieldWidgetHandler.getMaxLine(_controller.normalTFType),
        //   decoration: InputDecoration(
        //     hintText:
        //     _controller.title ??
        //         DynamicDTextFieldWidgetHandler.getHint(_controller.normalTFType),
        //
        //   ),
        // ),
      ],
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
