import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:shop/ghanem_refactor/new_filter/data/models/product_details_model/product_details_model.dart';

class ImagesPickerController2 extends ChangeNotifier {
  Function(List<File> list, List<int> deletedIds, SortInfo sortInfo)? onChange;
  final List<NewMobileImages>? initImages;

  ImagesPickerController2({this.initImages, this.onChange,this.maxImageCount=5});

  final ImagePicker _picker = ImagePicker();
  final int maxImageCount;
  late final List<OneImageInfo?> _images;

  List<OneImageInfo?> get images => _images;

  List<File> get imagesToSend => _images.where((element) => element.isValidFile()).map((e) => e!.file!).toList();

  final List<int> _deletedIds = [];
  final SortInfo _sortInfo = SortInfo();

  bool isInit = false;
  void init() {
    if(isInit) return;
    isInit = true;

    _images = List.generate(maxImageCount, (_) => null); // generate 5 images with null ; this will show to user 5 images
    if (initImages != null) {
      List<OneImageInfo>? temp = initImages?.take(maxImageCount).map((e) => OneImageInfo(type: ImageType.api, imageApi: e)).toList();
      _images.replaceRange(0, temp?.length ?? 0, temp ?? []);
    }
  }

  void onReorder(int oldIndex, int newIndex) {
    print("oldIndex $oldIndex, newIndex $newIndex");
    if (_images.isNotEmpty) {
      if (newIndex > _images.length) newIndex = _images.length;
      if (oldIndex < newIndex) newIndex--;

      var item = _images[oldIndex];
      _images.removeAt(oldIndex);
      _images.insert(newIndex, item);
      _callOnChangeParent();
      notifyListeners();
    }
  }

  void _setSortedIds() {
    print("_sortInfo $_sortInfo");
    _sortInfo.clear();
    for (var i = 0; i < _images.length; i++) {
      if (_images[i]?.type == ImageType.file && _images[i]?.file != null) _sortInfo.sortedFiles.add(i);
      if (_images[i]?.type == ImageType.api && _images[i]?.imageApi != null) _sortInfo.sortedApi[(_images[i]?.imageApi?.id ?? -1).toString()] = i;
    }
    print("_sortInfo $_sortInfo");
  }

  Future onTakePhotoGallery(int index) async => await _takePhoto(index, ImageSource.gallery);

  Future onTakePhotoCamera(int index) async => await _takePhoto(index, ImageSource.camera);

  void onRemoveImage(int index) {
    _deleteApiImageIfExist(index);
    _images[index] = null;
    _callOnChangeParent();
    notifyListeners();
  }

  void _deleteApiImageIfExist(int index) {
    if (index < _images.length && index >= 0 && _images[index]?.type == ImageType.api) {
      _deletedIds.add(_images[index]?.imageApi?.id ?? -1);
      _images[index] = null;
    }
  }

  // =================== privet =================
  // bool _isFile(OneImageInfo? img) => img?.type == ImageType.file && img?.file != null;

  void _callOnChangeParent() {
    _setSortedIds();
    if (onChange != null) onChange!(imagesToSend, _deletedIds, _sortInfo);
  }

  Future _takePhoto(int index, ImageSource source) async {
    if (index >= maxImageCount) return;
    XFile? xFile = await _picker.pickImage(source: source);
    if (xFile != null) {
      _deleteApiImageIfExist(index);
      _images[index] = OneImageInfo(type: ImageType.file, file: File(xFile.path));
    }
    _callOnChangeParent();
    notifyListeners();
  }
}

enum ImageType { api, file }

class OneImageInfo {
  File? file;
  ImageType type;
  NewMobileImages? imageApi;

  OneImageInfo({this.file, required this.type, this.imageApi});

  void printInfo() => print('OneImageInfo{file: $file, type: $type, imageApi: $imageApi}');
}

extension OneImageInfoEx on OneImageInfo? {
  bool isValidFile() => this != null && this?.type == ImageType.file && this?.file != null;

  bool isValidApi() => this != null && this?.type == ImageType.api && this?.imageApi?.name != null;

  bool isValid() {
    if (this == null) return false;
    if (isValidFile() || isValidApi()) return true;
    return false;
  }
}

class SortInfo {
  final List<int> sortedFiles = [];
  final Map<String, int> sortedApi = {};

  @override
  String toString() {
    return 'SortInfo{sortedFiles: $sortedFiles, sortedApi: $sortedApi}';
  }

  void clear() {
    sortedFiles.clear();
    sortedApi.clear();
  }
}
