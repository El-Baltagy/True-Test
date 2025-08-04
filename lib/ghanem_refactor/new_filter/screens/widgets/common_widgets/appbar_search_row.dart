import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/ghanem_refactor/new_filter/data/repo/notifications.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/notification_screen/notification_screen_v2.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/search_screen/search_screen.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/single_select_widget.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/app/helpers/app_local_storage.dart';
import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
import 'package:shop/app/utils/app_size_boxes.dart';
import 'package:shop/app/utils/dimensions.dart';
import 'package:shop/modules/add_edit_filter/views/filter_v2/filter_v2.dart';
import 'package:shop/translations/locale_keys.g.dart';

class AppBarSearchRow extends StatefulWidget {
  // List<ProductModel> products = [];
  // void Function(String)? onChanged;
  final List<ProductModel>? productModel;
  final bool? isHomeScreen,enableAppBar;
  static int notificationsCount = -1;

  const AppBarSearchRow({super.key, this.productModel, this.isHomeScreen, this.enableAppBar});

  @override
  State<AppBarSearchRow> createState() => _AppBarSearchRowState();
}

class _AppBarSearchRowState extends State<AppBarSearchRow> {
  @override
  void initState() {
    _getNotifyCount();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 45.h,
      padding: EdgeInsets.symmetric(
        horizontal: Dimensions.paddingSize,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if(Navigator.canPop(context)&&widget.enableAppBar==true)
          InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: Icon(Icons.arrow_back_ios,color: AppColor.white)),
          Expanded(
            child: searchButtonIcon(),
          ),
          7.widthBox,
          InkWell(
            onTap: () {
              if (AppLocalStorage.token == null) {
                showDialogUMustLoginIfNotLogin();
              } else {
                Navigator.of(context).push(MaterialPageRoute(builder: (context) => const NotificationScreenV2())).then((value) {
                  setState(() {});
                });
              }
            },
            child: buildNotifyIcon(),
          ),
          if (widget.isHomeScreen == true) 7.widthBox,
          if (widget.isHomeScreen == true)
            GestureDetector(
              // onTap: () => Navigator.of(context).push(MaterialPageRoute(builder: (context) => MainCategoryScreen())),
              onTap: onTapFilter,
              child: UTI.iconInAppBar("assets/images/svg/filter.svg"),
            ),
        ],
      ),
    );
  }

  Widget buildNotifyIcon() => Stack(
        alignment: Alignment.topRight,
        children: [
          UTI.iconInAppBar("assets/images/svg/notifications-outline.svg"),
          if (AppBarSearchRow.notificationsCount != -1 && (AppBarSearchRow.notificationsCount) > 0)
            Transform.translate(
                offset: const Offset(-1, 1),
                child: CircleAvatar(
                  backgroundColor: Colors.red,
                  radius: 8,
                  child: Text(AppBarSearchRow.notificationsCount.toString(), style: const TextStyle(fontSize: 9)),
                )),
        ],
      );

  Widget searchButtonIcon() => Row(
        children: [
          InkWell(
            onTap: onTapOpenSearch,
            child: Row(
              children: [
                UTI.iconInAppBar("assets/images/svg/search.svg"),
                if (widget.isHomeScreen ?? false)
                  Transform.translate(offset: const Offset(-5, 0), child: Text(LocaleKeys.search.tr(), style: const TextStyle(color: Colors.grey))),
              ],
            ),
          ),
          const Spacer(),
          const SizedBox(),
        ],
      );

  void onTapOpenSearch() => navigateTo(context: context, widget: const SearchScreen(categoryId: null));
  // void onTapOpenSearch() => widget.productModel!.isEmpty ? '' : navigateTo(context: context, widget: const SearchScreen(categoryId: null));

  void onTapFilter() {
    showModalBottomSheet(
      context: context,
      builder: (_) => SingleSelectWidget(
          getCategory: _getCategory,
          onTapOneItem: (Categoree category) {
            // Navigator.of(context).pop();
            navigateTo(context: context, widget: FilterHomeScreenV2(category: category));
          }),
    );
  }

  Future<List<Categoree>> _getCategory() async {
    ProductDataRepo repo = ProductDataCache();
    var res = await repo.getCategories();
    List<Categoree> re = [];
    res.fold((l) => null, (r) => re = r.data?.where((e) => e.showInAdd()).toList() ?? []);
    return re;
  }

  DateTime _lastTimeCallCount = DateTime(2000);

  void _getNotifyCount() async {
    if (loginResponse.isNotHaveToken) return;
    if (DateTime.now().difference(_lastTimeCallCount).inSeconds < 5) return;
    _lastTimeCallCount = DateTime.now();
    (await NotificationsImp().getNotifyCount()).fold(
      (l) => l.showToast(),
      (r) {
        AppBarSearchRow.notificationsCount = r.data ?? -1;
        if (mounted) setState(() {});
      },
    );
  }
}
