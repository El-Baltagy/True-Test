import 'package:auto_size_text/auto_size_text.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/business_logic/filter_result_cubit/filter_result_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/filter_result_cubit/filter_result_cubit_state.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/filter_items_row_2.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/add_edit_filter/views/filter_result_screen/filter_result_view_model.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../ghanem_refactor/new_filter/screens/widgets/product_item_grid_card.dart';

class FilterResultScreen extends StatefulWidget {
  final FilterMode? filterMode;
  final SavedSearchMode? savedSearchMode;

  const FilterResultScreen({
    super.key,
    this.filterMode,
    this.savedSearchMode,
  });

  @override
  State<FilterResultScreen> createState() => _FilterResultScreenState();
}

class _FilterResultScreenState extends State<FilterResultScreen> {
  late final FilterResultViewModel _model =
  FilterResultViewModel(context, widget.filterMode, widget.savedSearchMode);

  @override
  void initState() {
    _model.init();
    super.initState();
  }
  late  FilterResultCubit filterResultCubit = FilterResultCubit.get(context);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvoked: (didPop) {
        if(didPop) return;
        _model.onBack();
      },
      child: Scaffold(
        body: SafeArea(
          child: BlocBuilder<FilterResultCubit, FilterResultState>(
  builder: (context, state) {
    return SmartRefresher(
            controller: _model.refreshController,
            onRefresh: _model.onRefresh,
            onLoading: _model.onLoadMore,
            enablePullDown: true,
            enablePullUp:  filterResultCubit.filterResults.isNotEmpty  ,
            // when loading more data this widget will show in the bottom of screen
            footer: CustomFooter(
              builder: (BuildContext context, LoadStatus? mode) {
                Widget? body;
                if (mode == LoadStatus.loading) {
                  body = const CircularProgressIndicator();
                }

                return SizedBox(
                  height: 55.0,
                  child: Center(child: body),
                );
              },
            ),
            child: Container(
              color: AppColor.primary,
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    22.heightBox,
                    Padding(padding: EdgeInsets.symmetric(horizontal: 15.h),
                      child: Row(
                        children: [
                          GestureDetector(
                            onTap: _model.onBack,
                            child: Icon(Icons.arrow_back_ios, color: AppColor.white, size: 25.sp),
                          ),
                          Expanded(
                            child: Center(
                              child: AutoSizeText(
                                _model.categoryName,
                                style: const TextStyle(color: AppColor.white, fontWeight: FontWeight.w400, fontSize: 15.0),
                              ),))])
                    ),
                    10.heightBox,

                    Transform.translate(
                      offset: const Offset(0, 1),
                      child: Container(
                        decoration: const BoxDecoration(
                          color: AppColor.white,
                          borderRadius: BorderRadius.only(topLeft: Radius.circular(15), topRight: Radius.circular(15)),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            const SizedBox(height: 10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                if (_model.isFilterMode) filterIcon(),
                                const SizedBox(),
                                sortIcon(),
                              ],
                            ),
                            if (_model.isFilterMode) 10.heightBox,

                            if (_model.isFilterMode) FilterItemsRow2(filterDataController: _model.filterData!, onDeleteItem: _model.onChangeFilterData, onTapItem: _model.onTapFilter),
                            10.heightBox,
                            BlocBuilder<FilterResultCubit, FilterResultState>(
                              builder: (context, state) {
                                if (filterResultCubit.filterResults.isEmpty && state is LoadFilterResultDataState) {
                                  return ShimmerHelper().buildProductShimmer();
                                }
                                // if (true) {
                                if (filterResultCubit.filterResults.isEmpty && state is SuccessFilterResultDataState) {
                                  return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                }
                                if (state is ErrorFilterResultDataState) {
                                  return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                }

                                return ListCardsWidget<ProductModel>(
                                  listItems: filterResultCubit.filterResults,
                                  title: "${LocaleKeys.showingResults.tr()} ${filterResultCubit.productMeta?.total??0} ${_model.categoryName}",
                                  widgetGrid: (item) => ProductGridItemCard(
                                    productData: item,
                                    type: ProductScreenType.filter,
                                    width: MediaQuery.of(context).size.width * 0.43,
                                  ),
                                  widgetList: (item) => ProductListItemCard(
                                    productData: item,
                                    type: ProductScreenType.filter,
                                    width: MediaQuery.of(context).size.width * .4,
                                    onDelete: () {},
                                  ),
                                );
                              },
                            )

                            // 15.heightBox,
                          ],
                        ),
                      ),
                    ),
                    // 15.heightBox,
                  ],
                ),
              ),
            ),
          );
  },
),
        ),
      ),
    );
  }

  Widget filterIcon() => iconBuilder(SvgPicture.asset("assets/images/svg/filter.svg", color: AppColor.white), _model.onTapFilter);
  Widget sortIcon() => iconBuilder(const Icon(Icons.sort_rounded,color: Colors.white), _model.onTapSort);
  Widget iconBuilder(Widget child,Function()? onTap){
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10.0),
      child: Row(
        children: [
          GestureDetector(
            onTap: onTap,
            child: Container(
              height: 50,
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(10.0), color: AppColor.primary),
              padding: EdgeInsets.symmetric(
                vertical: Dimensions.paddingSize,
                horizontal: Dimensions.paddingSizeDefault,
              ),
              child: child,
            ),
          ),
        ],
      ),
    );
  }
}
