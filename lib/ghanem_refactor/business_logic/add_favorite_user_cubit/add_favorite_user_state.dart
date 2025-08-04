part of 'add_favorite_user_cubit.dart';

@immutable
abstract class AddFavoriteUserState {}

class AddFavoriteUserInitial extends AddFavoriteUserState {}

class AddSubscribeUserLoadingState extends AddFavoriteUserState {}

class AddSubscribeUserSuccessfullyState extends AddFavoriteUserState {
  final String? message;
  AddSubscribeUserSuccessfullyState(this.message);
}

class AddSubscribeUserProductLoadingState extends AddFavoriteUserState {}

class AddSubscribeUserProductSuccessfullyState extends AddFavoriteUserState {
  final String? message;
  AddSubscribeUserProductSuccessfullyState(this.message);
}
class AddSubscribeUserProductErrorState extends AddFavoriteUserState {
  final String? error;
  AddSubscribeUserProductErrorState(this.error);
}
