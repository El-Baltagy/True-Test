
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';


class CustomImageWidget extends StatelessWidget {
  const CustomImageWidget({super.key,required this.nameImage,required this.typeImage,
  required this.height,required this.width});

  final String nameImage;
  final String typeImage;
  final double height;
  final double width;

  @override
  Widget build(BuildContext context) {
    return  Column(
      children: [
         typeImage == "svg" ?
         SvgPicture.asset(nameImage.svgImage,height: height,width: width,fit: BoxFit.contain) :
         typeImage == "png" ?
         Image.asset(nameImage.pngImage,height: height,width: width,fit: BoxFit.contain) :
         Container()
      ],
    );
  }
}

extension AssetsExtension on String {

  String get pngImage => 'assets/images/$this.png';

  String get svgImage => 'assets/images/svg/$this.svg';

  String get jpgImage => 'assets/images/$this.jpg';

}