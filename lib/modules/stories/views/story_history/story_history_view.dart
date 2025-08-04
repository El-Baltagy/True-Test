// import 'package:easy_localization/easy_localization.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:pull_to_refresh/pull_to_refresh.dart';
// import 'package:shop/app/utils/images.dart';
// import 'package:shop/data/models/product_model.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_story_item_grid_card.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_story_item_list_card.dart';
// import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
// import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
// import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
// import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
// import 'package:shop/modules/stories/data/responses/all_stories_response.dart';
// import 'package:shop/modules/stories/views/story_history/story_history_view_model.dart';
// import 'package:shop/translations/locale_keys.g.dart';
//
// class StoryHistory extends StatefulWidget {
//   const StoryHistory({super.key});
//
//   @override
//   State<StoryHistory> createState() => _StoryHistoryState();
// }
//
// class _StoryHistoryState extends State<StoryHistory> {
//   void _refresh() {
//     if (mounted) setState(() {});
//   }
//
//   late final StoryHistoryViewModel _model = StoryHistoryViewModel(_refresh);
//
//   @override
//   void initState() {
//     _model.init();
//     super.initState();
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: AppBodyTemplateWidget(
//         title: LocaleKeys.history.tr(),
//         child: SmartRefresher(
//           controller: _model.refreshController,
//           onRefresh: _model.onRefresh,
//           onLoading: _model.onLoading,
//           enablePullDown: true,
//           enablePullUp: true,
//           footer: UTI.footerForLoading(),
//           child: SingleChildScrollView(
//             child: Column(
//               mainAxisAlignment: MainAxisAlignment.center,
//               crossAxisAlignment: CrossAxisAlignment.center,
//               children: [
//                 const SizedBox(height: 5),
//                 body(),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget body() {
//     if (_model.isBodyLoading) return ShimmerHelper().buildProductShimmer();
//     if (_model.products.isEmpty) {
//       return dataEmptyWidget(noData: LocaleKeys.storyEmpty.tr(),
//           imageName: Images.storyEmptyImage,
//           height: 250.h, width: 250.w);
//     }
//     return listProducts();
//   }
//
//   Widget listProducts() {
//     return Column(
//       children: [
//         ListCardsWidget<StoryItemResponse>(
//           listItems: _model.products,
//           title: "${LocaleKeys.showingResults.tr()} ${_model.totalProducts.toString()} ",
//           widgetGrid: (item) => ProductGridItemCard(
//             productData: item.product ?? ProductModel(),
//             type: ProductScreenType.filter,
//             width: MediaQuery.of(context).size.width * 0.43,
//             onTap: () => _model.onTapProduct(item),
//           ),
//           widgetList: (item) => ProductListItemCard(
//             productData: item.product ?? ProductModel(),
//             type: ProductScreenType.filter,
//             width: MediaQuery.of(context).size.width * .4,
//             onTap: () => _model.onTapProduct(item),
//           ),
//         ),
//       ],
//     );
//   }
// }
