
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';

class CustomButton extends StatelessWidget {
  CustomButton({
    super.key,
     this.text,
    required this.onTap,
    this.borderRadius,
    this.height = 30,
    this.width ,
    this.color ,
    this.widget ,
  });
  final String? text;
  final Function() onTap;
  final double? borderRadius;
  final double height;
  final double? width;
  final Color? color;
  final Widget? widget;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width:width?? double.infinity,
        height: height.h,
        decoration: BoxDecoration(
          color:color?? AppColors.selectedColor,
          borderRadius: BorderRadius.circular(borderRadius ?? 10.r),
        ),
        child: Center(
          child: FittedBox(
            child:widget?? Text(
              text??'',
              style: TextStyle(
                color: AppColors.white,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
