import 'package:flutter/material.dart';

class SizeConfig {
  static const double desktop = 1200;
  static const double tablet = 900;

  static late double width, height;

  static init(BuildContext context) {
    height = MediaQuery.sizeOf(context).height;
    width = MediaQuery.sizeOf(context).width;
  }
}

double getScaleFactor(BuildContext context) {
  double width = MediaQuery.sizeOf(context).width;
  if (width < SizeConfig.tablet) {
    return width / 550;
  } else if (width < SizeConfig.desktop) {
    return width / 8000;
  } else {
    return width / 1920;
  }
}
 double getResponsiveFontSize(BuildContext context, {required double fontSize}) {
double scaleFactor = getScaleFactor(context);
double responsiveFontSize = fontSize * scaleFactor;

double lowerLimit = fontSize * .8;
double upperLimit = fontSize * 1.2;

return responsiveFontSize.clamp(lowerLimit, upperLimit);
}
double getResponsiveImageSize(BuildContext context, {required double iamgeSize}) {
double scaleFactor = getScaleFactor(context);
double responsiveFontSize = iamgeSize * scaleFactor;

double lowerLimit = iamgeSize * 1.2;
double upperLimit = iamgeSize * 1.7;

return responsiveFontSize.clamp(lowerLimit, upperLimit);
}
