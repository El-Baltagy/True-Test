import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_images_row/dynamic_images_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/option_builder.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../dynamic_widgets/dynamic_video/dynamic_video_controller.dart';
import '../dynamic_widgets/dynamic_widgets_manager.dart';
import '../dynamic_widgets/radio_button_dynamic/dynamic_radio_button_controller.dart';

class BaseEditData {
  Categoree category;
  bool useBrand;
  List<OptionToEdit> options;
  final Function(Categoree? category)? onChangeCategory;
  final BaseEditInitData oldData;
  final Function(PriceTypeModel? priceModel)? onChangePriceModel;
  final Function(Brandee? brandee)? onChangeBrandee;

  BaseEditData({
    this.onChangeBrandee,
    this.onChangePriceModel,
    required this.oldData,
    this.onChangeCategory,
    required this.category,
    this.useBrand = true,
    required this.options,
  }) {
    // _changeSubCategoryParentId(category.id??-1);
  }

  List<BaseDynamicWidgetController> get listOptions => OptionBuilder.toControllers(options);

  // categories
  late BaseDynamicWidgetController categories = SingleSelectionManager.get(
    SingleSelectionType.category,
    isRequired: true,
    onChangeCategory: _onChangeCategory,
    initData: category,
    lock: true,
  );

  //sub categories
  late BaseDynamicWidgetController subCategories = SingleSelectionManager.get(
    SingleSelectionType.subCategory,
    isRequired: true,
    parentId: category.id ?? -1,
    initData: oldData.subCategory,
  );

  //priceType
  late BaseDynamicWidgetController priceType = DynamicPriceInfoController(
    isRequired: true,
    onChangePriceModel: onChangePriceModel,
    initData: oldData.priceType,
  );

  //states
  late BaseDynamicWidgetController states = SingleSelectionManager.get(
    SingleSelectionType.state,
    isRequired: false,
    parentId: category.id ?? -1,
    initData: oldData.stateResponse,
  );

  //brands
  late BaseDynamicWidgetController brand = SingleSelectionManager.get(SingleSelectionType.brands,
      isRequired: false, parentId: category.id ?? -1, initData: oldData.brandee, onChangeBrandee: onChangeBrandee);

//sub brands
  late BaseDynamicWidgetController subBrand = SingleSelectionManager.get(
    SingleSelectionType.subBrand,
    isRequired: false,
    parentId: oldData.brandee?.id ?? -1,
    initData: oldData.subBrandee,
  );

  //status
  late BaseDynamicWidgetController status = SingleSelectionManager.get(
    SingleSelectionType.status,
    isRequired: true,
    initData: oldData.status,
  );

  // location
  late BaseDynamicWidgetController location = DynamicLocationButtonController(
    isRequired: false,
    initData: oldData.location,
  );

  // product name
  late BaseDynamicWidgetController productName = DynamicDTextFieldController(
    DynamicDTextFieldType.productName,
    isRequired: true,
    initData: oldData.productName,
  );

  // price
  late BaseDynamicWidgetController price = DynamicDTextFieldController(
    DynamicDTextFieldType.price,
    isRequired: true,
    title: LocaleKeys.discountPrice.tr(),
    initData: oldData.price,
    onChange: onChangePrice1,
  );

  // old price
  late BaseDynamicWidgetController oldPrice = DynamicDTextFieldController(
    DynamicDTextFieldType.price,
    isRequired: true,
    key: "${DynamicWidgetsKeys.markAsApiKey}old_price",
    title: LocaleKeys.originPrice.tr(),
    initData: oldData.oldPrice,
    onChange: onChangePrice2,
  );

  // whats
  late BaseDynamicWidgetController whats = DynamicDTextFieldController(
    DynamicDTextFieldType.whatsNumber,
    key: DynamicWidgetsKeys.whats_number,
    isHideInFormBuilder: true,
    isRequired: false,
    initData: oldData.whats,
  );

  // description
  late BaseDynamicWidgetController description = DynamicDTextFieldController(
    DynamicDTextFieldType.description,
    isRequired: false,
    initData: oldData.initDesc ,
    // initData: oldData.description,
  );

  // images
  late BaseDynamicWidgetController images = DynamicImagesController(isRequired: true, initImages: oldData.images,catId: category.id??-1);

