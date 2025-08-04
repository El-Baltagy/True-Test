import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/app/services/validators.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/details_handler.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../fliters_builder_data/base_filter_data.dart';

// class for controller only
enum DynamicDTextFieldType { price, productName, year, oldPrice, phoneNumber, whatsNumber, description, optionText, optionNumber }

class DynamicDTextFieldController extends NormalDynamicController<String?> {
  final DynamicDTextFieldType normalTFType;
  String? title,title2;
  bool isFilter;
  TextEditingController controllerTxt = TextEditingController();


  DynamicDTextFieldController(
    this.normalTFType, {

    super.initData,
    super.isRequired=false,
    super.onChange,
    super.isHideInFormBuilder,
    String? key,
    this.title,
    this.title2 ,
    this.isFilter=false ,

    String Function(String? object)? dataAsString,
    super.dataAsFilterTitle,
  }) : super(
          dataAsString: dataAsString ?? (t) => t ?? "",
          type: WidgetType.textField,
          key: key ?? '',
        );

  // ============= override =============

  @override
  Future init() {
    if (currentData != null) controllerTxt.text = currentData!;

    return super.init();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controllerTxt.dispose();
    super.dispose();
  }
  @override
  bool isValid() {
    if (isHide) return true;
    String? v = validation(currentData);
    return v == null;
  }

  @override
  setCurrentDataAndUpdate(String? value) {
    super.setCurrentDataAndUpdate(value);
    controllerTxt.text = value ?? '';
  }

  @override
  Map<String, dynamic> get getValues => _handleValues();

  String get currentValueAsString => currentData ?? "";

  // ============= privet =============
  // get key and value of current data Based on type to send it to parent to send to api
  Map<String, dynamic> _handleValues() => {_getKey(): isHide ? null : currentValueAsString};

  String _getKey() {
    // return "wa";
    if (key.isNotEmpty) return key;
    switch (normalTFType) {
      case DynamicDTextFieldType.price:
        return DynamicWidgetsKeys.price;
      case DynamicDTextFieldType.productName:
        return DynamicWidgetsKeys.name;
      case DynamicDTextFieldType.year:
        return DynamicWidgetsKeys.year;
      case DynamicDTextFieldType.oldPrice:
        return DynamicWidgetsKeys.old_price;
      case DynamicDTextFieldType.whatsNumber:
        return DynamicWidgetsKeys.whats_number;
      case DynamicDTextFieldType.phoneNumber:
        return DynamicWidgetsKeys.phone_number;
      case DynamicDTextFieldType.description:
        return DynamicWidgetsKeys.description;
      case DynamicDTextFieldType.optionText:
        return key;
      case DynamicDTextFieldType.optionNumber:
        return key;
    }
  }

  void onChangeLocal(String s) {
    currentData = DynamicDTextFieldWidgetHandler.reverse(normalTFType, s);
    if (onChange != null) onChange!(s);
  }

  bool isHaveStar(){
    bool x=true;
    if (normalTFType==DynamicDTextFieldType.price || normalTFType==DynamicDTextFieldType.oldPrice) {
      return x;
    }
     if (normalTFType == DynamicDTextFieldType.whatsNumber||!(isFilter?true:isRequired)) {
        return false;
     }

    return x;
  }
  String? validation(String? txt) {
    print("isRequired $isRequired");


    if (! (isFilter?true:isRequired)) return null;
    if (normalTFType == DynamicDTextFieldType.whatsNumber) {
      // if (  (currentData?.isEmpty ?? true)) return null;
      return ValidatorsImp.isValidPhoneNumber(currentData) ? null : LocaleKeys.enter_a_valid_phone.tr();
    }
    if (normalTFType==DynamicDTextFieldType.price || normalTFType==DynamicDTextFieldType.oldPrice) {
      if (txt=="0") {
        return LocaleKeys.notAcceptedVal.tr();
      }  else if (BaseFilterData.valueNotifierPrice1!=null&&isFilter&&BaseFilterData.valueNotifierPrice1?.value.trim()!=""){
        int price2 = int.tryParse(txt?.replaceAll(",", "").trim()??"0") ?? 0;
        int price1 = int.tryParse(BaseFilterData.valueNotifierPrice1!.value.replaceAll(",", "").trim()) ?? 0;
        if (price1<price2) {
          // return "price 1 cannt be smaller than price 2 ";
          return LocaleKeys.price12Valid.tr();
        }
      }
    }
    // if (txt=="0"&&(normalTFType==DynamicDTextFieldType.price || normalTFType==DynamicDTextFieldType.oldPrice) ) return LocaleKeys.notAcceptedVal.tr();


    if (txt == null || txt.isEmpty || txt.length < validCount) return LocaleKeys.requiredField.tr();
    return null;
  }

  int get validCount {
    switch (normalTFType) {
      case DynamicDTextFieldType.price:
        return 1;
      case DynamicDTextFieldType.oldPrice:
        return 1;
      default:
        return 3;
    }
  }
}
