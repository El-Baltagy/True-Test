import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_widgets/product_list_item.dart';

import 'package:shop/app/utils/app_size_boxes.dart';

class ProductListWidget extends StatelessWidget {
  final List<ProductModel> products ;

  const ProductListWidget({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      padding: EdgeInsets.symmetric(vertical: 5.h),
      itemCount: products.length,
      itemBuilder: (context, index) => ProductListItem(product: products[index]),
      separatorBuilder: (context, index) => 10.0.heightBox,
    );
  }
}
