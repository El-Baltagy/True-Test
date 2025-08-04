import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

extension BuildContextExtension on BuildContext{
  bool get isRTL => Directionality.of(this).toString().contains(TextDirection.RTL.value.toLowerCase());
  bool get isLTR => Directionality.of(this).toString().contains(TextDirection.LTR.value.toLowerCase());
}