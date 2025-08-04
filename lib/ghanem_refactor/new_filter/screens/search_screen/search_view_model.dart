import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/services/google_maps_2.dart';
import 'package:shop/ghanem_refactor/business_logic/search_cubit/search_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/search_repo.dart';

class SearchViewModel {
  final RefreshController refreshController = RefreshController(initialRefresh: false);
  final TextEditingController controllerTextSearch = TextEditingController();

  final SearchResultCubit _cubit;
  final String? _categoryId;
  late final SearchRequest _data = SearchRequest(categoryId: _categoryId);
  final Function() _refresh;

  SearchViewModel(this._cubit, this._categoryId, this._refresh);

  // ====================== data ======================
  bool get isSelectLocation {
    print(_data.long != null && _data.late != null);
    return _data.long != null && _data.late != null;
  }

  String? locationNameToShow;

  String? disToShow;

  // ======================

  void init() {
    _data.clearButKeepCategoryId(); // مش انا اللي عاملها فمش عارف اي لازمتها هنا
    _cubit.searchResults.clear();
    _cubit.getSearchResultsData(page: 1, data: _data);
  }

  // ====================== taps ======================
  void onChangeTextSearch(String? search, String? categoryId) {
    _data.key = search;
    _data.categoryId = categoryId;
    reCallApi();
  }

  void reCallApi() {
    _cubit.getSearchResultsData(data: _data, page: 1);
  }

  void onLoadMore() async {
    await _cubit.onLoading(data: _data);
    refreshController.loadComplete();
  }

  void onRefresh() async {
    controllerTextSearch.clear();
    _data.clearButKeepCategoryId();
    locationNameToShow = null;
    await _cubit.onRefresh(data: _data);
    refreshController.refreshCompleted();
  }

  void onTapLocation(context) {
    showDialog(
      context: context,
      builder: (_) => Dialog(
        insetPadding: EdgeInsets.zero,
        child: MapSample2(
          onConfirm: _onConfirmMap,
          initLatLng: _data.getInitialLocation(),
          showDistance: true,
          initDistance: _data.distance,
        ),
      ),
    );
  }

  void deleteLocation() {
    _data.late = null;
    _data.long = null;
    _data.distance = null;
    locationNameToShow = null;
    disToShow = null;
    reCallApi();
    _refresh();
  }

  void _onConfirmMap(double late, double long, String locationName, double? distance) {
    locationNameToShow = locationName;
    disToShow = "(${(distance ?? 0).toInt()} KM)";
    _data.late = late;
    _data.long = long;
    _data.distance = distance;
    reCallApi();
    _refresh();
  }
}
