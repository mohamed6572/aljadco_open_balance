import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/assets.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';

class LogoWidget extends StatelessWidget {
   LogoWidget({super.key,this.height});
double? height;
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: AppColors.mainColor,
          borderRadius: BorderRadius.only(
            bottomLeft: Radius.circular(40.r),
            bottomRight: Radius.circular(40.r),
          )),
      width: double.infinity.w,
      height:height?? (MediaQuery.sizeOf(context).height / 1.75).h,
      child: Center(
        child: Image.asset(
          Assets.logo,
        ),
      ),
    );
  }
}
