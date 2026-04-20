import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/widgets/invoice_sales_details_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/sale_offer_price_details/widgets/sale_offer_price_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MSaleOfferPriceDetails extends StatelessWidget {
   MSaleOfferPriceDetails({required this.dataList}) ;
   final SaleOfferPriceList dataList;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit,SaleOfferPriceState>(builder: (context, state) {
      var cubit = SaleOfferPriceCubit.get(context);
      return ListView.builder(

        itemCount: dataList.saleOfferPriceDetails?.length ?? 0,
        itemBuilder: (context, index) {
          return SaleOfferPriceDetailsWidget(
            dataList: dataList.saleOfferPriceDetails![index],
          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
