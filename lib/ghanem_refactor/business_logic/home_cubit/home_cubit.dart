import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/data/webservices/api_services/home_services.dart';
import 'package:shop/ghanem_refactor/business_logic/categories_cubit/categories_cubit.dart';
import 'package:shop/modules/add_edit_filter/data/models/edit_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import '../../../app/helpers/app_local_storage.dart';
import '../../../app/services/ui_services/toast_manager/tost_manager.dart';
import '../../../data/models/slider_model.dart';
import '../../new_filter/data/models/home/MyProductUserModel.dart';
import '../../new_filter/data/repo/home_repo.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> with HomeServices {
  HomeCubit() : super(HomeInitial());

  static HomeCubit get([BuildContext? context]) => BlocProvider.of(context ?? navigatorKey.currentContext!);

  List<SliderResponseModel> sliderResponseModel = [];
  bool isLoadingValue = false;

  void addSlider({required SliderResponseModel slider}) async {
    sliderResponseModel.add(slider);
    emit(SliderSuccessState(sliderResponseModel));
  }

  void getSliderHome() {
    print('Loading slider...');
    isLoadingValue = true;
    emit(SliderLoadingState());

    HomeServices.getSlider().then(
      (value) {
        sliderResponseModel = value?.sliderResponseModel ?? [];
        emit(SliderSuccessState(sliderResponseModel));
      },
      onError: (error) {
        print('Error loading slider: $error');
        emit(SliderErrorState(error.toString()));
      },
    );
  }

  int getProductsRecommendationIndex = 1;

  /// new changes by ali beliedy
  List<ProductModel> recommendedProduct = [];
  ProductMeta productMeta = ProductMeta();
  final HomeRepo _repo = HomeImp();

  /// get Recommended  data
  Future<void> getRecommendedData({
    required int page,
    bool onLoad = false,
  }) async {
    print('AppLocalStorage.token AppLocalStorage.token ${AppLocalStorage.token}');
    emit(LoadRecommendedDataState());

    final res = await _repo.getHomeProduct(page);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ErrorRecommendedDataState());
      },
      (r) {
        if (!onLoad) {
          recommendedProduct = r.data ?? [];
        } else {
          // if (r.data?.isEmpty ?? true) ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          recommendedProduct.addAll(r.data ?? []);
        }
        productMeta = r.meta!;
        emit(SuccessRecommendedDataState());
      },
    );
  }

  /// refresh data

  void cleatRecommendedProduct() {
    recommendedProduct = [];
    productMeta = ProductMeta();
    emit(SuccessRecommendedDataState());
  }

  void onRefresh(context,RefreshController refreshController) async {
    recommendedProduct.clear();
    sliderResponseModel.clear();
 

    await Future.delayed(const Duration(milliseconds: 500));

    getProductsRecommendationIndex = 1;
    getSliderHome();

    BlocProvider.of<CategoriesCubit>(
      navigatorKey.currentContext!,
      listen: false,
    ).getParentCategories();
    getRecommendedData(page: 1);

    refreshController.refreshCompleted();
  }

  /// load data
  void onLoading(RefreshController refreshController) async {
    if (productMeta.currentPage == productMeta.lastPage) {
      return ;
    }
    print('Loading more data');

    getProductsRecommendationIndex++;
    final nextPage = productMeta.currentPage + 1;
    const onLoad = true;

    if (nextPage <= productMeta.lastPage) {
      await getRecommendedData(onLoad: onLoad, page: nextPage);
    }

    refreshController.loadComplete();
  }

  void updateProductAfterEdit(EditResponse response) {
    for (int i = 0; i < recommendedProduct.length; i++) {
      if (recommendedProduct[i].id == response.data?.id) {
        recommendedProduct[i] = response.data.toProductModel();
      }
    }
    emit(UpdateHomeProductAfterEditState());
  }

  void deleteProductAfterEdit(int id) {
    recommendedProduct.removeWhere((element) => element.id == id);
    emit(UpdateHomeProductAfterEditState());
  }
}
