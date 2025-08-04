import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/data/models/product_model.dart';
import '../../../app/services/ui_services/toast_manager/tost_manager.dart';
import '../../new_filter/data/models/product_details_model/product_details_model.dart';
import '../../new_filter/data/repo/my_products_repo.dart';

part 'new_product_details_state.dart';

class NewProductDetailsCubit extends Cubit<NewProductDetailsState> {
  NewProductDetailsCubit() : super(NewProductDetailsInitial());

  static NewProductDetailsCubit get(BuildContext context) => BlocProvider.of(context);
  final MyProductsRepo _repo = MyProductsImp();
  List<ProductModel> recommendedProduct = []; // todo

  Future getRecommendedProduct(int productId) async {
    final res = await _repo.getRecommended5(productId);
    res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ErrorRecommendedState());
      },
      (r) {
        recommendedProduct = r.data ?? [];
        emit(SuccessRecommendedState());
      },
    );

    // await Future.delayed(const Duration(milliseconds: 5000));
    // recommendedProduct = HomeCubit.get(navigatorKey.currentContext!).recommendedProduct;
    // emit(SuccessRecommendedState());
    // print("ok");
  }

  Future<NewProductDetailsModel?> getProductDetailsData({String? productId}) async {
    emit(LoadNewProductDetailsState());
    final recommended = getRecommendedProduct(int.tryParse(productId ?? "-1") ?? -1);
    await recommended;
    final res = await _repo.detailsProducts(productId!);
    return res.fold(
      (l) {
        ToastManager.handelFailure(l);
        emit(ErrorNewProductDetailsState());
        return null;
      },
      (r) async {
        emit(SuccessNewProductDetailsState());
        return r;
      },
    );
  }
}
