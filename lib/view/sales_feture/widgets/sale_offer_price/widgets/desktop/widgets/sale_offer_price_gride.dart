import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/invoice_sales_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/sale_offer_price_widget.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

class SaleOfferPriceGride extends StatelessWidget {
  SaleOfferPriceGride({required this.scrollHelper});

  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1400 ? 4 : 3,
            childAspectRatio: aspectRatio(context),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          controller: scrollHelper.scrollController,
          itemCount: cubit.saleOfferList.length ?? 0,
          itemBuilder: (context, index) {
            if (index == cubit.saleOfferList.length &&
                (state is GetSaleOfferPriceLoadingState && state.isLoadingMore) ){
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }

            final data = cubit.saleOfferList[index];

            return SaleOfferPriceWidget(
              data: data,

            );
          },
        );
      },
      listener: (context, state) {},
    );
  }

  double aspectRatio(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;

    const double smallScreenWidth = 1400.0;
    const double mediumScreenWidth = 1600.0;

    if (screenWidth < smallScreenWidth) {
      return 1.6;
    } else if (screenWidth < mediumScreenWidth) {
      return 1.3;
    } else {
      return 1.5;
    }
  }
}
