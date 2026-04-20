import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/add_sale_offer_price/widgets/sale_offer_clientName.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/add_sale_offer_price/widgets/sale_offer_productName_search_drop_down_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/add_sale_offer_price/widgets/sale_offer_price_botom_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../widgets/sale_offer_price_selected_items_list.dart';

class DAddSaleOfferPrice extends StatelessWidget {
  const DAddSaleOfferPrice({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(
              title: '${AppLocalizations.of(context)!.translate(keyString.add_sale_offer)}',
              context: context,
              leading: IconButton(
                  onPressed: () {
                    cubit.clearAll();
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back))),
          body: Padding(
            padding: EdgeInsets.all(20.0),
            child: Row(
              children: [   Expanded(
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                          style: AppStyles.bold18(context)
                              .copyWith(color: AppColors.black),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    SaleOfferClientName(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Text(
                          '${AppLocalizations.of(context)!.translate(keyString.productName)}',
                          style: AppStyles.bold18(context)
                              .copyWith(color: AppColors.black),
                        )
                      ],
                    ),
                    SizedBox(
                      height: 10.h,
                    ),
                    SaleOfferProductNameSearchDropdownWidget(),
                    SizedBox(
                      height: 10.h,
                    ),
                  ],
                ),
              ),

                VerticalDivider(
                  color: AppColors.mainColor,

                ),
                Expanded(
                    child: Column(
                      children: [
                        SaleOfferPriceSelectedItemsList(),
                        SaleOfferPriceBotomWidget()
                      ],
                    )),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
        if (state is CreateSaleOfferPriceSuccessState) {
          SaleOfferPriceCubit.get(context).getSaleOfferPriceInit();
          SaleOfferPriceCubit.get(context).getSalesOfferPrice();
          SaleOfferPriceCubit.get(context).clearAll();
          Utils.hideLoadingScreen(context);
          Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)!.translate(keyString.saved_done)}');
        } else if (state is CreateSaleOfferPriceErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
      },
    );
  }
}
