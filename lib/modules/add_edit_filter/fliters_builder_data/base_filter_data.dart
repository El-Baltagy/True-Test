import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/location_button/location_controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/normal_text_field/controller.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/price_type/price_type.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/option_builder.dart';
import 'package:shop/translations/locale_keys.g.dart';

class BaseFilterData {
  Categoree category;
  bool useBrand;
  List<Option> options;
  final Function(Categoree? category)? onChangeCategory;
  final Function(PriceTypeModel? priceModel)? onChangePriceModel;
  final Function(Brandee? brandee)? onChangeBrandee;

  BaseFilterData({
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
    dataAsFilterTitle: (d) => (d as Categoree?)?.getName(),
  );

  //sub categories
  late BaseDynamicWidgetController subCategories = SingleSelectionManager.get(
    SingleSelectionType.subCategory,
    isRequired: false,
    parentId: category.id ?? -1,
    dataAsFilterTitle: (d) => (d as SubCategory?)?.name,
  );

  //states
  late BaseDynamicWidgetController states = SingleSelectionManager.get(
    SingleSelectionType.state,
    isRequired: false,
    parentId: category.id ?? -1,
    dataAsFilterTitle: (d) => (d as StateResponse?)?.name,
  );

  //status
  late BaseDynamicWidgetController status = SingleSelectionManager.get(
    SingleSelectionType.status,
    isRequired: false,
    dataAsFilterTitle: (d) => (d as Status?)?.title,
  );

  //priceType
  late BaseDynamicWidgetController priceType = DynamicPriceInfoController(
    isRequired: false,
    onChangePriceModel: onChangePriceModel,
    dataAsFilterTitle: (d) => (d?.priceTypeModel == null && d?.currencyCode == null )? null : d?.priceTypeModel?.title??'',
  );

  //brands
  late BaseDynamicWidgetController brand = SingleSelectionManager.get(SingleSelectionType.brands,
      isRequired: false, parentId: category.id ?? -1, dataAsFilterTitle: (d) => (d as Brandee?)?.name, onChangeBrandee: onChangeBrandee);

  //sub brands
  late BaseDynamicWidgetController subBrand = SingleSelectionManager.get(
    SingleSelectionType.subBrand,
    isRequired: false,
    parentId: category.id ?? -1,
  );

  // location
  BaseDynamicWidgetController location = DynamicLocationButtonController(
    isRequired: false,
    showDistance: true,
    dataAsFilterTitle: (data) => data?.name ?? "",);

  late BaseDynamicWidgetController priceMax = DynamicDTextFieldController(
    DynamicDTextFieldType.price,


    key: "${DynamicWidgetsKeys.markAsApiKey}price_max",
    title: LocaleKeys.to.tr(),
    onChange: onChangePrice1,
    // dataAsFilterTitle: (v) => v != null ? "price max $v" : null,
  );
 static ValueNotifier<String>?valueNotifierPrice1 ;
  late BaseDynamicWidgetController priceMin = DynamicDTextFieldController(
    DynamicDTextFieldType.price,
    isFilter:true,
     key: "${DynamicWidgetsKeys.markAsApiKey}price_min",
    title:  LocaleKeys.from.tr() ,
    onChange: onChangePrice2,
    // dataAsFilterTitle: (v) => v != null ? "price min ${v ?? ''}" : null,
  );


  late List<(int,BaseDynamicWidgetController)> toList=[
  (1,categories),
  (1,subCategories),
  if (useBrand)
  ...[
  (1,brand),
  (1,subBrand)
  ] ,
  (1,priceType),
  (1,priceMin),
  (1,priceMax),
  (1,location),
  (1,states),



  ...List.generate(listOptions.length, (index) => (2,listOptions[index] )),


  ];
  // ============ voids ===============
  void _onChangeCategory(Categoree? category) {
    print("onChangeCategory from filter ${category?.id}");
    if (onChangeCategory != null) onChangeCategory!(category);
  }

  String? price1;
  String? price2;

  void onChangePrice1(String? p) {
    price1 = p;
    valueNotifierPrice1 ??= ValueNotifier("0");
  valueNotifierPrice1?.value=p??"";
  print("........wasd");
  print("${valueNotifierPrice1?.value}");
    onChangePrice();
  }

  void onChangePrice2(String? p) {
    price2 = p;


    onChangePrice();
  }

  void onChangePrice() {
    String? p = price1;

    if ((price2?.length ?? 0) > (price1?.length ?? 0)) p = price2;
    print(p);
    (priceType as DynamicPriceInfoController).priceAsString = p;
  }
}
