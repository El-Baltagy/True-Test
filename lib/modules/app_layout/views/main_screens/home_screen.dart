import 'dart:io';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/ghanem_refactor/business_logic/categories_cubit/categories_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/get_version_cubit/get_version_cubit.dart';
import 'package:shop/ghanem_refactor/business_logic/home_cubit/home_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/common_widgets/appbar_search_row.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_grid_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/main.dart';
import 'package:shop/modules/app_layout/widgets/build_categories_list.dart';
import 'package:shop/modules/app_layout/widgets/custom_carousel_slider.dart';
import 'package:shop/translations/locale_keys.g.dart';

import '../../../../app/helpers/cache_helper.dart';
import '../../../../data/models/product_model.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
static getRequiredFunctionAtInit(){
  if (HomeCubit.get(navigatorKey.currentContext!).sliderResponseModel.isEmpty) {
    HomeCubit.get(navigatorKey.currentContext!).getSliderHome();
  }

  if (HomeCubit.get(navigatorKey.currentContext!).recommendedProduct.isEmpty) {
    HomeCubit.get(navigatorKey.currentContext!).getProductsRecommendationIndex = 1;
    HomeCubit.get(navigatorKey.currentContext!).getRecommendedData(page: 1);
  }

  BlocProvider.of<CategoriesCubit>(navigatorKey.currentContext!, listen: false).getParentCategories();

  GetVersionCubit getVersionCubit = BlocProvider.of<GetVersionCubit>(navigatorKey.currentContext!);
  if (Platform.isAndroid) {
    getVersionCubit.getMobileVersion(navigatorKey.currentContext!, type: "android");
  } else {
    getVersionCubit.getMobileVersion(navigatorKey.currentContext!, type: "ios");
  }
}
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    HomeScreen.getRequiredFunctionAtInit();


  }

  final RefreshController _refreshController = RefreshController(initialRefresh: false);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: SafeArea(
      child: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          HomeCubit homeCubit = HomeCubit.get(context);
          return Column(children: [
            Padding(
              padding: const EdgeInsets.all(0.0),
              child: AppBarSearchRow(productModel: homeCubit.recommendedProduct, isHomeScreen: true),
            ),
            Expanded(
                child: SmartRefresher(
                    controller: _refreshController,
                    onRefresh: () => HomeCubit.get(context).onRefresh(context,_refreshController),
                    onLoading: () => HomeCubit.get(context).onLoading(_refreshController),
                    enablePullDown: true,
                    // enablePullUp: false,
                    enablePullUp:((int.tryParse(homeCubit.productMeta.currentPage.toString())??0) <
                       ( int.tryParse(homeCubit.productMeta.lastPage.toString())??0))&&
                        ( int.tryParse(homeCubit.productMeta.currentPage.toString())??0)!=0,
                    footer: CustomFooter(
                      builder: (BuildContext context, LoadStatus? mode) {
                        Widget? body;

                        return SizedBox(
                          height: 55.0,
                          child: Center(child: body),
                        );
                      },
                    ),
                    child: SingleChildScrollView(
                        child: Column(children: [
                      sliderAdds(state, homeCubit),
                      Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.start, children: [
                            const BuildCategoriesList(),
                            BlocBuilder<HomeCubit, HomeState>(
                              builder: (context, state) {
                                var homeCubit = HomeCubit.get(context);
                                if (homeCubit.recommendedProduct.isEmpty && state is LoadRecommendedDataState) {
                                  return ShimmerHelper().buildProductShimmer();
                                }
                                if (homeCubit.recommendedProduct.isEmpty && state is SuccessRecommendedDataState) {
                                  return dataEmptyWidget(noData: LocaleKeys.noDataFounded.tr(), imageName: "product_not_found");
                                }

                                return ListCardsWidget<ProductModel>(
                                  listItems: homeCubit.recommendedProduct,
                                  title: LocaleKeys.newRecommendations.tr(),
                                  widgetGrid: (item) => ProductGridItemCard(
                                      productData: item,
                                      onDelete: () {},
                                      type: ProductScreenType.normal,
                                      width: MediaQuery.of(context).size.width * 0.43),
                                  widgetList: (item) => ProductListItemCard(
                                    onDelete: () {},
                                    productData: item,
                                    type: ProductScreenType.normal,
                                    width: MediaQuery.of(context).size.width * .4,
                                  ),
                                );
                              },
                            )
                          ]))
                    ]))))
          ]);
        },
      ),
    ));
  }

  Widget sliderAdds(HomeState state, HomeCubit homeCubit) {

    return homeCubit.sliderResponseModel.isEmpty
        ? Padding(
            padding: const EdgeInsets.all(5.0),
            child: ShimmerHelper().buildBasicShimmer(
              height: 200.h,
            ),
          )
        : CustomCarouselSlider(
            sliderResponseModel: homeCubit.sliderResponseModel,
            height: 200.h,
          );
  }


}
