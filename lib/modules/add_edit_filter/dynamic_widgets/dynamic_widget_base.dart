import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/multi_selection/multi_selection_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/translations/locale_keys.g.dart';

class BaseDynamicWidgetController<INPUT, OUT> extends ChangeNotifier {
  final WidgetType type;
  bool isRequired;
  final String? Function(OUT? data)? dataAsFilterTitle;
  final String key;
  bool isHide = false;
  bool isHideInFormBuilder ;

  BaseDynamicWidgetController({required this.key,this.isHideInFormBuilder = false, this.dataAsFilterTitle, required this.type, required this.isRequired, this.currentData});

  OUT? currentData;

  void setCurrentDataAndUpdate(OUT? value) => currentData = value;

  Map<String, dynamic> get getValues => {};

  /// text will show in filter screen if this controller not null
  String? get txtToFilter => dataAsFilterTitle != null ? dataAsFilterTitle!(currentData) : null;

  Future init() async {}

  bool isValid() {
    if (isHide) return true;
    return !isRequired; // كاتب اي حاجة فكك
  }

  bool isLoading = false;

  void setBusy(bool busy) {
    isLoading = busy;
    notifyListeners();
  }

  void hideMe(bool hide) {
    isHide = hide;
    notifyListeners();
  }
}

// controller take one object to handle it (NOT LIST OF OBJECT)
class NormalDynamicController<T> extends BaseDynamicWidgetController<T, T> {
  // final Map<String, dynamic> Function(T? t) onGetValues; required this.onGetValues,
  final String Function(T? object) dataAsString;
  final Function(T value)? onChange;

  NormalDynamicController({
    this.onChange,
    T? initData,
    required this.dataAsString,
    required super.type,
    required super.isRequired,
    super.dataAsFilterTitle,
    super.isHideInFormBuilder,
    required super.key,
  }) : super(currentData: initData);
}

// controller take Function list  and get => multi object
class MultiDynamicController<T> extends BaseDynamicWidgetController<List<T>, List<T>> {
  final String Function(List<T>? object) dataAsString;
  final dynamic Function(List<T>? object) dataAsValue;
  final Future<List<T>> Function(int parentId) getData;
  final String title,title2;
  final Function(List<T>? value)? onChange;
  final MultiSelectionType typeMultiSelection;
  final bool? locked;

  // T? selectedData;
  List<T> items = [];
  int currentParentId = -1;

  MultiDynamicController(
    this.typeMultiSelection, {
    this.locked = false,
    required this.title,
    required this.title2,
    required this.getData,
    required this.dataAsString,
    required this.dataAsValue,
    required super.key,
    required super.isRequired,
    this.onChange,
    List<T>? selectedData,
    this.currentParentId = -1,
    super.dataAsFilterTitle,
  }) : super(
          type: WidgetType.multiSelection,
          currentData: selectedData,
        );

  // =========== override ===========
  @override
  bool isValid() {
    String? v = validateTextField("");
    return v == null;
  }

  @override
  Map<String, dynamic> get getValues => {key: dataAsValue(currentData)};

  @override
  Future init() async {
    setBusy(true);
    items = await getData(currentParentId); // todo الحتة دي خطر كبير هتستهلك نت بكميات كبيرة لو الميثود مش بتعمل كاش
    setBusy(false);
    super.init();
  }

  // =========== privet ===========
  bool isHaveStar(){
    if (!isRequired) return false;
    return true;
  }
  String? validateTextField(String? txt) {
    if (!isRequired) return null;
    if (currentData == null) return LocaleKeys.requiredField.tr();
    return null;
  }

  void onChangeLocal(List<T>? v) {
    currentData = v;
    if (onChange != null) onChange!(v);
  }
}

// controller take Function list  and get => one object
class SingleDynamicController<T> extends BaseDynamicWidgetController<List<T>, T> {
  final String Function(T? object) dataAsString;
  final String? Function(T? object)? dataAsGroup;
  final dynamic Function(T? object) dataAsValue;
  final Future<List<T>> Function(int parentId) getData;
  final String title,title2;
  final Function(T? value)? onChange;
  final SingleSelectionType typeSingleSelection;
  final bool? locked;

  // T? selectedData;
  List<T> items = [];
  int currentParentId = -1;

  SingleDynamicController(
    this.typeSingleSelection, {
    this.locked = false,
    required this.title,
    required this.title2,
    required this.getData,
    required this.dataAsString,
    required this.dataAsValue,
    this.dataAsGroup,
    required super.key,
    required super.isRequired,
    this.onChange,
    T? selectedData,
    this.currentParentId = -1,
    super.dataAsFilterTitle,
  }) : super(
          type: WidgetType.singleSelection,
          currentData: selectedData,
        );

  // =========== override ===========
  @override
  bool isValid() {
    String? v = validateTextField("");
    return v == null;
  }

  @override
  Map<String, dynamic> get getValues => {key: dataAsValue(currentData)};

  @override
  Future init() async {
    setBusy(true);
    items = await getData(currentParentId); // todo الحتة دي خطر كبير هتستهلك نت بكميات كبيرة لو الميثود مش بتعمل كاش
    setBusy(false);
    super.init();
  }

  // =========== control ===========
  void changeParentId(int parentId) {
    currentParentId = parentId;
    currentData = null;
    init();
  }

  // =========== privet ===========

  bool isHaveStar(){
    if (!isRequired) return false;
    return true;
  }
  String? validateTextField(String? txt) {
    if (!isRequired) return null;
    if (currentData == null) return LocaleKeys.requiredField.tr();
    return null;
  }

  void onChangeLocal(T? v) {
    currentData = v;
    if (onChange != null) onChange!(v);
    notifyListeners();
  }
}

class MetaControllerData<T> {
  String key;
  T value;

  MetaControllerData(this.key, this.value);
// todo خلصه بعدين
}
