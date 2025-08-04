part of 'new_product_details_cubit.dart';

@immutable
abstract class NewProductDetailsState {}

class NewProductDetailsInitial extends NewProductDetailsState {}

class LoadNewProductDetailsState extends NewProductDetailsState {}

class SuccessNewProductDetailsState extends NewProductDetailsState {
  // final NewProductDetailsModel? productDetailsModel;
  //
  // SuccessNewProductDetailsState({this.productDetailsModel});
}

class ErrorNewProductDetailsState extends NewProductDetailsState {}

class LoadDeleteProductState extends NewProductDetailsState {}

class ErrorDeleteProductState extends NewProductDetailsState {}

class SuccessRecommendedState extends NewProductDetailsState {}

class ErrorRecommendedState extends NewProductDetailsState {}
