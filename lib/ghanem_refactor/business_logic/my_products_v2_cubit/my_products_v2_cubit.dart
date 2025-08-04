import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/edit_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/my_products_repo.dart';
import 'package:shop/main.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'my_products_v2_state.dart';

class MyProductV2Cubit extends Cubit<MyProductV2State> {
  MyProductV2Cubit() : super(MyProductInitial());

  static MyProductV2Cubit get(BuildContext context) => BlocProvider.of(context);

  int getMyProductsIndex = 1;

  refresh(){
    emit(MyProductInitial());
  }

  int getUserSub = 0;
  /// new changes by ali beliedy
  List<ProductModel>? myProducts;
  ProductMeta productMeta = ProductMeta();
  final MyProductsRepo _repo = MyProductsImp();

  /// get my products  data
  Future<void> geMyProductsData({
    required int page,
    bool onLoad = false,
    bool getSub = false,

  }) async {
    print('myProducts myProducts ${myProducts?.length}');
    emit(LoadMyProductDataState());
    final res = await _repo.getMyProducts(page);
    if (getSub) (await _repo.getUserSub((loginResponse?.user?.id??-1).toString())).fold((l) => null, (r) => getUserSub = r);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ErrorMyProductDataState());
      },
      (r) {
        if (!onLoad) {
          myProducts = r.data ?? [];
        } else {
          // if(r.data?.isEmpty??true)ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          myProducts?.addAll(r.data ?? []);
          print('myProducts myProducts ${myProducts?.length}');
        }
        productMeta = r.meta!;
        emit(SuccessMyProductDataState());
      },
    );
  }

  /// get my products  data
  Future<void> deleteProductItem(context, {required String productId, required String reason}) async {
    emit(LoadDeleteProductState());
    final res = await _repo.deleteProduct(productId: productId,reason:  reason);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);

        emit(ErrorDeleteProductState());
      },
      (r) {
        emit(SuccessDeleteProductState(successMessage: r.message));
      },
    );
  }

  /// refresh data
  void onRefresh(RefreshController refreshController) async {
    myProducts?.clear();
    await Future.delayed(const Duration(milliseconds: 500));
    getMyProductsIndex = 1;
    geMyProductsData(page: 1);
    refreshController.refreshCompleted();
  }

  bool isLastPage() => (productMeta.currentPage??0) >=( productMeta.lastPage??0);
  /// load data
  void onLoading(RefreshController refreshController) async {
    print('Loading more data');
    getMyProductsIndex++;
    final nextPage = productMeta.currentPage + 1;
    const onLoad = true;
    if (nextPage <= productMeta.lastPage) {
      await geMyProductsData(onLoad: onLoad, page: nextPage);
    } else {
      // await geMyProductsData(onLoad: onLoad, page: nextPage);
    }
    refreshController.loadComplete();
  }

  void updateProductAfterEdit(EditResponse response) {
    for (int i = 0; i < myProducts!.length; i++) {
      if (myProducts![i].id == response.data?.id) {
        myProducts![i] = response.data.toProductModel();
      }
    }
    emit(UpdateProductAfterEditState());
  }

  void deleteProductAfterEdit(int id) {
    myProducts?.removeWhere((element) => element.id == id);
    emit(UpdateProductAfterEditState());
  }

  void clearProductAfterLogout() {
    myProducts = null;
  }
}
