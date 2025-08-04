import 'dart:async';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/translations/locale_keys.g.dart';
import '../../new_filter/data/repo/search_repo.dart';
import 'search_state.dart';

class SearchResultCubit extends Cubit<SearchState> {
  SearchResultCubit() : super(SearchResultInitial());

  static SearchResultCubit get(BuildContext context) => BlocProvider.of(context);

  int getSearchResultsIndex = 1;

  /// new changes by ali beliedy
  List<ProductModel> searchResults = [];
  ProductMeta productMeta = ProductMeta();
  final SearchRepo _repo = SearchImp();

  /// get search Results data

  Future<void> getSearchResultsData({required int page, bool onLoad = false, required SearchRequest data}) async {
    emit(LoadSearchResultDataState());
    if (searchResults.isNotEmpty) emit(UpdateSearchResultDataState());
    print(data.toRequest().toString());
    final res = await _repo.getSearchResult(data: data, page: page);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ErrorSearchResultDataState());
      },
      (r) {
        if (!onLoad) {
          searchResults = r.data ?? [];
        } else {
          // if (r.data?.isEmpty ?? true) ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          searchResults.addAll(r.data ?? []);
        }
        productMeta = r.meta!;
        emit(SuccessSearchResultDataState());
      },
    );
  }

  /// refresh data
  Future onRefresh({required SearchRequest data}) async {
    searchResults.clear();
    await Future.delayed(const Duration(milliseconds: 500));
    getSearchResultsIndex = 1;

    getSearchResultsData(page: 1, data: data);
  }

  bool enablePullUp() {
    return !isLastPage();
    // if(isLastPage() && searchResults.length <= 9) return false;
    // return searchResults.isNotEmpty;

  }
  bool isLastPage() {
    print(" productMeta.currentPage : ${productMeta.currentPage} , productMeta.lastPage : ${productMeta.lastPage}");
    if(productMeta.currentPage == null) return false;
    return (productMeta.currentPage??0) >= productMeta.lastPage;
    final nextPage = productMeta.currentPage + 1;
    return  !(nextPage <= productMeta.lastPage);
  }
  /// load data
  Future onLoading({required SearchRequest data}) async {
    if (productMeta.currentPage != productMeta.lastPage) {
      getSearchResultsIndex++;
      final nextPage = productMeta.currentPage + 1;
      const onLoad = true;
      if (nextPage <= productMeta.lastPage) {
        await getSearchResultsData(onLoad: onLoad, page: nextPage, data: data);
      }
    }
  }
}
