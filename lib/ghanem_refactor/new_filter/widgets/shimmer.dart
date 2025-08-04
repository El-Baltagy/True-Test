import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerHelper {
  static final Color _shimmerBase = Colors.grey.shade50;
  static final Color _shimmerHighlighted = Colors.grey.shade200;

  buildBasicShimmer({double height = double.infinity, double width = double.infinity}) {
    return Shimmer.fromColors(
      baseColor: _shimmerBase,
      highlightColor: _shimmerHighlighted,
      child: Container(
        color: Colors.white,
        height: height,
        width: width,
      ),
    );
  }

  static Widget buildBasicShimmer2(
      {double height = double.infinity, double width = double.infinity,double radios = 0}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radios),
      child: Shimmer.fromColors(
        baseColor: _shimmerBase,
        highlightColor: _shimmerHighlighted,
        child: Container(
          color: Colors.white,
          height: height,
          width: width,
        ),
      ),
    );
  }

  buildCategoryShimmer({scontroller, itemCount = 10}) {
    return SizedBox(
      height: 100,
      child: ListView.separated(
        itemCount: itemCount,
        controller: scontroller,
        scrollDirection: Axis.horizontal,
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.all(8.0),
            child: Shimmer.fromColors(
              baseColor: _shimmerBase,
              highlightColor: _shimmerHighlighted,
              child: Container(
                height: 56.h,
                width: 56.w,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(8.0),
                  boxShadow: const [
                    BoxShadow(
                      color: Color(0x102c3e50),
                      offset: Offset(0, 0),
                      blurRadius: 3,
                    ),
                  ],
                ),
              ),
            ),
          );
        },
        separatorBuilder: (BuildContext context, int index) {
          return const SizedBox(
            width: 5,
          );
        },
      ),
    );
  }

  Widget buildProductShimmer({itemCount = 100}) {
    return ListView.separated(
      itemCount: itemCount,
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.all(5.0),
          child: Shimmer.fromColors(
            baseColor: _shimmerBase,
            highlightColor: _shimmerHighlighted,
            child: Container(
              height: 170.0,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8.0),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x102c3e50),
                    offset: Offset(0, 0),
                    blurRadius: 3,
                  ),
                ],
              ),
              child: ClipOval(
                child: Image.network(
                  'https://www.google.com/images/branding/googlelogo/1x/googlelogo_color_272x92dp.png',
                  fit: BoxFit.cover,
                ),
              ),
            ),
          ),
        );
      },
      separatorBuilder: (BuildContext context, int index) {
        return const SizedBox(
          width: 5,
        );
      },
    );
  }
}
