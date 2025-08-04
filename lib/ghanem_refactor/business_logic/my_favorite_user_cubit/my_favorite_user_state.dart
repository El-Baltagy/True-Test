part of 'my_favorite_user_cubit.dart';

@immutable
abstract class MyFavoriteUserState {}

class MyFavoriteUserInitial extends MyFavoriteUserState {}

class MyFavoriteUserLoadingState extends MyFavoriteUserState {}
class MyFavoriteUserSuccessfullyState extends MyFavoriteUserState {
  final List<MyFavoriteUserResponseModel>? myFavoriteResponseModel;
  MyFavoriteUserSuccessfullyState(this.myFavoriteResponseModel);
}
class MyFavoriteUserErrorState extends MyFavoriteUserState {
  final String? error;
  MyFavoriteUserErrorState(this.error);
}

class SubscribeUserLoadingState extends MyFavoriteUserState {}

class SubscribeUserSuccessfullyState extends MyFavoriteUserState {
  final String? message;
  SubscribeUserSuccessfullyState(this.message);
}
class SubscribeUserErrorState extends MyFavoriteUserState {
  final String? error;
  SubscribeUserErrorState(this.error);
}

