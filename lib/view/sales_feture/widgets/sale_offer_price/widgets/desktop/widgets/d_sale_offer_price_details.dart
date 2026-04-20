import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/widgets/invoice_sales_details_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/sale_offer_price_details/widgets/sale_offer_price_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DSaleOfferPriceDetails extends StatelessWidget {
   DSaleOfferPriceDetails({required this.dataList}) ;
  final SaleOfferPriceList dataList;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit,SaleOfferPriceState>(builder: (context, state) {
      var cubit = SaleOfferPriceCubit.get(context);
      return GridView.builder(
        gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width>1500?3:2,
          childAspectRatio:aspectRatio( context),

          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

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
   double aspectRatio(BuildContext context) {
     double screenWidth = MediaQuery.of(context).size.width;

     const double smallScreenWidth = 1370.0;
     const double mediumScreenWidth = 1490.0;

     print('Screen Width: $screenWidth');

     if (screenWidth < smallScreenWidth) {
       print('Aspect ratio: 1.4');
       return 2.5;
     } else if (screenWidth < mediumScreenWidth) {
       print('Aspect ratio: 2.0');
       return 2.8;
     } else {
       print('Aspect ratio: 1.6');
       return 2;
     }
   }
}
