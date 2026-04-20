import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/utils.dart';
import '../sale_offer_price_widget.dart';

class MSaleOfferPriceWidget extends StatelessWidget {
  MSaleOfferPriceWidget({Key? key, required  this.scrollHelper}) : super(key: key);
  InfiniteScrollHelper scrollHelper;
  @override
  Widget build(BuildContext context) {
    var cubit = SaleOfferPriceCubit.get(context);
    return BlocConsumer<SaleOfferPriceCubit,SaleOfferPriceState>(builder: (context, state) {
      return ListView.builder(
        controller: scrollHelper.scrollController,
        itemCount:
             cubit.saleOfferList?.length ?? 0
         ,
        itemBuilder: (context, index) {
          if (index == cubit.saleOfferList.length &&
              (state is GetSaleOfferPriceLoadingState && state.isLoadingMore )) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final saleData = cubit.saleOfferList![index];

          return SaleOfferPriceWidget(
            data: saleData,

          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
