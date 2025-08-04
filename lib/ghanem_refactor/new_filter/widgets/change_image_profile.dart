import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shop/ghanem_refactor/new_filter/screens/widgets/uti.dart';
import 'package:shop/ghanem_refactor/new_filter/widgets/show_selecet_camera_or_galary.dart';

class ChangeImageProfileWidget extends StatefulWidget {
  final String? oldImage;
  final File? initFile;
  final Function(File file)? onChange;

  const ChangeImageProfileWidget({super.key, this.oldImage, this.onChange, this.initFile});

  @override
  State<ChangeImageProfileWidget> createState() => _ChangeImageProfileWidgetState();
}

class _ChangeImageProfileWidgetState extends State<ChangeImageProfileWidget> {
  double size = 100;
  late File? currentFile = widget.initFile;

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: _takePhoto, child: body());
  }

  Widget body() {
    if (currentFile == null) return imgFromUrl();
    if (currentFile != null) return imgFromFile(currentFile!);
    return const SizedBox();
  }

  Widget imgFromUrl() => UTI.cachedImage(widget.oldImage, width: 100.w, height: 100.h);

  Widget imgFromFile(File file) => ClipRRect(
        borderRadius: BorderRadius.circular(size),
        child: Image.file(file, width: size, height: size, fit: BoxFit.cover),
      );

  // =========== =============
  final ImagePicker _picker = ImagePicker();

  Future _takePhoto() async {
    var type = await showPopupChoseCameraOrGalary(context);
    XFile? xFile = await _picker.pickImage(source: type == ButtonCameraType.camera ? ImageSource.camera : ImageSource.gallery);
    if (xFile == null) return;
    currentFile = File(xFile.path);
    if (widget.onChange != null) widget.onChange!(currentFile!);
    setState(() {});
  }
}
