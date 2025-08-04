import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/multi_selection/multi_selection_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';

class OptionBuilder {
  OptionBuilder._();

  static List<BaseDynamicWidgetController> toControllers(List<OptionToEdit> options) {
    List<BaseDynamicWidgetController> list = [];
    for (int i = 0; i < options.length; i++) {
      BaseDynamicWidgetController? s = _oneOption(options[i]);
      if (s != null) list.add(s);
    }
    return list;
  }

  static BaseDynamicWidgetController? _oneOption(OptionToEdit optionToEdit) {
    Option option = optionToEdit.option;
    switch (option.getType()) {
      case OptionType.text:
        return DynamicDTextFieldController(
          DynamicDTextFieldType.optionText,
          isRequired: false,
          title: option.inputLabel,
          title2:option.inputLabel2 ??optionToEdit.hint2.toString(),
           key: DynamicWidgetsKeys.optionValueFlag + option.id.toString(),
          initData: optionToEdit.initValue,
          dataAsFilterTitle: (v) => v,
        );
      case OptionType.textNumber:
        return DynamicDTextFieldController(
          DynamicDTextFieldType.optionNumber,
          isRequired: false,
          title: option.inputLabel,
          title2:option.inputLabel2 ??optionToEdit.hint2.toString()  ,
          key: DynamicWidgetsKeys.optionValueFlag + option.id.toString(),
          initData: optionToEdit.initValue,
          dataAsFilterTitle: (v) => v,
        );
      case OptionType.singleSelect:
        return SingleSelectionManager.get(
          SingleSelectionType.option,
          title: option.inputLabel,
          title2: option.inputLabel2 ??optionToEdit.hint2.toString()  ,
           isRequired: false,
          getOptionsData: () async => option.attrOptions ?? [],
          optionsKey: DynamicWidgetsKeys.optionFlag + option.id.toString(),
          initData: (optionToEdit.initAttr?.isNotEmpty ?? false) ? optionToEdit.initAttr?.first : null,
          dataAsFilterTitle: (v) => (v as AttrOptions?)?.name,
        );
      case OptionType.multiSelect:
        return MultiSelectionManager.get(
          MultiSelectionType.option1,
          title: option.inputLabel,
          title2:option.inputLabel2 ??optionToEdit.hint2.toString() ,
           isRequired: false,
          getOptionsData: () async => option.attrOptions ?? [],
          optionsKey: DynamicWidgetsKeys.optionFlag + option.id.toString(),
          initData: (optionToEdit.initAttr?.isNotEmpty ?? false) ? optionToEdit.initAttr : null,
          dataAsFilterTitle: (v) => (v as List<AttrOptions>?)?.map((e) => e.name).join(' , '), // todo not work
        );
      case null:
        return null;

    }
  }
}
