import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/assets.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';

class InvoiceSalesDetailsWidget extends StatelessWidget {
  const InvoiceSalesDetailsWidget({Key? key, required this.data})
      : super(key: key);
  final SaleInvoiceDetails data;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(8.0),
      padding: EdgeInsets.all(16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.5),
            spreadRadius: 2,
            blurRadius: 5,
            offset: Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            '${AppLocalizations.of(context)!.translate(keyString.product)}',
            style: AppStyles.bold20(context)
                .copyWith(color: AppColors.mainColor),
          ),
          Row(
            children: [
              Container(
              width: 120.0,
              height: 120.0,
              margin: EdgeInsets.only(
                  top: 5.0.h, bottom: 5.0.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(10.0),
                image: DecorationImage(
                  image: AssetImage('${Assets.productBG}'),
                  fit: BoxFit.cover,
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 5,
                    offset: Offset(0, 5),
                  ),
                ],
              ),
            ),
              SizedBox(
                width: 5.0.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text('#${data.id}',
                      style: AppStyles.medium18(context)
                          .copyWith(color: AppColors.grey)),
                  SizedBox(
                    width:MediaQuery.sizeOf(context).width<900 ?  MediaQuery.sizeOf(context).width * 0.5: null,
                    child: Text('${context.read<LocaleCubit>().state == Locale('en') ?data.nameEn: data.nameAr}',
                        style: AppStyles.bold20(context)
                            .copyWith(color: AppColors.black),),
                  ),
                  InvoiceTextWidget(
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.price_per_piece)} : ',
                    righttStyle: AppStyles.medium18(context)
                        .copyWith(color: AppColors.black),
                    leftStyle: AppStyles.medium20(context)
                        .copyWith(color: AppColors.mainColor),
                    leftText: '${data.price}',
                  ),
                  InvoiceTextWidget(
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.Tax)} : ',
                  righttStyle  : AppStyles.medium18(context)
                        .copyWith(color: AppColors.black),
                    leftStyle: AppStyles.medium20(context)
                        .copyWith(color: AppColors.mainColor),
                    leftText: '${data.vatAmount}',
                  ),
                  InvoiceTextWidget(
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.quantity)} : ',
                    righttStyle: AppStyles.medium18(context)
                        .copyWith(color: AppColors.black),
                    leftStyle: AppStyles.medium20(context)
                        .copyWith(color: AppColors.mainColor),
                    leftText: '${data.quantity}',
                  ),
                ],
              ),

            ],
          ),
          Divider(
            color: AppColors.mainColor,
          ),
          SizedBox(
            height: 10.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InvoiceTextWidget(
                rightText: '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} :  ',
                righttStyle: AppStyles.bold20(context)
                    .copyWith(color: AppColors.black),
                leftStyle: AppStyles.bold24(context)
                    .copyWith(color: AppColors.mainColor),
                leftText: '${data.totalPriceAfterVat}',
              ),
              InvoiceTextWidget(
                leftText: '${
                   // calculateDiscountPercentage(
  //  discountedPrice:
                data.discount
                    //as double ,originalPrice: data.price as double).round()
                }   ',
                leftStyle: AppStyles.bold24(context)
                    .copyWith(color: AppColors.error),
                righttStyle:AppStyles.bold20(context)
                  .copyWith(color: AppColors.black),
                rightText: '${AppLocalizations.of(context)!.translate(keyString.discount)} ',
              ),

            ],
          )
        ],
      ),
    );
  }
  // double calculateDiscountPercentage(
  //     {required double originalPrice, required double discountedPrice}) {
  //   return ((originalPrice - discountedPrice) / originalPrice) * 100;
  // }
}
