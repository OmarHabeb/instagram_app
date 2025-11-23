import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StoryIcon extends StatelessWidget {
  var image;
  int height;
  int width;
  StoryIcon({super.key, required this.image, required this.height, required this.width});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width.w,
      height: height.h,
      decoration: BoxDecoration(
        image: DecorationImage(
          image: NetworkImage(image),
          fit: BoxFit.cover,
        ),
        shape: BoxShape.circle,
       
      ),
    );
  }
}
