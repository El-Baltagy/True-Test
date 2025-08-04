import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../app/utils/app_palette.dart';
import '../../widgets/uti.dart';

class UserPlayerIconWidget extends StatelessWidget {
  final Function() onTapUser;
  final String userImg;
  final bool showFollow;
  const UserPlayerIconWidget({super.key, required this.onTapUser, required this.userImg, required this.showFollow});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapUser,
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(100),
            child: CachedNetworkImage(
              imageUrl: userImg ?? '',
              fit: BoxFit.cover,
              height: 30.h,
              width: 30.h,
              errorWidget: (_, __, ___) => UTI.defaultUserIcon(),
            ),
          ),
          if (showFollow)
            Positioned(
              bottom: 0,
              left: 10,
              child: Transform.translate(
                offset: const Offset(0, 5),
                child: const CircleAvatar(
                  backgroundColor: AppColor.primary,
                  radius: 6,
                  child: Center(child: Icon(Icons.add, color: Colors.white, size: 10)),
                ),
              ),
            ),
        ],
      ),
    );
  }


}
