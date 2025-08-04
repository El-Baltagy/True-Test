import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/ghanem_refactor/business_logic/filter_result_cubit/filter_result_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/requests/request_builder.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/saved_search/save_history.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/confirm_dialog.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/dynamic_widgets/form_builder/form_builder.dart';
import 'package:shop/modules/add_edit_filter/fliters_builder_data/base_filter_data.dart';
import 'package:shop/modules/add_edit_filter/views/filter_v2/filter_v2.dart';

class FilterResultViewModel {
  late final FilterResultCubit _cubit = FilterResultCubit.get(_context);
  final BuildContext _context;

  // BaseFilterData filterData;
  // final Categoree _category;

  final FilterMode? filterMode;
  final SavedSearchMode? savedSearchMode;

  FilterResultViewModel(this._context, this.filterMode, this.savedSearchMode);

  String? sortBy;

  // ------------ data ---------------
  final RefreshController refreshController = RefreshController(initialRefresh: false);

  Map<String, dynamic>? _request;

  bool get isFilterMode => filterMode != null;

  bool get isSavedSearchMode => savedSearchMode != null;

  BaseFilterData? get filterData => filterMode?.filterData;

  String get categoryName => isFilterMode ? filterMode?.category.getName() ?? '' : savedSearchMode?.title ?? '';

  // ------------ init ---------------
  void init() async {
    _cubit.filterResults.clear();
    _cubit.getFilterResultsIndex = 1;
    if (isFilterMode) _request = await _handelRequestBeforeSendFilter(filterData!.toList.map((e) => e.$2).toList().getAllData());
    if (isSavedSearchMode) _request = savedSearchMode?.request.toRequestFilter();
    if (sortBy != null) _request?['sort'] = sortBy;
    _request?.removeWhere((key, value) => value == null || value.toString() == "");
    _cubit.geFilterResultsData(request: _request ?? {}, page: 1);
    print(_request ?? {});
  }

// ------------ taps ---------------
  void onRefresh() async {
    if (_request == null) return;
    await _cubit.onRefresh(request: _request!);
    refreshController.refreshCompleted();
  }

  void onLoadMore() async {
    if (_request == null) return;
    await _cubit.onLoading(request: _request!);
    refreshController.loadComplete();
  }

  onChangeFilterData(BaseFilterData newFilter) {
    // ToastManager.warning(newFilter.category.name ?? "");
    filterMode?.filterData = newFilter;
    init();
  }

  void onBack() => Navigator.of(_context).pop();

  void onTapFilter() =>  onBack();
  // void onTapFilter() => isSavedSearchMode ? onBack() : navigateAndFinish(context: _context, widget: FilterHomeScreenV2(category: filterMode!.filterData.category, initFilterData: filterData));

  void onTapSort() async {
    sortBy = await ConfirmDialog.sortBy(init: sortBy);
    init();
  }

  Future<Map<String, dynamic>> _handelRequestBeforeSendFilter(Map<String, dynamic> data) async {
    Map<String, dynamic> request = await AddProductRequest.fromMap(data);
    request.removeWhere((key, value) => value == null || value.toString() == "");

    if (request.containsKey("price_min") && !request.containsKey("price_max")) request["price_max"] = 99999999;
    if (request.containsKey("price_max") && !request.containsKey("price_min")) request["price_min"] = 0;

  //   if (request.containsKey('user_options') && request['user_options']!.startsWith('{')) {
  //     try {
  //       // Parse the JSON string
  //       final keyMap = Map<String, String>.from(json.decode(request['user_options']!));
  //
  //       // Build the new query parameters
  //       final newParams = <String, String>{};
  //       keyMap.forEach((k, v) {
  //         newParams['options[$k]'] = v;
  //       });
  //
  //       // Add any other existing parameters
  //       request.forEach((key, value) {
  //         if (key != 'key') {
  //           newParams[key] = value;
  //         }
  //       });
  //
  //       // Rebuild the URL
  //       return Uri.parse(baseUrl).replace(queryParameters: newParams).toString();
  //     } catch (e) {
  //       // If JSON parsing fails, return original URL
  //       // return originalUrl;
  //     }
  //   }
  // }
    return request;
  }
}

class FilterMode {
  BaseFilterData filterData;
  final Categoree category;

  FilterMode(this.filterData, this.category);
}

class SavedSearchMode {
  final SavedSearchOne request;
  final String? title;

  SavedSearchMode(this.request, this.title);
}
