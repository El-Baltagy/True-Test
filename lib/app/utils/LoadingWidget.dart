import 'package:flutter/material.dart';
import 'package:shop/app/extensions/context_get_x.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key, required this.data});
  final String? data;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: context.width,
      height: context.height,
      decoration: const BoxDecoration(color: Colors.white),
      child: Center(
          child: Column(
        children: [
          Text(data!),
          UTI.loading(),
        ],
      )),
    );
  }
}

class SmallLoadingWidget extends StatelessWidget {
  const SmallLoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        width: context.width,
        height: context.height/ 8,
      decoration: const BoxDecoration(color: Colors.white),
      // child: const Center(child: SpinKitCircle(color: Colors.red)),
      child: UTI.loading(),
    );
  }
}
