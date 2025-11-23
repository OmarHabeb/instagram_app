
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

void showCustomBottomSheet(
  BuildContext context,
  List<Widget> options,
  String type,
) {
  showModalBottomSheet(
    context: context,
    shape:  RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(15)),
    ),
    builder: (context) {
      return Padding(
        padding:  EdgeInsets.all(10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
             Center(
              child: Text(
                type,
                style: TextStyle(fontSize: 18.sp, fontWeight: FontWeight.bold),
              ),
            ),
             SizedBox(height: 10),
            Column(
              children: options,
            ),
          ],
        ),
      );
    },
  );
}


