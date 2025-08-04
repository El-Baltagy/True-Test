import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/shop_home/shop_home_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shimmer.dart';
import 'package:shop/translations/locale_keys.g.dart';

class ShopHome extends StatefulWidget {
  const ShopHome({super.key});

  @override
  State<ShopHome> createState() => _ShopHomeState();
}

class _ShopHomeState extends State<ShopHome> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final ShopHomeViewModel _model = ShopHomeViewModel(_refresh);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  final double paddingSize = .1 / 2;
  late final double basicPadding = context.width * paddingSize;
  late final double basicWidth = context.width * (.47 - paddingSize * 1.5);
  late final double basicHeight = 180;

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(LocaleKeys.shops.tr()),
        leading: InkWell(onTap: () => _model.onTapBack(context), child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
      ),
      // body: _model.isBodyBusy ? loadingWidget() : body(),
      body: body(),
    );
  }

  Widget body() => SmartRefresher(
        controller: _model.refreshController,
        onLoading: _model.onLoading,
        onRefresh: _model.onRefresh,
        enablePullDown: true,
        enablePullUp:! _model.isLastPage(),
        footer: UTI.customFooter2(isLastPage: _model.isLastPage),
        // footer: UTI.footerForLoading(),
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.all(basicPadding),
            child: Wrap(
              alignment: WrapAlignment.spaceBetween,
              runSpacing: basicPadding,
              spacing: basicPadding,
              children: _model.isBodyBusy
                  ? loadingShimmer()
                  : List.generate(
                      _model.shops.length,
                      (index) => oneShop(_model.shops[index]),
                    ),
            ),
          ),
        ),
      );

  List<Widget> loadingShimmer() => List.generate(
      19,
      (index) => Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ShimmerHelper().buildBasicShimmer(width: basicWidth, height: basicHeight * .6),
              box(),
              ShimmerHelper().buildBasicShimmer(width: basicWidth * .5, height: basicHeight * .1),
              box(),
              ShimmerHelper().buildBasicShimmer(width: basicWidth, height: basicHeight * .1),
              box(),
              ShimmerHelper().buildBasicShimmer(width: basicWidth, height: basicHeight * .1),
            ],
          ));

  Widget oneShop(Shops shop) => InkWell(
        onTap: () => _model.onTapShop(shop, context),
        child: SizedBox(
          width: basicWidth,
          // height: basicHeight,
          // decoration: BoxDecoration(color: randomColor, borderRadius: BorderRadius.circular(5)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Container(
                decoration: BoxDecoration(borderRadius: BorderRadius.circular(5), border: Border.all(color: Colors.grey.shade300)),
                padding: const EdgeInsets.all(0),
                child: UTI.cachedImage(shop.user.getImageUrl(),
                    isImageOval: false,
                    height: basicHeight * .6, radius: 5, width: basicWidth),
              ),
              box(),
              SizedBox(
                  // height: basicHeight * (.4 / 3),
                  child: Text(shop.shopName ?? '',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      textAlign: TextAlign.start,
                      style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18))),
              box(),
              SizedBox(
                  height: basicHeight * ((.4 / 3) * 2),
                  child: Text(shop.shopLocation ?? '', maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.start)),
            ],
          ),
        ),
      );

  SizedBox box() => const SizedBox(height: 5);
}
