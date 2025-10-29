import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:proaims_task/feature/common/colors.dart';


Widget commonButton({
  isLoading = false,
   required String text,
   Widget? child,
  required VoidCallback onPressed,
  Color backgroundColor = AppColors.buttonColor,
  Color textColor = Colors.black,
  double fontSize = 16,
  double height = 48,
  double borderRadius = 8,
}) {
  return SizedBox(
    width: double.infinity,
    height: height.h,
    child: ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: backgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius.r),
        ),
      ),
      child: Center(
        child:  isLoading
            ? SpinKitThreeBounce(
                color: Colors.white,
                size: 15,
              ):child?? Text(
          text,
          style: TextStyle(
            color: textColor,
            fontSize: fontSize.sp,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    ),
  );
}

customButton(
    {isLoading = false,
    required double width,
    required double height,
     String? text,
    required TextStyle style,
    required VoidCallback ontap,
    required Color buttoncolor,
    Widget?widget
    }) {
  return GestureDetector(
    onTap: isLoading ? null : ontap,
    child: Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(70.w), color: buttoncolor),
      child: Center(
        child: isLoading
            ? SpinKitThreeBounce(
                color: Colors.white,
                size: 15,
              )
            : widget??
            Text(
                text??'',
                style: style,
              ),
      ),
    ),
  );
}
