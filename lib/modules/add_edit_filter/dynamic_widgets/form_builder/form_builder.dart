import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/modules/puplic/widgets/custom_button.dart';
  import '../../../../ghanem_refactor/new_filter/widgets/drop_down_currency.dart';
import '../../../../ghanem_refactor/new_filter/widgets/entrance_fader.dart';
import '../../../../translations/locale_keys.g.dart';
 import '../../views/add_screen/widget/check_icon.dart';
import '../price_type/type_price_widget.dart';
import '../single_selection/single_selection.dart';

class FormBuilder extends StatefulWidget {
  final List<(int, dynamic)> controllers;
  final Future<void> Function(Map<String, dynamic> data, BuildContext context)? onConfirm;
  final String? title;
  final Widget? button;
  final bool isFilterPage,isAdd;
  static ValueNotifier<bool>  notifierLoading=ValueNotifier<bool>(false);

  final   ValueNotifier<int>? valueNotifier  ;
  static  GlobalKey<FormState> formKey1 = GlobalKey<FormState>();
  static  GlobalKey<FormState> formKey2 = GlobalKey<FormState>();
  final ValueNotifier<int>  notifierInt;
  const FormBuilder({super.key, required this.controllers, this.onConfirm, this.title, this.button,
      this.valueNotifier,
      this.isFilterPage=false,
      this.isAdd=false,
      required this.notifierInt ,
   });

  @override
  State<FormBuilder> createState() => _FormBuilderState();
}

class _FormBuilderState extends State<FormBuilder> {
  late final List<(int, dynamic)> _controllers = widget.controllers;

  List<(int,BaseDynamicWidgetController)> get _controllersFiltered => _controllers .whereType<(int,BaseDynamicWidgetController)>().toList();


  @override
  Widget build(BuildContext context) {
    // return SizedBox();
    return ValueListenableBuilder(valueListenable: widget.notifierInt,
      builder: (context, value, child) {
        return GestureDetector(
            onTap: ()  {
              FocusScope.of(context).requestFocus(FocusNode());
              },
            child: SizedBox(
                width: double.infinity,
                child: Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: SingleChildScrollView(
                        child: Form(

                            key: value==0?FormBuilder.formKey1:FormBuilder.formKey2,
                            child: Column(
                                children: [
                                  if(value==0||widget.isFilterPage)
                                   EntranceFader(
                                     delay: const Duration(milliseconds: 100),
                                     child: Column(
                                         children:List.generate(listInputsWidgets.where((e) => e.$1==1).length ,
                                                 (index) =>
                                             listInputsWidgets  .where((e) => e.$1==1).toList()[index].$2)
                                     ),
                                   ),

                                  // if(value==1||widget.isFilterPage)
                                  Visibility(
                                    visible: value==1||widget.isFilterPage,
                                    child: Column(
                                        children: List.generate(listInputsWidgets.where((e) => e.$1==2).length ,
                                                (index) =>
                                            listInputsWidgets  .where((e) => e.$1==2).toList()[index].$2)
                                    ),
                                  ),


                                  if(widget.valueNotifier!=null&&value==1)
                                    CheckedIcon(
                                      valueNotifier: widget.valueNotifier!,
                                      mainTitle: LocaleKeys.productMostFabric.tr(),
                                      subtitle:LocaleKeys.productMostFabricText.tr() ,
                                    ),
                                  const SizedBox(height: 20),

                                  Row(
                                    children: [
                                      Expanded(child: saveButton(value)),


                                      if (widget.button != null)
                                        ...[
                                          const SizedBox(width: 10),
                                          widget.button!,
                                        ],
                                      if (  !widget.isFilterPage&& !FormBuilder.notifierLoading.value   )
                                        ...[
                                          const SizedBox(width: 10),
                                          Expanded(child: CustomButton(
                                              withBorder: true,
                                              bgColor: Colors.white,

                                              buttonText:
                                              value==1?
                                              LocaleKeys.previous.tr():
                                              LocaleKeys.cancel.tr()
                                              , onPressed: () {
                                            if (value==1) {
                                              widget.notifierInt.value=0;
                                            }  else{
                                              Navigator.pop(context);
                                            }
                                          })),
                                        ]

                                    ],
                                  ),
                                  const SizedBox(height: 40)]))))));
      },);
  }

  List<(int,Widget)> get listInputsWidgets {
    // return [];
    return [
      for (var controller in _controllers) ...[

        if(controller.$2 is Widget) (controller ) as (int,Widget),
        if (controller.$2 is BaseDynamicWidgetController && controller.$2.isHideInFormBuilder) (-1,const SizedBox()),
         if (controller.$2 is BaseDynamicWidgetController && controller.$2.isHide) (-1,const SizedBox()),

        if (controller.$2 is BaseDynamicWidgetController && !controller.$2.isHide && !controller.$2.isHideInFormBuilder)
          ...[
             (controller.$1,Padding(
               padding: EdgeInsets.only(bottom: 12.h),
             child: DynamicWidgetsManager.get(controller.$2),
             )),
           ]
      ]
    ];
  }

  Widget  saveButton (int index){
    // FormBuilder.notifierLoading.value
   return ValueListenableBuilder(valueListenable: FormBuilder.notifierLoading, builder: (context, value, child) {
      if (value) return const Center(child: CircularProgressIndicator());
      return CustomButton(buttonText:
      index==0?
      LocaleKeys.next.tr():
      widget.title ?? LocaleKeys.save.tr(), onPressed: () async {
        TypePriceWidget.formKey.currentState?.validate();
        DropDownCurrency.formKey.currentState?.validate();


        if (index==0&&FormBuilder.formKey1.currentState!.validate()) {
          widget.notifierInt.value=1;

        }  else if (index==1&&FormBuilder.formKey2.currentState!.validate()){
          onTapConfirm(index);
        }
      });
    },);

  }

  // ========= logic ==========
  bool _isAllValid(int index) {
    FormBuilder.formKey1.currentState?.validate();
    FormBuilder.formKey2.currentState?.validate();
    for (int i = 0; i < _controllersFiltered.length; i++) {
      // print("$i : ${_controllers[i].isValid()}");

      if (!_controllersFiltered[i].$2.isValid()&& index==_controllersFiltered[i].$1-1) {

        return false;
      }
    }
    return true;
  }

  // bool _isButtonLoading = false;

  void onTapConfirm(int index) async {
    if (!_isAllValid(  index)) return;
    Map<String, dynamic> values = _controllersFiltered.map((e) => e.$2).toList().getAllData();
    _setBusy(true);
    try {
      if (widget.onConfirm != null) await widget.onConfirm!(values, context);
    } catch (e, s) {
      print("$e\n$s");
    }
    _setBusy(false);
  }

  void _setBusy(bool isBusy) {
    FormBuilder.notifierLoading.value = isBusy;
    setState(() {});
  }
}

extension BaseDynamicWidgetControllerEx on List<BaseDynamicWidgetController> {
  Map<String, dynamic> getAllData() {
    Map<String, dynamic> values = {};
    for (var controller in this) {
      if(!controller.isHide) values.addAll(controller.getValues);
    }
    return values;
  }
}
