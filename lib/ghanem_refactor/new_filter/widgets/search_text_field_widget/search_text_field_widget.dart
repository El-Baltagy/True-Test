import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:lottie/lottie.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/animation_line/animation_line_controller.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:easy_localization/easy_localization.dart';

import 'package:shop/app/utils/styles.dart';

class SearchTextFieldWidget extends StatefulWidget {
  final Function(String)? onChanged;
  final TextEditingController? controller;

  const SearchTextFieldWidget({super.key, this.onChanged, this.controller});

  @override
  State<SearchTextFieldWidget> createState() => _SearchTextFieldWidgetState();
}

class _SearchTextFieldWidgetState extends State<SearchTextFieldWidget> with SingleTickerProviderStateMixin {
  late final TextEditingController _controller = widget.controller ?? TextEditingController();
  final PublishSubject<String> _onChangeSubject = PublishSubject<String>();
  final _maxDurationToCallOnChange = const Duration(milliseconds: 1500);
  late final AnimationLineController _controllerTopLine = AnimationLineController(duration: _maxDurationToCallOnChange);
  late final AnimationController _controllerLotti;

  @override
  void initState() {
    _controllerLotti = AnimationController(vsync: this);
    // _controllerLotti.repeat(max: 1, period: Duration(milliseconds: _maxDurationToCallOnChange.inMilliseconds * 2));
    _controller.addListener(() {
      if (_controller.text.isEmpty) {
        setState(() {});
      }
    });
    _onChangeSubject.debounceTime(_maxDurationToCallOnChange).listen((txt) {
      if (widget.onChanged != null) widget.onChanged!(txt);
      _showAnimation = false;
      setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          // if (_controllerTopLine.isActive) AnimationLineLoading(controller: _controllerTopLine),
          // if (_controllerTopLine.isActive) const SizedBox(height: 10),
          Row(
            children: [
              Expanded(
                child: TextFormField(
                  controller: _controller,
                  /// todo: add this because when on tap on screen close the Keyboard
                  onTapOutside: (event) => FocusScope.of(context).unfocus(),
                  textAlignVertical: TextAlignVertical.center,
                  onChanged: _callOnChange,
                  decoration: InputDecoration(
                    hintStyle: TextStyle(fontSize: 13.sp, fontFamily: Fonts.poppins),
                    filled: true,
                    label: Text(LocaleKeys.SearchForProduct.tr()),
                    fillColor: AppColor.lightPrimary,
                    prefixIcon: InkWell(onTap: showAnimation, child: searchIcon()),
                    suffixIcon: iconClearText(),
                    contentPadding: EdgeInsets.zero,
                    border: UnderlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  bool _showAnimation = false;

  void showAnimation() async {
    bool showAnimation = false;
    if (showAnimation) {
      _showAnimation = true;
      Duration d = Duration(milliseconds: (_maxDurationToCallOnChange.inMilliseconds * 2.9).toInt());
      _controllerLotti.reset();
      await Future.delayed(const Duration(milliseconds: 100));
      _controllerLotti.animateTo(2, duration: d);
    }
  }

  Widget searchIcon() {
    if (_showAnimation) {
      return Lottie.asset(
          // "assets/lottie/processing.json",
          "assets/lottie/grow.json",
          height: 45,
          width: 45,
          controller: _controllerLotti, onLoaded: (composition) {
        _controllerLotti
          ..duration = composition.duration
          ..forward();
      });
    }
    return const Icon(Icons.search);
  }

  Widget iconClearText() {
    if (_controller.text.isEmpty) return const SizedBox();
    return IconButton(
      onPressed: () => _callOnChange(''),
      icon: Icon(
        Icons.cancel_outlined,
        size: 20,
        color: Colors.redAccent.shade100,
      ),
    );
  }

  void _callOnChange(String txt) {
    _controllerTopLine.upDate();
    showAnimation();
    if (txt.isEmpty) widget.controller?.clear();
    _onChangeSubject.add(txt);
    setState(() {});
  }

  @override
  void dispose() {
    _controllerTopLine.dispose();
    super.dispose();
  }
}
