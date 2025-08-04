import 'dart:io';
import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/video_picker_widget/video_picker_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicVideoController extends NormalDynamicController<File?> {
  final String? initVideoUrl;
  final String? title;

  DynamicVideoController({
    required super.isRequired,
    this.initVideoUrl,
    this.title,
    String Function(File? data)? super.dataAsFilterTitle,
    String? key,
  }) : super(
          dataAsString: (File? object) => "",
          type: WidgetType.video,
          key: key ?? DynamicWidgetsKeys.video,
        );

  late VideoPickerController imageController = VideoPickerController(onChange: onChangeLocal,initVideoUrl: initVideoUrl);

  // ====================   @override =============
  @override
  Map<String, dynamic> get getValues => {DynamicWidgetsKeys.video: currentData};

  @override
  Future init() async {}

  @override
  bool isValid() {
    String? v = validateTextForm("");
    print("isValid $v");
    return v == null;
  }

  // ====================
  void onChangeLocal(File? value) {
    currentData = value;
    if (onChange != null) onChange!(value);
  }

  String? validateTextForm([String? ss]) {
    if (!isRequired) return null;
    if (currentData == null) return LocaleKeys.requiredField.tr();
    return null;
  }
}
