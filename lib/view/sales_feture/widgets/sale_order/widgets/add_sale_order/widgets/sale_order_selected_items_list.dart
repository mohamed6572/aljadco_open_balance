import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/local_service/cubit/local_cubit.dart';
import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../cubit/sale_order_cubit.dart';

class SaleOrderSelectedItemsList extends StatelessWidget {
  const SaleOrderSelectedItemsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var cubit = SaleOrderCubit.get(context);
    return Expanded(
      child: _buildItem(context,),
    );
  }
  Widget _buildItem(BuildContext context) {
    var cubit = SaleOrderCubit.get(context);
    return ListView.builder(
      shrinkWrap: true,
      itemCount: cubit.selectedItems.length,
      itemBuilder: (context, index) {
        final item = cubit.selectedItems[index];
        return Container(
          margin: EdgeInsets.symmetric(vertical: 5),
          padding: EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset:
                Offset(0, 3), // changes position of shadow
              ),
            ],
            border: Border.all(color: Colors.grey[300]!),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [

              Text(
                ' ${AppLocalizations.of(context)!.translate(keyString.productName)} : ${(context.read<LocaleCubit>().state == Locale('en') ?item.product.nameEn : item.product.nameAr)}',
                style: AppStyles.bold18(context)
                    .copyWith(color: AppColors.black),
              ),
              SizedBox(height: 5.h),
              Text(
                '${AppLocalizations.of(context)!.translate(keyString.price_per_piece)}: ${item.pricePerPiece?.toStringAsFixed(2)}',
                style: AppStyles.regular14(context)
                    .copyWith(color: AppColors.black),
              ),
              SizedBox(height: 5.h),
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${AppLocalizations.of(context)!.translate(keyString.quantity)}: ${item.quantity}',
                      style: AppStyles.regular14(context)
                          .copyWith(color: AppColors.black),
                    ),
                    Text(
                      '${AppLocalizations.of(context)!.translate(keyString.discount)}: ${item.discount} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
                      style: AppStyles.regular14(context)
                          .copyWith(color: AppColors.black),
                    ),Text(
                      '${AppLocalizations.of(context)!.translate(keyString.vat)}: ${item.vat} ${AppLocalizations.of(context)!.translate(keyString.ryial)}',
                      style: AppStyles.regular14(context)
                          .copyWith(color: AppColors.black),
                    ),
                  ],
                ),   Container(
                  width: 80,
                  padding: EdgeInsets.symmetric(horizontal: 5, vertical:5),
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColors.mainColor),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      InkWell(
                        onTap: () {
                          cubit.increaseItemQuantityForOne(index);
                        },
                        child: Icon(
                          Icons.add,

                          color: AppColors.mainColor,
                        ),
                      ),
                      InkWell(
                        onTap: () {
                          cubit.decreaseItemQuantityForOne(index);
                        },
                        child: Icon(
                          Icons.remove,

                          color: AppColors.mainColor,
                        ),
                      ),
                    ],
                  ),
                ),





                ],
              ),
              SizedBox(height: 5.h),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${AppLocalizations.of(context)!.translate(keyString.totalAfterTaxAndDiscount)}: ${item.priceAfterVat?.toStringAsFixed(2)}',
                    style: AppStyles.bold16(context)
                        .copyWith(color: AppColors.black),
                  ),  IconButton(
                      onPressed: () {
                        cubit.removeItemFromList(index);
                      },
                      icon: Icon(
                        Icons.delete_outline,
                        color: AppColors.error,
                      )),

                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
