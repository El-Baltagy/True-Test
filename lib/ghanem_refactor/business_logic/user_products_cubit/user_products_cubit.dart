import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shared_responses/product_response.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/my_products_repo.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'user_products_state.dart';

class UserProductsCubit extends Cubit<UserProductsState> {
  UserProductsCubit() : super(UserProductsInitial());

  static UserProductsCubit get(BuildContext context) => BlocProvider.of(context);

  int getUserSub = 0;
  int getMyProductsIndex = 1;

  /// new changes by ali beliedy علي بليدي مر من هنا يا جدعاااان
  List<ProductModel> userProducts = [];
  ProductMeta productMeta = ProductMeta();
  final MyProductsRepo _repo = MyProductsImp();

  /// get my products  data
  Future<void> geUserProductsData({
    required String productId,
    required int page,
    bool onLoad = false,
    bool getSub = false,
  }) async {
    emit(LoadUserProductsDataState());
    final res = await _repo.getUserProducts(productId, page);
    if (getSub) (await _repo.getUserSub(productId)).fold((l) => null, (r) => getUserSub = r);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        print(l);
        emit(ErrorUserProductsDataState());
      },
      (r) {
        if (!onLoad) {
          userProducts = r.data ?? [];
        } else {
          // if (r.data?.isEmpty ?? true) ToastManager.show1Sec(LocaleKeys.noMoreDataToShow.tr());
          userProducts.addAll(r.data ?? []);
        }
        print("userProducts");
        print(userProducts.length);
        productMeta = r.meta!;
        emit(SuccessUserProductsDataState());
      },
    );
  }

  /// refresh data
  Future onRefresh({required String productId}) async {
    userProducts.clear();
    await Future.delayed(const Duration(milliseconds: 500));
    getMyProductsIndex = 1;
    geUserProductsData(productId: productId, page: 1);
  }

  /// load data
  Future onLoading({required String productId}) async {
    print('Loading more data');
    getMyProductsIndex++;
    final nextPage = productMeta.currentPage + 1;
    const onLoad = true;
    if (nextPage <= productMeta.lastPage) {
      await geUserProductsData(onLoad: onLoad, productId: productId, page: nextPage);
    } else {
      await geUserProductsData(onLoad: onLoad, productId: productId, page: nextPage);
    }
  }
}
