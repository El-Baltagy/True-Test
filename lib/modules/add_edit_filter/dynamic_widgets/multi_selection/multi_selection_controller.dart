import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import '../dynamic_widget_base.dart';

enum MultiSelectionType { option1 }

class MultiSelectionManager {
  static MultiDynamicController get(
    MultiSelectionType type, {
    bool isRequired = false,
    int parentId = -1,
    String? title,
    String? title2,
    String? optionsKey,
    dynamic initData,
    bool? lock,
    String? Function(dynamic data)? dataAsFilterTitle,

    /// only for option
    Future<List<AttrOptions>> Function()? getOptionsData,
  }) {
    switch (type) {
      case MultiSelectionType.option1:
        return MultiDynamicController<AttrOptions>(
          type,
          getData: getOptionsData != null ? (_) => getOptionsData() : (_) async => [],
          dataAsString: (object) => object?.map((e) => e.label).join(' , ') ?? '',
          dataAsValue: (object) => object?.map((e) => e.id).join(' ,') ?? '',
          key: optionsKey ?? "",
          title: title ?? "",
          title2: title2.toString(),
          isRequired: isRequired,
          currentParentId: parentId,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
    }
  }
}
