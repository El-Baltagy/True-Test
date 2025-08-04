import 'package:easy_localization/easy_localization.dart' as ez;
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/shops/all_shops.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/shop_details/shop_details_view_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/list_cards.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_item_list_card.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/entrance_fader.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/widget_state.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

import '../widgets/product_item_grid_card.dart';

class ShopDetails extends StatefulWidget {
  final Shops shop;

  const ShopDetails({super.key, required this.shop});

  @override
  State<ShopDetails> createState() => _ShopDetailsState();
}

class _ShopDetailsState extends State<ShopDetails> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final ShopDetailsViewModel _model = ShopDetailsViewModel(_refresh, widget.shop);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(LocaleKeys.shop.tr()),
        leading: InkWell(onTap: () => _model.onTapBack(context), child: const Icon(Icons.arrow_back_ios, color: Colors.black)),
      ),
      body: _model.isBodyBusy ? loadingWidget() : body(),
    );
  }

  Widget box() => const SizedBox(height: 10);

  Widget body() => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16),
        child: SingleChildScrollView(
          child: Column(
            children: [
              shopImage(),
              box(),
              oneInfo(Icons.person, _model.userName),
              const SizedBox(height: 5),
              oneInfo(Icons.location_on, _model.shopLocation),
              const SizedBox(height: 5),
              Row(children: [
                const Icon(Icons.phone_android_outlined, color: AppColor.primary),
                Text("  ${_model.shopPhone}", textDirection: TextDirection.ltr),
              ]),
              box(),
              Container(width: context.width * .6, height: 1, color: Colors.grey.shade300),
              box(),
              buildShops(),
            ],
          ),
        ),
      );

  Widget shopImage() => Column(
        children: [
          UTI.cachedImage(_model.shopImage, height: 100, width: 100, radius: 100),
          const SizedBox(height: 5),
          Text(
            _model.shopName,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
          )
        ],
      );

  Widget oneInfo(IconData icon, String info) => Row(children: [Icon(icon, color: AppColor.primary), Container(
      constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width*0.85
      ),
      child: Text("$info",
      maxLines: 3,
      ),
  )]);

  Widget buildShops() {
    if (_model.items.isEmpty) {
      return Column(
        children: [
          EntranceFader(
              child: SvgPicture.asset("assets/images/Online Groceries-pana.svg" )),
          SizedBox(height: 40,),
          Text(LocaleKeys.emptyProdutcs.tr())
        ],
      );
    }
    return ListCardsWidget<ProductModel>(
        listItems: _model.items,
        title: LocaleKeys.products.tr(),
        widgetGrid: (item) => ProductGridItemCard(productData: item, type: ProductScreenType.normal, width: MediaQuery.of(context).size.width * 0.40),
        widgetList: (item) => ProductListItemCard(productData: item, type: ProductScreenType.normal, width: MediaQuery.of(context).size.width * .4));
  }
}
