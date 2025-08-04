import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/animation_line/animation_line_controller.dart';

class AnimationLineLoading extends StatefulWidget {
  final AnimationLineController controller;

  const AnimationLineLoading({super.key, required this.controller});

  @override
  State<AnimationLineLoading> createState() => _AnimationLineLoadingState();
}

class _AnimationLineLoadingState extends State<AnimationLineLoading> {
  @override
  void initState() {
    widget.controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }



  @override
  Widget build(BuildContext context) {
    return LinearProgressIndicator(
      minHeight: 2,
      color: Colors.amber,
      backgroundColor: Colors.white,
      value: widget.controller.currentValue,
    );
  }
}
