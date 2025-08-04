import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/ghanem_refactor/business_logic/categories_cubit/categories_cubit.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/search_screen/search_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';

import '../../../ghanem_refactor/new_filter/widgets/ticker_widget.dart';

class BuildCategoriesList extends StatefulWidget {
  const BuildCategoriesList({super.key});

  @override
  State<BuildCategoriesList> createState() => _BuildCategoriesListState();
}

class _BuildCategoriesListState extends State<BuildCategoriesList> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CategoriesCubit, CategoriesState>(
      builder: (context, state) {
        CategoriesCubit cubit = CategoriesCubit.get(context);
        return Container(
          alignment: Alignment.center,
          height: 83.h,
          child: cubit.parentLoading ? loadingWidget() : buildListCategory(cubit),
        );
      },
    );
  }

  Widget loadingWidget() => ShimmerHelper().buildCategoryShimmer();

  ListView buildListCategory(CategoriesCubit cubit) {
    return ListView.builder(
      physics: const BouncingScrollPhysics(),
      shrinkWrap: true,
      scrollDirection: Axis.horizontal,
      itemBuilder: (context, index) => Padding(
        padding: EdgeInsets.only(right: Dimensions.paddingSizeDefault),
        child: categoryItem(cubit, index),
      ),
      itemCount: cubit.categories.length,
    );
  }

  Widget categoryItem(CategoriesCubit cubit, int index) {
    return GestureDetector(
      onTap: () {
        // print(cubit.categories[index].id.toString());
        // print(cubit.categories[index].getName());
        Navigator.of(context).push(MaterialPageRoute(
          builder: (context) =>
              SearchScreen(categoryId: cubit.categories[index].id.toString(), categoryName: cubit.categories[index].getName()),
        ));
      },
      child: Column(
        children: [
          Container(
              // height: 56.h,
              // width: 56.w,
              alignment: Alignment.bottomCenter,
              padding: EdgeInsets.all(Dimensions.paddingSizeSmall),
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.all(Radius.circular(10)),
                shape: BoxShape.rectangle,
                color: AppColor.white,
                boxShadow: [
                  BoxShadow(
                    color: AppColor.shadowColor,
                    spreadRadius: 0.7,
                    blurRadius: 3,
                    offset: Offset(0, 2), // changes position of shadow
                  ),
                ],
              ),
              child: CachedNetworkImage(
                imageUrl: cubit.categories[index].image!,
                height: 25.sp,
                width: 25.sp,
                fit: BoxFit.contain,
              )),
          const SizedBox(height: 8),
          buildTitle(cubit, index),
        ],
      ),
    );
  }

  SizedBox buildTitle(CategoriesCubit cubit, int index) {
    List<String> titles = cubit.categories[index].getNames();
    return SizedBox(
        width: Dimensions.paddingSizeSmall + 25.sp + 8,
        height: titles.length * 30,
        child: ListView.builder(
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (_, i) =>
              TickerWidget(
                txt: titles[i] ?? "",
                fontSize: Dimensions.fontSizeSemiSmall,
                textStyle: const TextStyle(fontSize: 10, fontWeight: FontWeight.w600, color: Colors.black54),
              ),
          itemCount: titles.length,
        ));
  }
}
