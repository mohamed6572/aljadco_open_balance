
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/desktop/widgets/sale_order_gride.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/desktop/widgets/sale_order_table.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/sale_order_cubit.dart';
import '../../models/sale_order_model.dart';


class DesktopSaleOrderWidget extends StatelessWidget {
  DesktopSaleOrderWidget({Key? key, required this.scrollHelper})
      : super(key: key);
  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        List<SaleOrderList> dataList = [];
        dataList = cubit.saleOrderList
           ;
        return  cubit.isTable == false && cubit.isGride == true
                ? SaleOrderGride(scrollHelper: scrollHelper)
                : cubit.isTable == true && cubit.isGride == false
                    ? SaleOrderTable(dataList: dataList,scrollHelper: scrollHelper)
                    : Container();
      },
      listener: (context, state) {},
    );
  }


}
