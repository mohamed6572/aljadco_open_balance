import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';

class SaleOfferPriceBotomWidget extends StatelessWidget {
  const SaleOfferPriceBotomWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
        builder: (context, state) {
          var cubit = SaleOfferPriceCubit.get(context);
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
                  Text(
                    '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} : ${cubit.totalPrice == 0.0 ? '0.0' : cubit.totalPrice.toStringAsFixed(2)}',
                    style: AppStyles.bold18(context)
                        .copyWith(color: AppColors.black),
                  ),   ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.mainColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed:  () {
                        // if(cubit.selectedItems.isNotEmpty) {
                        //   print('selectedItems');
                        //       cubit.createInvoice();
                        //     }
                        // if(cubit.dSelectedItems.isNotEmpty){
                        //   print('dSelectedItems');
                        //   cubit.D_createInvoice();
                        // }

                          cubit.createSaleOfferPrice(context);



                          },
                      child:
                      state is CreateSaleOfferPriceLoadingState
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
      if( state is CreateSaleOfferPriceLoadingState)
        {
        Utils.showLoadingScreen(context);
        }


    },
    );
  }



}
