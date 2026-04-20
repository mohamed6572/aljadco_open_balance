import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../cubit/sale_order_cubit.dart';

class SaleOrderBotomWidget extends StatelessWidget {
  const SaleOrderBotomWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
        builder: (context, state) {
          var cubit = SaleOrderCubit.get(context);
          double totalAmount = cubit.totalPrice;
          return Container(
            decoration: BoxDecoration(
              border: Border(
                top: BorderSide(
                  color: AppColors.mainColor,
                  width: 1.0, // Adjust the width as needed
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} : ${cubit.totalPrice == 0.0 ? '0.0' : (((cubit.totalPrice)-(cubit.totalVat))).toStringAsFixed(2)}',
                        style: AppStyles.bold18(context)
                            .copyWith(color: AppColors.black),
                      ),
                      SizedBox(
                        width: 220,
                        child: Divider(
                          color: AppColors.mainColor,
                        ),
                      )
                      ,  Text(
                        '${AppLocalizations.of(context)!.translate(keyString.total_discount)} : ${cubit.totalDis == 0.0 ? '0.0' : (cubit.totalDis).toStringAsFixed(2)}',
                        style: AppStyles.bold18(context)
                            .copyWith(color: AppColors.black),
                      ),
                      SizedBox(
                        width: 220,
                        child: Divider(
                          color: AppColors.mainColor,
                        ),
                      )
                    ,
                      Text(
                        '${AppLocalizations.of(context)!.translate(keyString.vat)} : ${cubit.totalPrice == 0.0 ? '0.0' : cubit.totalVat.toStringAsFixed(2)}',
                        style: AppStyles.bold18(context)
                            .copyWith(color: AppColors.black),
                      ),
                      SizedBox(
                        width: 220,
                        child: Divider(
                          color: AppColors.mainColor,
                        ),
                      )
                      ,
                      Text(
                        '${AppLocalizations.of(context)!.translate(keyString.totalAfterTaxAndDiscount)} : ${cubit.totalPrice == 0.0 ? '0.0' : cubit.totalPrice.toStringAsFixed(2)}',
                        style: AppStyles.bold18(context)
                            .copyWith(color: AppColors.black),
                      ),
                    ],
                  ),
                  ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed:  () {


                          cubit.createSaleOrder(context);



                          },
                      child:
                      state is CreateSaleOrderLoadingState
                          ? CircularProgressIndicator(
                        color: AppColors.white,
                      )
                          :
                      Icon(
                        Icons.done,
                        color: AppColors.white,
                      )),

                ],
              ),
            ),
          );
        },
    listener: (context, state) {
      if( state is CreateSaleOrderLoadingState)
        {
        Utils.showLoadingScreen(context);
        }


    },
    );
  }



}
