import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/data/models/MyFavoriteUserModel.dart';
import 'package:shop/data/models/product_page.dart';
import 'package:shop/data/webservices/api_services/my_favorite_user_service.dart';

part 'my_favorite_user_state.dart';

class MyFavoriteUserCubit extends Cubit<MyFavoriteUserState> {
  MyFavoriteUserCubit() : super(MyFavoriteUserInitial());

  static MyFavoriteUserCubit get(BuildContext context) => BlocProvider.of(context);

  ProductPage wishSubScribeList = ProductPage.empty();

  List<MyFavoriteUserResponseModel>? myFavoriteResponseModel;

  getMyFavoriteUser(String favoriteUserId) {
    emit(MyFavoriteUserLoadingState());
    MyFavoriteUserService.getMyFavoriteUser(favoriteUserId).then((value) {
      myFavoriteResponseModel = value?.subscribers;
      emit(MyFavoriteUserSuccessfullyState(myFavoriteResponseModel));
    });
  }

  addSubscribeUser(String favoriteUserId) {
    emit(SubscribeUserLoadingState());
    MyFavoriteUserService.setSubscribeUser(favoriteUserId).then((value) {
      emit(SubscribeUserSuccessfullyState(value?.message));
    });
  }

  deleteSubscribeUser(String favoriteUserId) {
    emit(SubscribeUserLoadingState());
    print('favoriteUserId');
    print(favoriteUserId);
    MyFavoriteUserService.deleteSubscribeUser(favoriteUserId).then((value) {
      print('success message');
      print(value?.message);
      emit(SubscribeUserSuccessfullyState(value?.message));
    });
  }

  void clearFavoriteUsers() {
    myFavoriteResponseModel = null;
    wishSubScribeList = ProductPage.empty();
  }
}
