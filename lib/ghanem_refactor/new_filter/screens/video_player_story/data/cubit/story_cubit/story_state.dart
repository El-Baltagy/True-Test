part of 'story_cubit.dart';

@immutable
sealed class StoryState {}

final class StoryInitial extends StoryState {}



final class AddStoryLoadingState extends StoryState{}
final class SeenStoryState extends StoryState{}
final class AddStorySuccessfullyState extends StoryState {
  final DefaultResponse? defaultResponse;
  AddStorySuccessfullyState(this.defaultResponse);
}
final class AddStoryErrorState extends StoryState{}

final class DeleteStoryLoadingState extends StoryState{}
final class DeleteStorySuccessfullyState extends StoryState {
  final DefaultResponse? defaultResponse;
  DeleteStorySuccessfullyState(this.defaultResponse);
}
final class DeleteStoryErrorState extends StoryState{}

final class ProductStoryLoadingState extends StoryState{}
final class ProductStorySuccessfullyState extends StoryState {
  final List<MyProductWithoutStoryResponseModel>? myProductWithoutStoryModel;
  ProductStorySuccessfullyState(this.myProductWithoutStoryModel);
}
final class ProductStoryErrorState extends StoryState{}

