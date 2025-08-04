import 'package:dartz/dartz.dart';
import 'package:shop/app/common/error_handler/failure.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/options.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/states.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_brand.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/sub_catigory.dart';
import 'package:shop/ghanem_refactor/new_filter/data_source/api_constants_v2.dart';

abstract class ProductDataRepo {
  Future<Either<Failure, CategoriesResponse>> getCategories();

  Future<Either<Failure, SubCategoryResponse>> getSubCategories(int categoryId);

  Future<Either<Failure, BrandsResponse>> getBrands(int categoryId);

  Future<Either<Failure, SubBrandsResponse>> getSubBrands(int branchId);

  Future<Either<Failure, OptionsResponse>> getOptions(int categoryId);

  Future<Either<Failure, StatesResponse>> getStates(int stateId);
}

class ProductDataImp implements ProductDataRepo {
  @override
  Future<Either<Failure, BrandsResponse>> getBrands(int categoryId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.brands(categoryId.toString()),
      asObject: (v) => BrandsResponse.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, CategoriesResponse>> getCategories() async {
    return await handleResponse(
      endPoint: ApiConstantsV2.categories,
      asObject: (v) => CategoriesResponse.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, OptionsResponse>> getOptions(int categoryId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.options(categoryId.toString()),
      asObject: (v) => OptionsResponse.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, SubCategoryResponse>> getSubCategories(int categoryId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.subCategories(categoryId.toString()),
      asObject: (v) => SubCategoryResponse.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, StatesResponse>> getStates(int stateId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.states(stateId.toString()),
      asObject: (v) => StatesResponse.fromJson(v),
      method: DioMethod.get,
    );
  }

  @override
  Future<Either<Failure, SubBrandsResponse>> getSubBrands(int branchId) async {
    return await handleResponse(
      endPoint: ApiConstantsV2.subBrands(branchId.toString()), // todo sub brandes
      asObject: (v) => SubBrandsResponse.fromJson(v),
      method: DioMethod.get,
    );
  }
}

class ProductDataCache implements ProductDataRepo {
  static void clearCache() => _cacheMap.clear();

  static final Map<String, dynamic> _cacheMap = {};

  static final ProductDataRepo _repo = ProductDataImp();

  String _generateKey(String name, int id) {
    return "$name|$id";
  }

  @override
  Future<Either<Failure, BrandsResponse>> getBrands(int categoryId) async {
    String key = _generateKey("getBrands", categoryId);
    if (_cacheMap[key] == null) {
      var res = await _repo.getBrands(categoryId);
      res.fold((l) => null, (r) => _cacheMap[key] = res);

      return res;
    }
    return _cacheMap[key];
  }

  @override
  Future<Either<Failure, CategoriesResponse>> getCategories() async {
    String key = _generateKey("getCategories", -777);
    if (_cacheMap[key] == null) {
      var res = await _repo.getCategories();
      res.fold((l) => null, (r) {
        _cacheMap[key] = res;
      });
      return res;
    }
    return _cacheMap[key];
  }

  @override
  Future<Either<Failure, OptionsResponse>> getOptions(int categoryId) async {
    String key = _generateKey("getOptions", categoryId);
    if (_cacheMap[key] == null) {
      var res = await _repo.getOptions(categoryId);
      res.fold((l) => null, (r) {
        _cacheMap[key] = res;
      });
      return res;
    }
    return _cacheMap[key];
  }

  @override
  Future<Either<Failure, SubCategoryResponse>> getSubCategories(int categoryId) async {
    String key = _generateKey("getSubCategories", categoryId);
    if (_cacheMap[key] == null) {
      var res = await _repo.getSubCategories(categoryId);
      res.fold((l) => null, (r) {
        _cacheMap[key] = res;
      });
    }
    return _cacheMap[key];
  }

  @override
  Future<Either<Failure, StatesResponse>> getStates(int stateId) async {
    String key = _generateKey("getStates", stateId);
    if (_cacheMap[key] == null) {
      var res = await _repo.getStates(stateId);
      res.fold((l) {
        return [];
      }, (r) {
        _cacheMap[key] = res;
        return res;
      });
    }
    return _cacheMap[key];
  }

  @override
  Future<Either<Failure, SubBrandsResponse>> getSubBrands(int branchId) async {
    String key = _generateKey("getSubBrands", branchId);
    if (_cacheMap[key] == null) {
      var res = await _repo.getSubBrands(branchId);
      res.fold((l) => null, (r) => _cacheMap[key] = res);
      return res;
    }
    return _cacheMap[key];
  }
}
