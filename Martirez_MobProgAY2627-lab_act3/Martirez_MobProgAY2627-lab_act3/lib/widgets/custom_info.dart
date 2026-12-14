
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'custom_text.dart';

class CustomInformation extends StatelessWidget {
  const CustomInformation({
    super.key,
    required this.name,
    required this.post,
    required this.description,
    this.imageUrl,
    this.icon,
  });

  final String name;
  final String post;
  final String description;
  final String? imageUrl;
  final Widget? icon;

  ImageProvider _getImageProvider(String path) {
    if (path.startsWith('http://') ||
        path.startsWith('https://')) {
      return NetworkImage(path);
    }
    return AssetImage(path);
  }

  @override
  Widget build(BuildContext context) {
    final hasImage = imageUrl != null && imageUrl!.isNotEmpty;

    return ListTile(
      contentPadding: EdgeInsets.all(ScreenUtil().setSp(10)),
      leading: icon ??
          CircleAvatar(
            radius: ScreenUtil().setSp(25),
            backgroundImage:
                hasImage ? _getImageProvider(imageUrl!) : null,
            child: hasImage ? null : const Icon(Icons.person),
          ),
      title: CustomText(
        text: name,
        fontSize: ScreenUtil().setSp(18),
        color: Colors.black,
        fontWeight: FontWeight.w800,
      ),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: post,
            fontSize: ScreenUtil().setSp(13),
            color: Colors.black,
          ),
          CustomText(
            text: description,
            fontSize: ScreenUtil().setSp(12),
            color: Colors.black,
            fontStyle: FontStyle.italic,
          ),
        ],
      ),
      trailing: const Icon(Icons.more_horiz),
    );
  }
}