  // mobile Active Or NotActive
  late DynamicRadioButtonController mobileActiveOrNotActive = DynamicRadioButtonController(
    dataAsString: (int? value) => oldData.phoneNumberActiveNotActive.toString(),
    selectedValue: oldData.phoneNumberActiveNotActive,
    type: WidgetType.radioButton,
    key: DynamicWidgetsKeys.allow_call,
    isRequired: true,
    isHideInFormBuilder: true,
  );

  // whats app Active Or NotActive
  late  DynamicRadioButtonController whatsAppActiveOrNotActive = DynamicRadioButtonController(
    dataAsString: (int? object) => object.toString(),
    selectedValue: oldData.whatsActiveNotActive,
    type: WidgetType.radioButton,
    isRequired: true,
    isHideInFormBuilder: true,
    key: DynamicWidgetsKeys.allow_whats,
  );

  // mobile phone
  late BaseDynamicWidgetController phoneNumber = DynamicDTextFieldController(
    DynamicDTextFieldType.phoneNumber,
    initData: oldData.phoneNumber,
    // title: LocaleKeys.mobileNumber.tr(),
    isRequired: true,
    isHideInFormBuilder: true,
  );
// video
  late BaseDynamicWidgetController video = DynamicVideoController(isRequired: false,initVideoUrl: oldData.video);
  List<(int,dynamic)> toList() {

    return [
      (1,categories),
      (1,subCategories),
      if (useBrand)
        ...[
          (1,brand),
          (1,subBrand)
        ] ,
      (1,productName),
      (1,priceType),
      (1,price),
      (1,phoneNumber),
      (1,mobileActiveOrNotActive),
      (1,whats),
      (1,whatsAppActiveOrNotActive),


      (1, Column(
        children: [

          DynamicWidgetsManager.get(phoneNumber,widgetRadioButton: DynamicWidgetsManager.get(mobileActiveOrNotActive)),

          const SizedBox(height: 12,),
          if (CloneSettings.useWhatsInProductDetails == true)
            DynamicWidgetsManager.get(whats,widgetRadioButton: DynamicWidgetsManager.get(whatsAppActiveOrNotActive))  ,

          const SizedBox(height: 12,),
        ],
      )),
      (1,location),
      (1,states),

      (2,images),
      (2,video),
      ...List.generate(listOptions.length, (index) => (2,listOptions[index] )),
       (2,description),
      // video,
    ];
  }

  void _onChangeCategory(Categoree? category) {
    print("onChangeCategory from filter ${category?.id}");
    if (onChangeCategory != null) onChangeCategory!(category);
  }

  String? price1;
  String? price2;

  void onChangePrice1(String? p) {
    price1 = p;
    onChangePrice();
  }

  void onChangePrice2(String? p) {
    price2 = p;
    onChangePrice();
  }

  void onChangePrice() {
    String? p = (price1 ?? "") + (price2 ?? "");
    (priceType as DynamicPriceInfoController).priceAsString = p;
  }
}

class BaseEditInitData {
  final Categoree categoree;
  final SubCategory subCategory;
  final Brandee? brandee;
  final int? is_active,package_id;
  final Brandee? subBrandee;
  final Status? status;
  final PriceTypeInfo? priceType;
  final StateResponse? stateResponse;
  final String? price;
  final String? productName;
  final String? oldPrice;
  final String? phoneNumber,video;
  final int? phoneNumberActiveNotActive,is_top;
  final String? whats;
  final int? whatsActiveNotActive;
  final CustomLocationData? location;
  final String? description,initDesc;
  final List<NewMobileImages> images;

  BaseEditInitData({
    required this.priceType,
    required this.package_id,
    required this.initDesc,
    required this.status,
    required this.productName,
    required this.categoree,
    required this.video,
    required this.is_active,
    required this.subCategory,
    required this.brandee,
    required this.subBrandee,
    required this.stateResponse,
    required this.price,
    required this.oldPrice,
    required this.phoneNumber,
    required this.phoneNumberActiveNotActive,
    required this.whats,
    required this.whatsActiveNotActive,
    required this.location,
    required this.is_top,
    required this.description,
    required this.images,
  });
}
