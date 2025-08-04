import 'package:flutter/material.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/images_picker_widget2/images_picker_controller2.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/show_selecet_camera_or_galary.dart';
import 'package:shop/app/utils/app_palette.dart';

class ImagesPickerWidget2 extends StatefulWidget {
  final ImagesPickerController2? controller;
  const ImagesPickerWidget2({super.key, this.controller});

  @override
  State<ImagesPickerWidget2> createState() => _ImagesPickerWidget2State();
}

class _ImagesPickerWidget2State extends State<ImagesPickerWidget2> {
  late ImagesPickerController2 _controller;

  @override
  void initState() {
    _controller = widget.controller ?? ImagesPickerController2();
    _controller.init();
    _controller.addListener(() {
      if (mounted) setState(() {});
    });
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      child: ReorderableListView .builder(
        key: Key("dd"),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_,i)=>Padding(
          key: Key(i.toString()),
          padding:   EdgeInsets.zero,
          child: onImage(i),
        ),
        itemCount: _controller.images.length,
        onReorder: _controller.onReorder,
      ),
    );
    // return SingleChildScrollView(
    //   scrollDirection: Axis.horizontal,
    //   child: Row(
    //     children: [
    //       for (int i = 0; i < _controller.images.length; i++) ...[
    //         if (i != 0) const SizedBox(width: 15),
    //         onImage(i),
    //       ],
    //     ],
    //   ),
    // );
  }

  Widget onImage(int index) {
    return Stack(
      children: [
        InkWell(
          onTap: () async {
            ButtonCameraType type = await showPopupChoseCameraOrGalary(context);
            if (type == ButtonCameraType.gallery) _controller.onTakePhotoGallery(index);
            if (type == ButtonCameraType.camera) _controller.onTakePhotoCamera(index);
          },
          child: Container(
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(5),
                border: Border.all(
                    width: 1,
                    color:Colors.grey[300]!,
                )
            ),
            height: 120,
            width: 120,
            margin: EdgeInsets.fromLTRB( Localizations.localeOf(context).languageCode == "ar"?10:0, 0, Localizations.localeOf(context).languageCode != "ar"?10:0, 0),
            child: imageChild(index),
          ),
        ),
        if (_controller.images[index].isValid()) deleteMeWidget(index),
      ],
    );
  }

  Widget imageChild(int index) {
    OneImageInfo? imgInfo = _controller.images[index];
    if (!imgInfo.isValid()) return Center(child: defualtImg());
    return ClipRRect(borderRadius: BorderRadius.circular(5), child: imgFromImageInfo(imgInfo!));
  }

  Widget defualtImg() =>   Image.asset("assets/images/image_icon.png",
  width: 120,
  height: 24,
  );
  // Widget defualtImg() => const Icon(Icons.linked_camera_outlined, color: AppColor.primary);

  Widget imgFromImageInfo(OneImageInfo info) {
    // return SizedBox();
    if (info.isValidApi()) return Image.network(info.imageApi!.name!,  fit: BoxFit.fill );
    if (info.isValidFile()) return Image.file(info.file!, fit: BoxFit.fill);
    return defualtImg();
  }

  Widget deleteMeWidget(int index) => InkWell(
        onTap: () => _controller.onRemoveImage(index),
        child: const Icon(Icons.close, color: Colors.redAccent),
      );
}
