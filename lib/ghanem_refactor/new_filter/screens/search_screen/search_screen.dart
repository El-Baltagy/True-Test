import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/search_screen/search_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_grid_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/body_template_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/search_text_field_widget/search_text_field_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import '../../../../data/models/product_model.dart';
import '../../../../translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import '../../../business_logic/search_cubit/search_cubit.dart';
import '../../../business_logic/search_cubit/search_state.dart';
import '../../widgets/widget_state.dart';
import '../widgets/list_cards.dart';
import '../widgets/product_item_list_card.dart';

class SearchScreen extends StatefulWidget {
  final String? categoryId, categoryName;

  const SearchScreen({super.key, this.categoryId, this.categoryName});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  late var searchResultCubit = SearchResultCubit.get(context);

  void _refresh() {
    if (mounted) setState(() {});
  }

  late final SearchViewModel _model = SearchViewModel(SearchResultCubit.get(context), widget.categoryId, _refresh)..init();
  String? searchKey = "";

  @override
  build(BuildContext context) {
    // print('.............aaaaaaaaaaaa\n\n\n\n\n\n\n ${widget.categoryId}');
    return Scaffold(
      body: InkWell(
        onTap: () => FocusScope.of(context).requestFocus(FocusNode()),
        child: SafeArea(
            child: AppBodyTemplateWidget(
          title: widget.categoryName ?? LocaleKeys.search.tr(),
          child: BlocBuilder<SearchResultCubit, SearchState>(
            builder: (context, state) {
              return Column(
                children: [
                  const SizedBox(height: 5),
                  searchTextField(),
                  const SizedBox(height: 5),
                  if (_model.locationNameToShow != null) ...[locationWidget(), 5.heightBox],
                  Expanded(
                    child: SmartRefresher(
                      controller: _model.refreshController,
                      onRefresh: _model.onRefresh,
                      onLoading: _model.onLoadMore,
                      enablePullDown: true,
                      enablePullUp: searchResultCubit.enablePullUp(),
                      footer: UTI.customFooter2(isLastPage: searchResultCubit.isLastPage),
                      // footer: UTI.footerForLoading(noMoreData: searchResultCubit.searchResults.isNotEmpty),
                      child: SingleChildScrollView(
                        physics: const NeverScrollableScrollPhysics(),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            BlocBuilder<SearchResultCubit, SearchState>(
                              builder: (context, state) {
                                if (searchResultCubit.searchResults.isEmpty && state is LoadSearchResultDataState) {
                                  return ShimmerHelper().buildProductShimmer();
                                }
                                if (searchResultCubit.searchResults.isEmpty && state is SuccessSearchResultDataState) {
                                  return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                }
                                if ((state is ErrorSearchResultDataState) && searchResultCubit.searchResults.isEmpty) {
                                  return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                }

                                return Column(
                                  children: [
                                    if (state is UpdateSearchResultDataState) updateLine(),
                                    ListCardsWidget<ProductModel>(
                                      listItems: searchResultCubit.searchResults,
                                      title: "${LocaleKeys.showingResults.tr()} ${searchResultCubit.productMeta.total.toString()} ",
                                      widgetGrid: (item) => ProductGridItemCard(
                                        productData: item,
                                        type: ProductScreenType.filter,
                                        width: MediaQuery.of(context).size.width * 0.43,
                                      ),
                                      widgetList: (item) => ProductListItemCard(
                                        productData: item,
                                        type: ProductScreenType.filter,
                                        width: MediaQuery.of(context).size.width * .4,
                                      ),
                                    ),
                                    const SizedBox(height: 10),
                                  ],
                                );
                              },
                            )

                            // 15.heightBox,
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        )),
      ),
    );
  }

  Row searchTextField() {
    return Row(
                  children: [
                    Expanded(
                      child: SearchTextFieldWidget(
                        controller: _model.controllerTextSearch,
                        onChanged: (p0) => _model.onChangeTextSearch(p0, widget.categoryId),
                      ),
                    ),
                    locationButton,
                    const SizedBox(width: 10),
                  ],
                );
  }

  Row locationWidget() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Expanded(
          child: Container(
            // width: 200,
            margin: const EdgeInsets.all(10),

            padding: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(5),
              color: AppColor.primary,
            ),
            child: Row(
              children: [
                const SizedBox(width: 5),
                Expanded(child: Text(_model.locationNameToShow ?? '', maxLines: 1, overflow: TextOverflow.ellipsis)),
                Text(_model.disToShow ?? ''),
                // Text(_model.locationNameToShow!),
                InkWell(onTap: _model.deleteLocation, child: const Icon(Icons.close)),
              ],
            ),
          ),
        ),
        SizedBox(width: 60.h + 10),
      ],
    );
  }

  Widget get locationButton {
    return Stack(
      children: [
        InkWell(
          onTap: () => _model.onTapLocation(context),
          child: Container(
            height: 45.h,
            width: 60.h,
            decoration: BoxDecoration(color: AppColor.primary, borderRadius: BorderRadius.circular(Dimensions.radiusDefault)),
            child: const Icon(Icons.location_on_outlined, color: Colors.white),
          ),
        ),
        // if (_model.isSelectLocation) deleteLocationButton(),
      ],
    );
  }

  Positioned deleteLocationButton() {
    return Positioned(
      top: 0,
      right: 0,
      child: InkWell(
        onTap: _model.deleteLocation,
        child: Container(
          decoration: BoxDecoration(color: Colors.purple.shade200, borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(5))),
          child: const Icon(Icons.close, size: 20),
        ),
      ),
    );
  }
}
