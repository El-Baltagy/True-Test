import 'package:awesome_select/awesome_select.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../../ghanem_refactor/new_filter/widgets/ticker_widget.dart';
import '../../../app_layout/views/app_layout.dart';

class DynamicMultiSelectionWidget<T> extends StatefulWidget {
  final MultiDynamicController<T> controller;

  const DynamicMultiSelectionWidget({super.key, required this.controller});

  @override
  _DynamicMultiSelectionWidgetState<T> createState() => _DynamicMultiSelectionWidgetState<T>();
}

class _DynamicMultiSelectionWidgetState<T> extends State<DynamicMultiSelectionWidget<T>> {
  late final MultiDynamicController<T> _controller = widget.controller;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(_controller.title,
              style: TextStyle(
                  fontSize: 12.sp
              ),
            ),
            if(_controller. isHaveStar())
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
          readOnly: true,
          // onChanged: _controller.onChangeLocal,
          // controller:  _controller.controllerTxt,
          validator: _controller.validateTextField,
          prefixIcon: _controller.isLoading ? const Center(child: CircularProgressIndicator()) : buildMultiSelection(),

        ),
      ],
    ) ;
    // return SizedBox();
    // return TextFormField(
    //   readOnly: true,
    //   decoration: InputDecoration(
    //     prefixIcon: _controller.isLoading ? const Center(child: CircularProgressIndicator()) : buildMultiSelection(),
    //   ),
    //   validator: _controller.validateTextField,
    // );
  }

  // ===============================

  List<S2Choice<T>> _getData() {
    // List<T> data = await _controller.getData(_controller.currentParentId);
    List<T> data = _controller.items;
    List<S2Choice<T>> newData = [];
    for (var value in data) {
      newData.add(
        S2Choice<T>(
          value: value,
          title: _controller.dataAsString([value]),
        ),
      );
    }
    return newData;
  }

  List<T> value = [];
  List<S2Choice<T>>? _selectedChoice;

  Widget buildMultiSelection() {
    return SmartSelect<T?>.multiple(
      title: _controller.title,
      modalFilter: true,
      modalFilterAuto: true,
      placeholder: '',
      selectedChoice: _selectedChoice,
      onModalClose: (_, __) => {FocusScope.of(context).requestFocus(FocusNode())},
      tileBuilder: (context, value) => InkWell(onTap: value.showModal, child: tileBuilder()),
      modalType: S2ModalType.bottomSheet,
      choiceItems: _getData(),
      selectedValue: _controller.currentData ?? [],
      onChange: (state) async {
        if (state.value != _controller.currentData) {
          if (_controller.locked ?? false) {
            ConfirmDialog.showYouCantChangeMainCategory();
            return;
          }
          List<T>? newValues = state.value.where((e) => e != null).map((e) => e!).toList();
          if(newValues.isEmpty) newValues = null;
          print(newValues);
          _controller.onChangeLocal(newValues);
        }
      },
    );
  }

  Widget tileBuilder() =>
      Padding(
        padding: const EdgeInsets.only(left: 16, right: 16),
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Expanded(
            child: TickerWidget(
              // txt: _controller.currentData != null ? _controller.dataAsString(_controller.currentData)
              txt: _controller.currentData != null ? _controller.dataAsString(_controller.currentData)
                  :
              /// will be handled later
              _controller.title2,
              fontSize: 13.sp,
              textStyle: TextStyle(
                fontSize: 13.sp,
                color: _controller.currentData != null ? AppColor.black : AppColor.grey,
              ),
            ),
          ),

          Image.asset("assets/images/Icon ionic-ios-arrow-dropdown.png",
            width:18 ,
            height:18 ,
          ),


        ]),
      );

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
