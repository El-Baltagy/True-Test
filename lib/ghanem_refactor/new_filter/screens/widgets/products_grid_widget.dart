import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shop/data/models/product_model.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/product_widgets/product_item.dart';

class ProductsGridWidget extends StatelessWidget {
  final List<ProductModel> products ;
  const ProductsGridWidget({super.key, required this.products});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const BouncingScrollPhysics(),
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: 5.0.h,
          crossAxisSpacing: 16.0.w,
          childAspectRatio: 1.3 / 2,
        ),
        itemCount: products.length,
        // itemBuilder: (context, index) => Container(
        //   color: Colors.red,
        // ),
        itemBuilder: (context, index) => SizedBox(
          child: ProductItem(
            product: products.elementAt(index)),
        ),
      ),
    );
  }
}
