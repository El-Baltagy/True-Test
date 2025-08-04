import 'package:easy_localization/easy_localization.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicRadioButtonController extends NormalDynamicController<int?> {
  int? selectedValue;
  DynamicRadioButtonController({
    required this.selectedValue,
    required super.dataAsString,
    required super.type,
    required super.isRequired,
    required super.key,
    super.isHideInFormBuilder,
  });

  @override
  Map<String, dynamic> get getValues => {key: currentData};

  void onChange2(int? value) {
    currentData = value;
    selectedValue = value;
    if (onChange != null) onChange!(currentData);
    if (onChange != null) onChange!(selectedValue);
  }

  @override
  bool isValid() => validateTextFieldPriceType('') == null;

  String? validateTextFieldPriceType(String? txt) {
    if (!isRequired) return null;
    if (selectedValue == null) return LocaleKeys.requiredField.tr();
    return null;
  }
}
