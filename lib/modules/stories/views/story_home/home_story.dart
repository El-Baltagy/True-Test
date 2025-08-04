import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/shared_states/empty_wishlist_widget.dart';
import 'package:shop/modules/stories/data/models/one_story_model.dart';
import 'package:shop/modules/stories/data/models/story_mod.dart';
import 'package:shop/modules/stories/views/story_home/home_story_view_model.dart';
import 'package:shop/modules/stories/widgets/one_story_widget.dart';
import 'package:shop/translations/locale_keys.g.dart';
import 'package:shop/app/utils/app_palette.dart';

class HomeStory extends StatefulWidget {
  final StoryMod? mod;

  const HomeStory({super.key, this.mod});

  @override
  State<HomeStory> createState() => _HomeStoryState();
}

class _HomeStoryState extends State<HomeStory> {
  void _refresh() {
    if (mounted) setState(() {});
  }

  late final HomeStoryViewModel _model = HomeStoryViewModel(_refresh, widget.mod ?? ApiStoryMod());
  Color blackColor = const Color(0xAA000000);

  @override
  void initState() {
    _model.init();
    super.initState();
  }

  @override
  void dispose() {
    _model.closeAll();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: bodyCases(),
    );
  }

  Widget bodyCases() {
    if (_model.isBodyLoading) return const Center(child: CircularProgressIndicator());
    // if (_model.allDataControllers.isEmpty) return const EmptyListWidget(type: EmptyListType.story);
    return body();
  }

  Widget body() {
    return Stack(
      children: [
        // OneStoryWidget(story: _model.fakeData.first),
        buildStories(),
        appBarCard(),
      ],
    );
  }

  Widget buildStories() {
    return PageView(
      scrollDirection: Axis.vertical,
      controller: _model.buttonCarouselController,
      onPageChanged: _model.onChangeIndexPage,
      // physics: _model.isCurrentStoryInit ? null : const NeverScrollableScrollPhysics(),
      // allowImplicitScrolling: true,
      children: [
        ..._model.allDataControllers.map((e) => OneStoryWidget(controllerPage: e)),
        // if (!_model.noMoreData) buildCenter(),
        SizedBox(height: 200, child: buildCenter()),
      ],
    );
  }

  Center buildCenter() {
    if (!_model.isBodyLoading && _model.currentIndex == _model.allDataModel.length - 1) {
      print("call loading");
      _model.onLoading(back: true);
    }
    return const Center(
        child: SizedBox(
      height: 100,
      child: Column(
        children: [
          Text("loading more data"),
          SizedBox(height: 20),
          CircularProgressIndicator(),
        ],
      ),
    ));
  }

  Widget appBarCard() {
    return Column(
      children: [
        const SizedBox(height: 24),
        Row(
          children: [
            Expanded(
              flex: 10,
              child: InkWell(
                onTap: () => _model.onTapBack(context),
                child: const Icon(Icons.arrow_back_ios, size: 20.0, color: AppColor.white),
              ),
            ),
            Expanded(
                flex: 50,
                child: Center(
                    child: Text(
                  // "${_model.currentStory?.id} : ${_model.currentStory?.productName ?? ''} , ${_model.currentIndex + 1} / ${_model.allDataModel.length}",
                  _model.currentStory?.productName ?? '',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(color: Colors.white, fontSize: 12),
                ))),
            InkWell(
              onTap: _model.onTapDelete,
              child: const Expanded(flex: 10, child: CircleAvatar(radius: 15, child: Icon(Icons.delete, color: Color(0xffEE8888), size: 20))),
            ),
            const SizedBox(width: 20),
          ],
        ),
        const SizedBox(height: 20),
        const Spacer(),
        if (_model.currentStory != null) bodyTitle(_model.currentStory!),
        const SizedBox(height: 10),
      ],
    );
  }

  Widget bodyTitle(OneStoryModel info) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.visibility, color: Colors.white),
              Text(" ${info.viewsCount} ", style: const TextStyle(color: Colors.white, fontSize: 16)),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                height: 30,
                // width: 200,
                // padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(color: Colors.white.withOpacity(.5), borderRadius: BorderRadius.circular(5)),

                child: Row(
                  children: [
                    const SizedBox(width: 5),
                    UTI.profileImage(_model.currentStory?.userAvatar, radius: 10),
                    const SizedBox(width: 5),
                    Text(
                        _model.currentStory?.username ?? '',
                        // " 9ddw ij dwij diw jdwij wij wdidj iwj i djwd jd e iej ifej iefj iej ifjie jfi ej fie fij",
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(color: Colors.white, fontSize: 12)),
                    const SizedBox(width: 5),
                  ],
                ),
              ),
              const SizedBox(width: 10),
              Spacer(),

              Center(
                child: InkWell(
                  onTap: _model.onTapProduct,
                  child: Container(
                    height: 30,
                    // width: 100,
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(color: Colors.white.withOpacity(.5), borderRadius: BorderRadius.circular(5)),
                    child: Center(child: Text(LocaleKeys.product.tr(), style: const TextStyle(color: Colors.white))),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
