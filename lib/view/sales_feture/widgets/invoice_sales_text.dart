import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';

class InvoiceTextWidget extends StatelessWidget {
  const InvoiceTextWidget({Key? key, required this.leftText, required this.rightText, this.leftStyle, this.righttStyle}) : super(key: key);
final String leftText ;
final String rightText ;
final TextStyle? leftStyle ;
final TextStyle? righttStyle ;
  @override
  Widget build(BuildContext context) {
    return  Text.rich(

      TextSpan(
        children: [  TextSpan(
          text: rightText,

          style: righttStyle !=null ? righttStyle : AppStyles.regular20(context).copyWith(color: Colors.black54),
        ),
          TextSpan(
            text: leftText,
            style:leftStyle !=null ? leftStyle :  AppStyles.regular20(context)
                .copyWith(color: AppColors.black),
          ),

        ],
      ),
    );
  }
}
