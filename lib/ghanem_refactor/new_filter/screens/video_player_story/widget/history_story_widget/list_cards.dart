import 'package:flutter/material.dart';
import 'package:shop/app/services/typdef.dart';
import 'package:shop/app/utils/app_palette.dart';
import 'package:shop/app/utils/dimensions.dart';

enum ShowType { grid, list }


class ListCardsStoryVideoWidget<T> extends StatefulWidget {
  final Future<Function>? onRefresh;
  final Future<Function>? onLoadMore;
  final List<T> listItems;
  final String? title;
  final CardBuilder<T> widgetGrid;
  final CardBuilder<T> widgetList;

  const ListCardsStoryVideoWidget({
    super.key,
    this.onRefresh,
    this.onLoadMore,
    this.title,
    required this.listItems,
    required this.widgetGrid,
    required this.widgetList,
  });

  @override
  _ListCardsStoryVideoWidgetState<T> createState() => _ListCardsStoryVideoWidgetState<T>();
}

class _ListCardsStoryVideoWidgetState<T> extends State<ListCardsStoryVideoWidget<T>> {
  static ShowType type = ShowType.list;



  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Column(
        children: [
          head,
          const SizedBox(height: 10),
          listWidget,
        ],
      ),
    );
  }

  Widget get head => Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
            Text(widget.title.toString(),style: TextStyle(fontSize: Dimensions.fontSizeLarge,color: AppColor.primary)),
          InkWell(
            onTap: onTapChangeShowType,
            child: Icon(type.toIcon(),color: AppColor.primary),
          ),
        ],
      );

  Widget get listWidget => SizedBox(
    width: double.infinity,
    child: Wrap(
      // crossAxisAlignment: WrapCrossAlignment.center,
      alignment: WrapAlignment.spaceBetween,
      // spacing: 5,
      runSpacing: 10,
      children: widget.listItems.map((e) => currentBuilder(e)).toList(),
    ),
  );

  // ========= taps =============
  void onTapChangeShowType() {
    type = type.next();
    setState(() {});
  }

  // ========= taps =============
  CardBuilder<T> get currentBuilder {
    switch (type) {
      case ShowType.grid:
        return widget.widgetGrid;
      case ShowType.list:
        return widget.widgetList;
    }
  }
}

extension ShowTypeEx on ShowType {
  IconData toIcon() {
    switch (this) {
      case ShowType.grid:
        return Icons.list_rounded;
      case ShowType.list:
        return Icons.grid_view_sharp;
    }
  }

  ShowType next() {
    int nextValue = index + 1;
    if (nextValue >= ShowType.values.length) nextValue = 0;
    return ShowType.values[nextValue];
  }
}
