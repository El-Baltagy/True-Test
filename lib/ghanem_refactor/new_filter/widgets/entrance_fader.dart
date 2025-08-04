import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/main.dart';

import '../../../app/helpers/cache_helper.dart';


class EntranceFader extends StatefulWidget {
  /// Child to be animated on entrance
  final Widget child;

  /// Delay after which the animation will start
  final Duration delay;

  /// Duration of entrance animation
  final Duration duration;

  /// Starting point from which the widget will fade to its default position
  final Offset? offset;
final bool enableAnimation;
  const EntranceFader({
    super.key,
    required this.child,
    this.delay = const Duration(milliseconds: 200),
    this.duration = const Duration(milliseconds: 500),
    this.offset ,  this.enableAnimation=true,
  });

  @override
  EntranceFaderState createState() {
    return EntranceFaderState();
  }
}

class EntranceFaderState extends State<EntranceFader>
    with SingleTickerProviderStateMixin {
  AnimationController? _controller;
  Animation? _dxAnimation, _dyAnimation;

 late Offset  offset;
  @override
  void initState() {
    super.initState();
    offset=widget.offset?? Offset(
        Localizations.localeOf(navigatorKey.currentContext!).languageCode   == "en" ?-32:
    32, 0) ;
    _controller = AnimationController(vsync: this, duration: widget.duration);
    _dxAnimation =
        Tween(begin: offset.dx, end: 0.0).animate(_controller!);
    _dyAnimation =
        Tween(begin: offset.dy, end: 0.0).animate(_controller!);
    Future.delayed(widget.delay, () {
      if (mounted) {
        _controller!.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller!.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return widget.enableAnimation?AnimatedBuilder(
      animation: _controller!,
      builder: (context, child) => Opacity(
        opacity: _controller!.value,
        child: Transform.translate(
          offset: Offset(_dxAnimation!.value, _dyAnimation!.value),
          child: widget.child,
        ),
      ),
    ): widget.child;
  }
}
