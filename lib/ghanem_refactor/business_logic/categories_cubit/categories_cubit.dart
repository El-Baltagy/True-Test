import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/app/services/ui_services/toast_manager/tost_manager.dart';
import 'package:shop/data/models/product_page.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';

part 'categories_state.dart';

class CategoriesCubit extends Cubit<CategoriesState> {
  CategoriesCubit() : super(CategoriesInitial());

  static CategoriesCubit get(BuildContext context) => BlocProvider.of(context);
  List<Categoree> categories = [];
  bool parentLoading = false;

  // Map<int, ProductPage> productsByCategory = {};

  final ProductDataRepo _rep = ProductDataCache();

  getParentCategories() async {
    emit(ParentLoadingState());
    parentLoading = true;
    final res = await _rep.getCategories();
    res.fold(
      (l) => ToastManager.handelFailure(l),
      (r) => categories = r.data ?? [],
    );
    parentLoading = false;
    emit(SuccessParentsState());
  }
}
