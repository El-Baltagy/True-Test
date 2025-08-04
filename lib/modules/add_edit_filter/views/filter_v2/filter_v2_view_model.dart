import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/request_builder.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/saved_search_repo.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/dynamic_widget_base.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/single_selection/single_selection_manager.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/saved_search/saved_seach.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_filter_data.dart';
import 'package:shop/modules/add_edit_filter/views/filter_result_screen/filter_result_screen.dart';
import 'package:shop/modules/add_edit_filter/views/filter_result_screen/filter_result_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/services/shared_methods.dart';

class FilterV2ViewModel {
  final Function() _refresh;
  final ProductDataRepo _repo = ProductDataCache();
  Categoree _currentCategory;
  final BaseFilterData? initFilterData;
  late BaseFilterData filterData;

  FilterV2ViewModel(this._currentCategory, this._refresh, {this.initFilterData});

  void init() async {
    if (initFilterData != null) {
      filterData = initFilterData!;
      return;
    }
    BaseFilterData.valueNotifierPrice1= ValueNotifier("0");
    await _reBuildForm();
  }
  void dispose(){
    BaseFilterData.valueNotifierPrice1?.dispose();
  }
  // ============ data ===========
  List<(int, BaseDynamicWidgetController)> get getAllControllers => filterData.toList ;
  bool isBodyLoading = false;

  String get title => _currentCategory.getName() ?? LocaleKeys.filter.tr();

  List<String?> get filterItems => getAllControllers.map((e) => e.$2.txtToFilter).toList();

  // ============ api  ===========

  Future<List<Option>> _getOptions() async => (await _repo.getOptions(_currentCategory.id ?? -1)).fold((l) => [], (r) => r.data ?? []);

  Future<List<Brandee>> _getBrandes() async => (await _repo.getBrands(_currentCategory.id ?? -1)).fold((l) => [], (r) => r.data ?? []);

  // ============ taps  ===========

  Future onConfirmForm(Map<String, dynamic> data, context) async {
     // print("priceType is "+filterData.location.currentData);
     // print("priceType is "+filterData.location.type.name);
     print( filterData.priceType );

    navigateTo(context: context, widget: FilterResultScreen(filterMode: FilterMode(filterData, _currentCategory)));
  }

  // void onTapBack() => navigateTo(context: navigatorKey.currentState!.context, widget: const AppLayout(index: 0,));
  void onTapBack() => navigateAndFinish(context: navigatorKey.currentContext!, widget: const AppLayout(index: 0,));

  bool saveLoading = false;

  void onTapSaveFilter() async {
    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
      return;
    }

    int re = await ConfirmDialog.doYouWantNotify();
    print(re);
    if (saveLoading) return;
    saveLoading = true;
    _refresh();
    Map<String, dynamic>? request = await _handelRequestBeforeSendFilter(filterData.toList .map((e) => e.$2).toList().getAllData());
    request.addAll({'active_notify': re});
    var res = await SavedSearchImp().saveSearch(request);
    res.fold(
      (l) => ToastManager.handelFailure(l),
      (r) {
        ToastManager.success(r.message ?? '');
        navigateTo(widget: const SavedSearch());
      },
    );
    saveLoading = false;
    _refresh();
  }

// ================ privet ==================
  Future<Map<String, dynamic>> _handelRequestBeforeSendFilter(Map<String, dynamic> data) async {
    Map<String, dynamic> request = await AddProductRequest.fromMap(data);
    request.removeWhere((key, value) => value == null || value.toString() == "");

    if (request.containsKey("price_min") && !request.containsKey("price_max")) request["price_max"] = 99999999;
    if (request.containsKey("price_max") && !request.containsKey("price_min")) request["price_min"] = 0;
    return request;
  }

  void _onChangeCategoryId(Categoree? category) {
    print("new id $category");
    _currentCategory = category ?? Categoree();
    _reBuildForm();
  }

  Future<void> _reBuildForm() async {
    _setBodyBusy(true);
    await Future.delayed(const Duration(milliseconds: 500)); // سيبها عشان بتظبط مشكلة انه بيعمل cache
    final optionFuture = _getOptions(); // run 2 await in same time
    final brandesFuture = _getBrandes();
    List<Option> options = await optionFuture;
    List<Brandee> brandes = await brandesFuture;

    filterData = BaseFilterData(
      category: _currentCategory,
      options: options,
      onChangeCategory: _onChangeCategoryId,
      onChangePriceModel: onChangePriceType,
      onChangeBrandee: onChangeBrandee,
      useBrand: brandes.isNotEmpty,
    );
    _setBodyBusy(false);
  }

  void _setBodyBusy(bool busy) {
    isBodyLoading = busy;
    _refresh();
  }

  void onChangePriceType(PriceTypeModel? priceModel) async {
    print("onChangePriceType ${priceModel?.title}, ${priceModel?.value}");

    if (priceModel?.value == "fp") { // price
      filterData.priceMin.isRequired = true;
      filterData.priceMax.isRequired = true;

      filterData.priceMin.hideMe(false);
      filterData.priceMax.hideMe(false);
    } else if (priceModel?.value == "vb") { //
      filterData.priceMin.isRequired = false;
      filterData.priceMax.isRequired = false;

      filterData.priceMin.hideMe(false);
      filterData.priceMax.hideMe(false);
    } else { // gift
      filterData.priceMin.isRequired = false;
      filterData.priceMax.isRequired = false;

      filterData.priceMin.hideMe(true);
      filterData.priceMax.hideMe(true);
    }
    _refresh();
  }

  void onChangeBrandee(Brandee? brandee) {
    if (brandee?.id == null) return;
    SingleDynamicController<Brandee> subBrand = filterData.subBrand as SingleDynamicController<Brandee>;
    subBrand.changeParentId(brandee?.id ?? -1);
  }
}
