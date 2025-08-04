import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widgets_manager.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/images_picker_widget2/images_picker_controller2.dart';
import 'package:shop/translations/locale_keys.g.dart';

class DynamicImagesController extends NormalDynamicController<List<File?>> {
  final List<NewMobileImages>? initImages;
  List<int> _deletedImages = [];
  SortInfo? _sortInfo;
  int catId;

  DynamicImagesController({
    required super.isRequired,
    this.initImages,
    required this.catId ,
    String Function(List<File?>? data)? super.dataAsFilterTitle,
    String? key,
  }) : super(
          dataAsString: (List<File?>? object) => "",
          type: WidgetType.images,
          key: key??DynamicWidgetsKeys.images,
        );

  late ImagesPickerController2 imageController = ImagesPickerController2(
    onChange: onChangeLocal,
    initImages: initImages,
    maxImageCount: catId == 2 || catId == 3 ? 10 : 5,
  );

  // ImagesPickerController2(
  // maxImageCount: widget.catId == 2 || widget.catId == 3 ? 10 : 5,
  // initImages: _controller.imageController.initImages,
  // onChange: _controller.imageController.onChange);
  //
  // ====================   @override =============
  @override
  Map<String, dynamic> get getValues {
    print("getValues ${_sortInfo}");
    return {
        DynamicWidgetsKeys.images: currentData,
        if (initImages != null) DynamicWidgetsKeys.imagesDeleted: _deletedImages,
        if (_sortInfo != null) DynamicWidgetsKeys.imagesSort: _sortInfo,
      };
  }

  @override
  Future init() async {}

  @override
  bool isValid() {
    String? v = validateTextForm("");
    print("isValid $v");
    return v == null;
  }
  final textFieldKey = GlobalKey<FormFieldState>();

  // ====================
  void onChangeLocal(List<File?> value, List<int> oldIds, SortInfo sortInfo) {
    // oldIds // todo
    textFieldKey.currentState?.didChange("");
    _deletedImages = oldIds;
    _sortInfo = sortInfo;
    currentData = value;
    print("onChangeLocal");
    if (onChange != null) onChange!(value);
  }

  String? validateTextForm([String? ss]) {
    if (!isRequired) return null;
    int currentTotalImages = currentData.notNullCount();
    if (initImages != null) currentTotalImages += initImages!.length - _deletedImages.length;
    if (currentTotalImages <= 0) return LocaleKeys.requiredField.tr();
    return null;
  }

  @override
  void dispose() {
    print("color images dispose");
    imageController.dispose();
    imageController.initImages?.clear();
    super.dispose();
  }
}

extension ListIm<T> on List<T>? {
  int notNullCount() => this?.where((element) => element != null).length ?? 0;
}
