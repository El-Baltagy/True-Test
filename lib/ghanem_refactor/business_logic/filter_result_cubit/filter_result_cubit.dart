import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/translations/locale_keys.g.dart';
import '../../../modules/add_edit_filter/data/repo/product_control_repo.dart';
import 'filter_result_cubit_state.dart';


class FilterResultCubit extends Cubit<FilterResultState>   {
  FilterResultCubit() : super(FilterResultInitial());

  static FilterResultCubit get(BuildContext context) => BlocProvider.of(context);


  int getFilterResultsIndex = 1;
  /// new changes by ali beliedy
  List<ProductModel> filterResults = [];
  ProductMeta? productMeta = ProductMeta();
  final ProductControlRepo _repoAdd = ProductControlImp();
  /// get filter Results data
  Future<void> geFilterResultsData({
    required Map<String, dynamic> request,
    required int page,
    bool onLoad = false,
  }) async {

    emit(LoadFilterResultDataState());

    final res = await _repoAdd.filter(request,getFilterResultsIndex);
    res.fold(
          (l) {
        ToastManager.handelFailure(l);

        print(l);
        emit(ErrorFilterResultDataState());
      },
          (r) {
        if (!onLoad) {
          filterResults = r.data ?? [];
        } else {
          // if(r.data?.isEmpty??true)ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          filterResults.addAll(r.data ?? []);
        }
        print("FilterResults");
        print(filterResults.length);
        productMeta = r.meta;
        emit(SuccessFilterResultDataState());
      },
    );
  }
  /// get filter  data


  /// refresh data
  Future onRefresh({required Map<String, dynamic> request,}) async {
    filterResults.clear();
    await Future.delayed(const Duration(milliseconds: 500));
    getFilterResultsIndex = 1;
    geFilterResultsData(request: request,page: 1);

  }
  /// load data
  Future onLoading({required Map<String, dynamic> request,}) async {
    print('Loading more data');
    getFilterResultsIndex++;
    final int nextPage = (productMeta?.currentPage??0) + 1;
    const onLoad = true;
    if (nextPage <= productMeta?.lastPage) {
      await geFilterResultsData(request: request,onLoad: onLoad, page: nextPage);
    } else {
      await geFilterResultsData(request: request,onLoad: onLoad, page: nextPage);
    }
  }



}



