import 'package:easy_localization/easy_localization.dart';
import 'package:shop/app/constants/api_keys.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';

import '../../../../translations/locale_keys.g.dart';

enum SingleSelectionType { category, subCategory, brands, state, option, stringg, status, priceType, subBrand }

class SingleSelectionManager {
  static final ProductDataRepo _repo = ProductDataCache();

  static SingleDynamicController get(
    SingleSelectionType type, {
    bool isRequired = false,
    Function(Categoree? category)? onChangeCategory,
    Function(PriceTypeModel? priceModel)? onChangePriceType,
    Function(Brandee? brandee)? onChangeBrandee,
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
      case SingleSelectionType.category:
        return SingleDynamicController<Categoree>(
          type,
          getData: (_) => _getCategory(),
          dataAsString: (object) => object?.getName() ?? '',
          dataAsValue: (object) => object?.id ?? '',
          key: type.getKey,
          title: type.getTitle,
          title2: LocaleKeys.hintCatogery.tr(),
          isRequired: isRequired,
          onChange: onChangeCategory,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );

      case SingleSelectionType.subCategory:
        return SingleDynamicController<SubCategory>(
          type,
          getData: _getSubCategory,
          // dataAsString: (object) => object['value'] ?? "",
          dataAsString: (object) => object?.name ?? "",
          dataAsValue: (object) => object?.id ?? "",
          key: type.getKey,
          title: type.getTitle,
          title2: LocaleKeys.hintSubCatogery.tr(),
          isRequired: isRequired,
          currentParentId: parentId,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.brands:
        return SingleDynamicController<Brandee>(
          type,
          getData: _getBrands,
          title2: LocaleKeys.brands.tr(),
          onChange: onChangeBrandee,
          dataAsString: (object) => object?.name ?? "",
          dataAsValue: (object) => object?.id ?? "",
          key: type.getKey,
          title: type.getTitle,
          isRequired: isRequired,
          currentParentId: parentId,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );

      case SingleSelectionType.state:
        return SingleDynamicController<StateResponse>(
          type,
          title2: LocaleKeys.hintCity.tr(),
          getData: (_) => _getState(DynamicWidgetsKeys.statusStaticId),
          dataAsString: (object) => object?.name ?? "",
          dataAsValue: (object) => object?.id ?? "",
          key: type.getKey,
          title: type.getTitle,
          isRequired: isRequired,
          currentParentId: parentId,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.option:
        return SingleDynamicController<AttrOptions>(
          type,
          // title2: getOptionsData != null ? "" : (_) async => [],

          getData: getOptionsData != null ? (_) => getOptionsData() : (_) async => [],
          dataAsString: (object) => object?.label ?? "",
          dataAsValue: (object) => object?.id ?? "",
          key: optionsKey ?? "",
          title: title ?? "",
          title2:title2.toString() ,
          isRequired: isRequired,
          currentParentId: parentId,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.stringg:
        return SingleDynamicController<String>(
          // ملهاش لازمة متستخدمهاش for TEST only
          type,
          title2: "xxxxxxxxxxxx",
          getData: (_) async => ["1", "2", "3"],
          dataAsString: (object) => object ?? "noll",
          dataAsValue: (object) => object ?? "noll",
          key: optionsKey ?? "",
          title: title ?? "",
          isRequired: isRequired,
          currentParentId: 123,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.status:
        return SingleDynamicController<Status>(
          type,
          getData: _getStatus,
          title2: "status",
          dataAsString: (object) => object?.title,
          dataAsValue: (object) => object?.value ?? "",
          key: type.getKey,
          title: type.getTitle,
          isRequired: isRequired,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.priceType:
        return SingleDynamicController<PriceTypeModel>(
          type,
          title2: "priceType",
          onChange: (value) {

          },
          getData: _getPriceType,
          dataAsString: (object) => object?.title ?? "",
          dataAsValue: (object) => object?.value ?? "",
          key: type.getKey,
          title: type.getTitle,
          isRequired: isRequired,
          selectedData: initData,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
      case SingleSelectionType.subBrand:
        return SingleDynamicController<Brandee>(
          type,
          title2: LocaleKeys.subBrands.tr(),
          getData: _getSubBrands,
          dataAsString: (object) => object?.name ?? '',
          dataAsValue: (object) => object?.id ?? '',
          dataAsGroup: (object) => object?.modelName,
          key: type.getKey,
          title: type.getTitle,
          isRequired: isRequired,
          selectedData: initData,
          currentParentId: parentId,
          locked: lock,
          dataAsFilterTitle: (v) => dataAsFilterTitle != null ? dataAsFilterTitle(v) : null,
        );
    }
  }

  // ==================== methods =====================
  static Future<List<Categoree>> _getCategory() async =>
      (await _repo.getCategories()).fold((l) => [], (r) => r.data?.where((e) => e.showInAdd()).toList() ?? []);

  static Future<List<SubCategory>> _getSubCategory(id) async => (await _repo.getSubCategories(id)).fold((l) => [], (r) => r.data ?? []);

  static Future<List<StateResponse>> _getState(id) async => (await _repo.getStates(id)).fold((l) => [], (r) => r.states ?? []);

  static Future<List<Brandee>> _getBrands(id) async => (await _repo.getBrands(id)).fold((l) => [], (r) => r.data ?? []);

  static Future<List<Brandee>> _getSubBrands(id) async => (await _repo.getSubBrands(id)).fold((l) => [], (r) => r.data ?? []);

  static Future<List<Status>> _getStatus(id) async => [Status(value: 0), Status(value: 1)];

  static Future<List<PriceTypeModel>> _getPriceType(id) async => PriceTypeModel.getAll();


}

extension SingleSelectionTypeEx on SingleSelectionType {
  String get getKey {
    switch (this) {
      case SingleSelectionType.category:
        return DynamicWidgetsKeys.category_id;
      case SingleSelectionType.subCategory:
        return DynamicWidgetsKeys.sub_category_id;
      case SingleSelectionType.brands:
        return DynamicWidgetsKeys.brand_id;
      case SingleSelectionType.state:
        return DynamicWidgetsKeys.state_id;
      case SingleSelectionType.option:
        return DynamicWidgetsKeys.optionFlag;
      case SingleSelectionType.stringg:
        return "stringgg";
      case SingleSelectionType.status:
        return DynamicWidgetsKeys.status;
      case SingleSelectionType.priceType:
        return DynamicWidgetsKeys.productPriceType;
      case SingleSelectionType.subBrand:
        return DynamicWidgetsKeys.sub_brand_id;
    }
  }

  String get getTitle {
    // return LocaleKeys.category.tr();
    switch (this) {
      case SingleSelectionType.category:
        return LocaleKeys.category.tr();
      case SingleSelectionType.subCategory:
        return LocaleKeys.subCategory.tr();
      case SingleSelectionType.brands:
        return LocaleKeys.brand.tr(); //todo
      case SingleSelectionType.state:
        return LocaleKeys.city.tr();
      case SingleSelectionType.option:
        return "";
      case SingleSelectionType.stringg:
        return "hahaha";
      case SingleSelectionType.status:
        return LocaleKeys.status.tr();
      case SingleSelectionType.priceType:
        return LocaleKeys.priceType.tr();
      case SingleSelectionType.subBrand:
        return LocaleKeys.subBrand.tr();
    }
  }
  String get getTitle2 {
    switch (this) {
      case SingleSelectionType.category:
        return LocaleKeys.category.tr();
      case SingleSelectionType.subCategory:
        return LocaleKeys.subCategory.tr();
      case SingleSelectionType.brands:
        return LocaleKeys.brand.tr(); //todo
      case SingleSelectionType.state:
        return LocaleKeys.city.tr();
      case SingleSelectionType.option:
        return "xxxxxx";
      case SingleSelectionType.stringg:
        return "hahaha";
      case SingleSelectionType.status:
        return LocaleKeys.status.tr();
      case SingleSelectionType.priceType:
        return LocaleKeys.priceType.tr();
      case SingleSelectionType.subBrand:
        return LocaleKeys.subBrand.tr();
    }
  }
}

class Status {
  int value;

  get title => _statusDic[value] ?? '';

  Status({required this.value});

  final Map<int, String> _statusDic = {
    0: LocaleKeys.used.tr(),
    1: LocaleKeys.New.tr(),
  };

  @override
  bool operator ==(Object other) => identical(this, other) || other is Status && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;
}

class PriceTypeModel {
  String value;

  String get title => typeDic[value] ?? '';

  PriceTypeModel({required this.value});

  static  Map<String, String> get typeDic => {
    "fp": LocaleKeys.price.tr(),
    "vb": LocaleKeys.negotiable.tr(),
    "zv": LocaleKeys.gift.tr(),
  };

  static List<PriceTypeModel> getAll() => typeDic.keys.map((e) => PriceTypeModel(value: e)).toList();

  @override
  bool operator ==(Object other) => identical(this, other) || other is PriceTypeModel && runtimeType == other.runtimeType && title == other.title;

  @override
  int get hashCode => title.hashCode;
}
