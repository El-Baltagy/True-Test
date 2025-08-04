import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/app/utils/images.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/data/model/all_story_video_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/video_player_story/views/story_history_screen/story_history_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_grid_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/modules/app_layout/views/app_layout.dart';
import 'package:shop/modules/stories/data/responses/all_stories_response.dart';
import 'package:shop/modules/stories/views/story_history/story_history_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../data/model/share_video_story_data_model.dart';
import '../../widget/history_story_widget/product_story_item_grid_card.dart';
import '../../widget/history_story_widget/product_story_item_list_card.dart';
import '../story_video_single_screen/story_video_single_screen.dart';

class StoryHistory extends StatefulWidget {
  const StoryHistory({super.key});

  @override
  State<StoryHistory> createState() => _StoryHistoryState();
}

class _StoryHistoryState extends State<StoryHistory> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final StoryHistoryViewModel _model = StoryHistoryViewModel(_refresh);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {

    return AppBodyTemplateWidget(
      title: LocaleKeys.history.tr(),
      child: SmartRefresher(
        physics: ScrollPhysics(),
        controller: _model.refreshController,
        onRefresh: _model.onRefresh,
        onLoading: _model.onLoading,
        enablePullDown: true,
        enablePullUp:_model.products.isEmpty?false: !_model.isLastPage(),
        footer: UTI.customFooter2(isLastPage: _model.isLastPage),
        // footer: UTI.footerForLoading(noMoreData: _model.isLastPage),
        child: body(),
      ),
    );
  }

  Widget body() {
    if (_model.isBodyLoading) return ShimmerHelper().buildProductShimmer();
    if (_model.products.isEmpty) {
      return dataEmptyWidget(
          noData: LocaleKeys.storyEmpty.tr(),
          imageName: Images.storyEmptyImage,
          height: 250.h,
          width: 250.w);
    }
    return listProducts();
  }


  Widget listProducts() {
    return ListCardsWidget<AllStoryVideoResponseModel>(
      listItems: _model.products,
      title: LocaleKeys.newRecommendations.tr(),
      widgetGrid: (item) => ProductStoryGridItemCard(
          allStoryVideoResponseModel: item, onTap: () {
            navigateToStoryVideoWidget(item);
          }, width: MediaQuery.of(context).size.width * 0.43),
      widgetList: (item) => ProductStoryListItemCard(
          allStoryVideoResponseModel: item,
          onTap: () {
            print('item.isLikeVideo ${item.likes}');
            print('item.isLikeVideo ${item.isLikeVideo}');
            print('item.isLikeVideo ${item.views}');
            print('item.isLikeVideo ${item.videoPath}');
            navigateToStoryVideoWidget(item);
          },
          width: MediaQuery.of(context).size.width * .4),
    );
  }

  void navigateToStoryVideoWidget(AllStoryVideoResponseModel item) {
    print('item.isLikeVideo ${item.isLikeVideo}');
    navigateTo(widget: StoryVideoSingleScreen(
      storyDataModel: ShareVideoStoryDataModel(
          productId: item.product?.id.toString(),
          storyId: item.id.toString(),
          videoPath: item.videoPath ?? "",
          userId: item.user?.id,
          productName: item.product?.name,
          storyIsLike: item.isLikeVideo,  /// todo change to 1 or 0 from api data
          storyLikeNumberViews: item.likes, /// todo change to number like views
          storyNumberViews: item.views.toString()),
      isShareStory: false,
    ));
  }
}
