import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:gas_flutter/core/app_template/widget/circular_network_widget.dart';

class GroupChatDefaultImage extends StatefulWidget {
  List<String> userPhotoList;
  final double? height;
  final double? width;
  GroupChatDefaultImage(
      {super.key, required this.userPhotoList, this.height, this.width});

  @override
  State<GroupChatDefaultImage> createState() => _GroupChatDefaultImageState();
}

class _GroupChatDefaultImageState extends State<GroupChatDefaultImage> {
  @override
  void initState() {
    if (widget.userPhotoList.length == 3) {
      //empty image url  for place holder
      widget.userPhotoList.add('');
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height ?? 40.h,
      width: widget.width ?? 40.w,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
      ),
      child: ClipOval(
        clipBehavior: Clip.antiAlias,
        child: GridView.builder(
            physics: NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            itemCount: widget.userPhotoList.length <= 4
                ? widget.userPhotoList.length
                : 4,
            itemBuilder: (BuildContext context, int index) {
              return _buildAvatar(
                imageUrl: widget.userPhotoList[index],
              );
            }),
      ),
    );
  }

  Widget _buildAvatar({required String imageUrl}) {
    return CircularCachedNetworkImage(
      imageUrl: imageUrl,
      size: 25.r,
      fit: BoxFit.cover,
    );
  }
}
