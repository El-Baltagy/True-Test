import 'package:shop/modules/stories/data/models/one_story_model.dart';

enum StoryModType { api, one }

abstract class StoryMod {
  final StoryModType type;

  StoryMod(this.type);
}

class OneStoryMod extends StoryMod {
  final OneStoryModel story;

  OneStoryMod({required this.story}) : super(StoryModType.one);
}

class ApiStoryMod extends StoryMod {
  ApiStoryMod() : super(StoryModType.api);
}

extension StoryModTypeEx on StoryModType? {
  bool isApi() => this == StoryModType.api;

  bool isSingle() => this == StoryModType.one;
}
