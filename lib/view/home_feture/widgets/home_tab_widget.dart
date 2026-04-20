import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/size_config.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';

class HomeTabWidget extends StatelessWidget {
   HomeTabWidget({Key? key, required this.text,  this.onTap,required this.imageUrl, this.iconSize = 55,  this.width,    this.color}) : super(key: key);
final String text;
final double iconSize;
final double? width;
final Color? color;
// final IconData icon;
final String? imageUrl;
final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: width ?? null,
        padding:  EdgeInsets.all(10),
        margin:  EdgeInsets.all(5),
        decoration:  BoxDecoration(color:color==null? AppColors.white: color,

          borderRadius: BorderRadius.circular(MediaQuery.sizeOf(context).width>1200 ?20: 20),
          boxShadow: [
            BoxShadow(
              color: AppColors.grey.withOpacity(0.5),
              spreadRadius: 2,
              blurRadius: 5,
              offset: Offset(0, 3),
            ),

          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [

            Image.network(
              imageUrl!,
              width: 50,
              height: 50,
                         //  color: AppColors.mainColor,
                        //    colorBlendMode: BlendMode.srcIn, // هذا يضمن أن اللون يطبق فقط على الأجزاء غير الشفافة من الصورة
              // الجزء المسؤول عن وقت التحميل (Loading)
              loadingBuilder: (context, child, loadingProgress) {
                if (loadingProgress == null) return child;
                return SizedBox(
                  width: 50,
                  height: 50,
                  child: Center(
                    child: CircularProgressIndicator(
                      strokeWidth: 2,
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.mainColor),
                    ),
                  ),
                );
              },
              // الجزء المسؤول عن حالة وجود خطأ في الرابط (Error)
              errorBuilder: (context, error, stackTrace) {
                return Icon(
                  Icons.broken_image_outlined, // أوIcons.error_outline
                  size: 50,
                  color: Colors.grey, // لون رمادي عشان يبان إنه "مكسور"
                );
              },
            ),

           // Icon(icon,size: getResponsiveImageSize(context,iamgeSize:iconSize),color: AppColors.mainColor,),
            10.verticalSpace,
            Text(text,style: AppStyles.bold18(context).copyWith(color: AppColors.black), textAlign: TextAlign.center,),
          ],
        ),

      ),
    );
  }
}
