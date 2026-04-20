import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/sale_order_details/widgets/sale_order_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/sale_order_cubit.dart';
import '../../../models/sale_order_model.dart';

class MSaleOrderDetails extends StatelessWidget {
   MSaleOrderDetails({required this.dataList}) ;
   final SaleOrderList dataList;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit,SaleOrderState>(builder: (context, state) {
      var cubit = SaleOrderCubit.get(context);
      return ListView.builder(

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
}
