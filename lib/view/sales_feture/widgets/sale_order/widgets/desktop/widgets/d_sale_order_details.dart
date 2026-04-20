import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/sale_order_details/widgets/sale_order_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/sale_order_cubit.dart';
import '../../../models/sale_order_model.dart';

class DSaleOrderDetails extends StatelessWidget {
   DSaleOrderDetails({required this.dataList}) ;
  final SaleOrderList dataList;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit,SaleOrderState>(builder: (context, state) {
      var cubit = SaleOrderCubit.get(context);
      return GridView.builder(
        gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width>1500?3:2,
          childAspectRatio:aspectRatio( context),

          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),

        itemCount: dataList.saleOrderDetails?.length ?? 0,
        itemBuilder: (context, index) {
          return SaleOrderDetailsWidget(
            dataList: dataList.saleOrderDetails![index],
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
