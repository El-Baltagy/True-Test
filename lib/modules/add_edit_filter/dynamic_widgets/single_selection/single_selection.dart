import 'dart:math';

import 'package:awesome_select/awesome_select.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/entrance_fader.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../../../../ghanem_refactor/new_filter/widgets/text_field.dart';
import '../../../../ghanem_refactor/new_filter/widgets/ticker_widget.dart';
import '../../../app_layout/views/app_layout.dart';
import '../form_builder/form_builder.dart';
import '../normal_text_field/details_handler.dart';

class DynamicSingleSelectionWidget<T> extends StatefulWidget {
  final SingleDynamicController<T> controller;
  // static  GlobalKey<FormState> formKey  = GlobalKey<FormState>();

  const DynamicSingleSelectionWidget({super.key, required this.controller});

  @override
  State<DynamicSingleSelectionWidget<T>> createState() => _DynamicSingleSelectionWidgetState<T>();
}

class _DynamicSingleSelectionWidgetState<T> extends State<DynamicSingleSelectionWidget<T>> {
  late final   SingleDynamicController<T> _controller = widget.controller;


  @override
  Widget build(BuildContext context) {
    // if (T == Brandee) return Container(color: Colors.purple.shade300, height: 50);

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
          readOnly:true ,
          validator: (val)=>_controller.validateTextField(val),

          prefixIcon: _controller.isLoading ? const Center(child: CircularProgressIndicator()) :
          SmartSelect<T?>.single(
            // title: _controller.title,
            title: _controller.title,
            modalFilter: true,
            modalFilterAuto: true,

            placeholder: '',
            selectedChoice: _selectedChoice,
            onModalClose: (_, __) => {FocusScope.of(context).requestFocus(FocusNode())},
            tileBuilder: (context, value) => InkWell(
                onTap: value.showModal,
                child: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16),
                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                    Expanded(
                      child: TickerWidget(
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
                    )
                  ]),
                )
            ),
            modalType: S2ModalType.bottomSheet,
            choiceItems: _getData(),
            choiceGrouped: _controller.dataAsGroup != null,
            groupEnabled: _controller.dataAsGroup != null,
            groupCounter: _controller.dataAsGroup != null,
            groupSelector: _controller.dataAsGroup != null,
            choiceEmptyBuilder: (_, __) => Column(
              children: [
                SvgPicture.asset("assets/images/svg/add_to_cart.svg",
                    fit: BoxFit.fill,
                    height: MediaQuery.of(context).size.height * .3
                ),
                const SizedBox(height: 20),
                Text(LocaleKeys.noDataFounded.tr(),
                    style: const TextStyle(color: Colors.grey)),
              ],
            ),
            groupSortBy: S2GroupSort.byNameInDesc(),
            // modalStyle: const S2ModalStyle(backgroundColor: Colors.white),
            // groupHeaderStyle: S2GroupHeaderStyle(
            //   backgroundColor: Colors.green,
            // padding: EdgeInsets.zero,
            // height: 10
            // ),
            groupHeaderBuilder: (context, value, anotherValue) {
              // if (anotherValue.name?.isEmpty ?? true)
                return Container(height: 1,color: Colors.grey.shade300,width: double.infinity);
              // return Padding(
              //   padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 10),
              //   child: Column(
              //     children: [
              //       Row(
              //         children: [
              //           Text(anotherValue.name ?? '', style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16)),
              //           const Spacer(),
              //           Text(anotherValue.count.toString(), style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16, color: AppColor.primary)),
              //         ],
              //       ),
              //       if (anotherValue.name?.isEmpty ?? true) Container(height: 1, color: Colors.grey.shade300, width: double.infinity)
              //     ],
              //   ),
              // );
            },

            selectedValue: _controller.currentData,
            onChange: (state) async {
              if (state.value != _controller.currentData) {
                if (_controller.locked ?? false) {
                  ConfirmDialog.showYouCantChangeMainCategory();
                  return;
                }

                bool isConfirm = T == Categoree
                    ? await ConfirmDialog.confirmChangeCategory(
                  title: LocaleKeys.doYouWantContinue.tr(),
                  content: LocaleKeys.byChangingMainCat.tr(),
                )
                    : false;
                if ((T == Categoree && !isConfirm)) return;
                _controller.onChangeLocal(state.value);
                FormBuilder.formKey1.currentState?.reset();
                FormBuilder.formKey2.currentState?.reset();

                // DynamicSingleSelectionWidget.formKey.currentState?.validate();
              }

            },
          )
        ),

      ],
    );
  }

  // ===============================

  List<S2Choice<T>> _getData() {
    // List<T> data = await _controller.getData(_controller.currentParentId);
    List<T> data = _controller.items;
    List<S2Choice<T>> newData = [];
    for (var value in data) {
      String group = _controller.dataAsGroup != null ? _controller.dataAsGroup!(value) ?? '' : "";
      // print("${_controller.dataAsString(value)} : $group");
      newData.add(
        S2Choice<T>(
          value: value,
          group: group,
          title: _controller.dataAsString(value),
        ),
      );
     }
     // return [];
    return newData;
  }

  List<T> value = [];
  S2Choice<T>? _selectedChoice;





  // String? _getPrefix() {
  //   if (_controller.currentData == null) return null;
  //   return null;
  //   // switch (_controller.typeSingleSelection) {
  //   //   case SingleSelectionType.category:
  //   //     return "📚🎮";
  //   //   case SingleSelectionType.subCategory:
  //   //     return "👕👖";
  //   //   case SingleSelectionType.brands:
  //   //     return "👟💡";
  //   //   case SingleSelectionType.state:
  //   //     return "🏛️🏢";
  //   //   case SingleSelectionType.option:
  //   //     return "❕";
  //   //   case SingleSelectionType.stringg:
  //   //     return "";
  //   //   case SingleSelectionType.status:
  //   //     return "❤️‍🔥";
  //   //     case SingleSelectionType.priceType:
  //   //     return "❤🔥";
  //   // }
  // }

  // ===============================

  @override
  void initState() {
    _controller.init();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }
}
