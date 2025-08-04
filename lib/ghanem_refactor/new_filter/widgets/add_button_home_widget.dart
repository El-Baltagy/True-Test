import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/aaa_clone/clone_settengs.dart';
 import 'package:shop/app/services/shared_methods.dart';
import 'package:shop/data/models/login_model.dart';
import 'package:shop/modules/add_edit_filter/data/models/filter/categories.dart';
import 'package:shop/modules/add_edit_filter/data/repo/product_data_repo.dart';
 import 'package:shop/app/utils/components.dart';
import 'package:shop/main.dart';
 import 'package:shop/translations/locale_keys.g.dart';
 import 'package:shop/app/utils/app_palette.dart';
 import '../../../app/helpers/app_local_storage.dart';
import '../../../app/utils/strings.dart';
import '../../../modules/add_edit_filter/views/add_screen/add_screen.dart';
import '../../../modules/packages/view/package_screen.dart';
import '../../../modules/packages/view/widget/alert_add_package_user.dart';
import '../../business_logic/my_products_v2_cubit/my_products_v2_cubit.dart';
import '../screens/widgets/common_widgets/dialogs/success_dialog.dart';
import '../screens/widgets/single_select_widget.dart';


class AddButtonHomeWidget extends StatefulWidget {
  final AddButtonHomeController? controller;

  const AddButtonHomeWidget({super.key, required this.controller});

  @override
  State<AddButtonHomeWidget> createState() => _AddButtonHomeWidgetState();
}

class _AddButtonHomeWidgetState extends State<AddButtonHomeWidget> {
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 16.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        // if (controller.isShowButtons) ...[
        //   CustomButton(buttonText: LocaleKeys.topProduct.tr(), width: context.width * .4, onPressed: controller.onTapAddTop),
        //   const SizedBox(height: 10),
        //   CustomButton(buttonText: LocaleKeys.normalProduct.tr(), width: context.width * .4, onPressed: controller.onTapAddNormal),
        //   const SizedBox(height: 10),
        // ],
        FloatingActionButton(
          heroTag: "AddButtonHomeWidget",
          mini: CloneSettings.miniFloatingActionButton,
          backgroundColor: AppColor.primary,
          onPressed: () =>  controller.onTapAdd( ),
          // onPressed: () {
          //   MyProductV2Cubit.get(context).getMyProductsIndex = 1;
          //   MyProductV2Cubit.get(context).geMyProductsData(page: 1, getSub: true);
          // },

          child: const Icon(Icons.add),
        ),
        const SizedBox(height: 33),
      ],
    ),
  );
  late final AddButtonHomeController controller = widget.controller ?? AddButtonHomeController();




}

class AddButtonHomeController extends ChangeNotifier {

  bool isShowButtons = false;

  AddButtonHomeController( );

  // ============= voids =============



  void onTapShowMore() {
    isShowButtons = !isShowButtons;
    notifyListeners();

  }

  void hideButtons() {
    if(isShowButtons == false) return;
    isShowButtons = false;
    notifyListeners();

  }



  Future<List<Categoree>> _getCategory() async {
    ProductDataRepo repo = ProductDataCache();
    var res = await repo.getCategories();
    List<Categoree> re = [];
    res.fold((l) => null, (r) => re = r.data?.where((e) => e.showInAdd()).toList() ?? []);
    return re;
  }
  void  onTapAdd( ) {
    var context = navigatorKey.currentContext!;

    if (loginResponse.isNotHaveToken) {
      showDialogUMustLoginIfNotLogin();
    } else {
      if (true) {
        showModalBottomSheet(
          context: context,
          builder: (_) =>
              SingleSelectWidget(
                  getCategory: _getCategory,
                  onTapOneItem: (Categoree category) {
                    Navigator.of(context).pop();
                    navigateTo(context: context, widget: AddCategoryScreen(category: category,

                    ));
                  }),
        );
      }
    }
  }
}
