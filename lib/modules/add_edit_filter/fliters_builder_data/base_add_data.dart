import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_images_row/dynamic_images_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_video/dynamic_video_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/option_builder.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../app/constants/api_keys.dart';
import '../dynamic_widgets/dynamic_widgets_manager.dart';
import '../dynamic_widgets/radio_button_dynamic/dynamic_radio_button_controller.dart';

class BaseAddData {
  Categoree category;
  bool useBrand;
  List<Option> options;
  final Function(Categoree? category)? onChangeCategory;
  final Function(PriceTypeModel? priceModel)? onChangePriceModel;
  final Function(Brandee? brandee)? onChangeBrandee;

  BaseAddData({
    this.onChangeBrandee,
    this.onChangePriceModel,
    this.onChangeCategory,
    required this.category,
    this.useBrand = true,
    required this.options,
  });

  late List<BaseDynamicWidgetController> listOptions = OptionBuilder.toControllers(options.toOptionsToEdit(null));

  // categories
  late BaseDynamicWidgetController categories = SingleSelectionManager.get(
    SingleSelectionType.category,
    isRequired: false,
    onChangeCategory: _onChangeCategory,
    initData: category,
  );

  //sub categories
  late BaseDynamicWidgetController subCategories = SingleSelectionManager.get(
    SingleSelectionType.subCategory,
    isRequired: true,
    parentId: category.id ?? -1,
  );

  //states
  late BaseDynamicWidgetController states = SingleSelectionManager.get(
    SingleSelectionType.state,
    isRequired: true,
    parentId: category.id ?? -1,
  );

  //brands
  late BaseDynamicWidgetController brand =
  SingleSelectionManager.get(SingleSelectionType.brands, isRequired: false, parentId: category.id ?? -1, onChangeBrandee: onChangeBrandee);

  //sub brands
  late BaseDynamicWidgetController subBrand = SingleSelectionManager.get(
    SingleSelectionType.subBrand,
    isRequired: false,
    parentId: category.id ?? -1,
  );

  //status
  late BaseDynamicWidgetController status = SingleSelectionManager.get(
    SingleSelectionType.status,
    isRequired: false,
  );

  //priceType
  late BaseDynamicWidgetController priceType = DynamicPriceInfoController(
    isRequired: true,
    onChangePriceModel: onChangePriceModel,
  );

  // late BaseDynamicWidgetController priceType = SingleSelectionManager.get(
  //   SingleSelectionType.priceType,
  //   isRequired: true,
  //   onChangePriceType: onChangePriceModel,
  //   // initData: PriceTypeModel.getAll().first,
  // );

  // product name
  BaseDynamicWidgetController productName = DynamicDTextFieldController(DynamicDTextFieldType.productName, isRequired: true);

  // mobile Active Or NotActive
  DynamicRadioButtonController mobileActiveOrNotActive = DynamicRadioButtonController(
    dataAsString: (int? value) => value.toString(),
    selectedValue: 1,
    type: WidgetType.radioButton,
    key: DynamicWidgetsKeys.allow_call,
    isRequired: true,
    isHideInFormBuilder: true,
  );

  // whats app Active Or NotActive
  DynamicRadioButtonController whatsAppActiveOrNotActive = DynamicRadioButtonController(
    dataAsString: (int? object) => object.toString(),
    selectedValue: 1,
    type: WidgetType.radioButton,
    isRequired: false,
    isHideInFormBuilder: true,
    key: DynamicWidgetsKeys.allow_whats,
  );

  // mobile phone
  BaseDynamicWidgetController phoneNumber = DynamicDTextFieldController(
    DynamicDTextFieldType.phoneNumber,
    // initData: CacheHelper.getData(key: 'phone'),
    initData: loginResponse?.user?.phoneNumber,
    title: LocaleKeys.mobileNumber.tr(),
    isRequired: true,
    isHideInFormBuilder: true,
  );

  // price
  late BaseDynamicWidgetController price =
  DynamicDTextFieldController(DynamicDTextFieldType.price, isRequired: true, onChange: onChangePrice, title: LocaleKeys.originPrice.tr());

  // whats
  BaseDynamicWidgetController whats = DynamicDTextFieldController(
      DynamicDTextFieldType.whatsNumber,
      initData: loginResponse?.user?.phoneNumber?.split('+90')[1],
      isHideInFormBuilder: true,
      isRequired: false);

  // location
  BaseDynamicWidgetController location = DynamicLocationButtonController(isRequired: true);

  // description
  BaseDynamicWidgetController description = DynamicDTextFieldController(DynamicDTextFieldType.description, isRequired: false);

  // images
  late BaseDynamicWidgetController images = DynamicImagesController(isRequired: true,catId: category.id??-1);

  // video
  BaseDynamicWidgetController video = DynamicVideoController(isRequired: false);

  List<(int,dynamic)> toList() {


    return [
      (1,categories),
      (1,subCategories),
      if (useBrand)
        ...[
          (1,brand),
          (1,subBrand)
        ] ,
      // if(false)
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
      // description,
      // images,


    ];
  }

  // ============ voids ===============
  void _onChangeCategory(Categoree? category) {
    print("onChangeCategory ${category?.id}");
    if (onChangeCategory != null) onChangeCategory!(category);
  }

  void onChangePrice(String? p) {
    (priceType as DynamicPriceInfoController).priceAsString = p;
  }
}
