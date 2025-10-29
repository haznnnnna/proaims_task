import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:get/get_core/src/get_main.dart';

import 'package:lottie/lottie.dart';
import 'package:proaims_task/feature/common/fonts.dart';


void customSnackBar({
  required String message,
  Color backgroundColor = Colors.black87,
  Duration duration = const Duration(seconds: 2),
  bool? isCartButton = false,
}) {
  Get.rawSnackbar(
    snackPosition: SnackPosition.BOTTOM,
    backgroundColor: backgroundColor.withOpacity(0.95),
    borderRadius: 12.r,
    margin: EdgeInsets.symmetric(horizontal: 12.w),
    // padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 20.h),
    animationDuration: const Duration(milliseconds: 300),
    duration: duration,
    forwardAnimationCurve: Curves.easeOutBack,
    reverseAnimationCurve: Curves.easeIn,
    messageText: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(4.r),
          child: Image.asset(
            "assets/icons/apple.png",
            width: 32.w,
            height: 32.w,
          ),
        ),
        SizedBox(width: 10.w),
        Expanded(
          child: Text(
            message,
            style: TextStyle(
              fontSize: 14.sp,
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
          ),
        ),
        if (isCartButton == true)
          ElevatedButton(
            onPressed: () {
              // Get.to(() =>  CartPage(isfromhome: false,));
            },
            style: ElevatedButton.styleFrom(
              visualDensity: VisualDensity.compact,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8.r),
              ), 
              padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
              backgroundColor: Colors.white,
              elevation: 0,
            ),
            child: Text(
              'View cart',
              style: TextStyle(
                fontSize: 14.sp,
                color: Colors.black,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
      ],
    ),
  );
}

commonSnackBar({required String message}) {
  return Get.rawSnackbar(
    forwardAnimationCurve: Curves.easeOutBack, // Nice pop-out animation
    reverseAnimationCurve: Curves.linear, // Smooth when disappearing
    animationDuration: const Duration(milliseconds: 500), // Animation speed
    duration: const Duration(seconds: 2), // How long to stay visible
    messageText: Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
       
        Text(
          message,
          style: interTextStyle(
            color: Colors.white,
            fontSize: 14.sp,
            fontWeight: FontWeight.w400,
          ),
          maxLines: 3,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    ),
    backgroundColor: Colors.black.withOpacity(0.9),
    borderRadius: 12,
    margin: EdgeInsets.symmetric(horizontal: 4.w, vertical: 20.h),
    snackPosition: SnackPosition.TOP,
    padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 10.h),
  );
}
