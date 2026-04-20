import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../cubit/sale_order_cubit.dart';
import '../sale_order_widget.dart';

class MSaleOrderWidget extends StatelessWidget {
  MSaleOrderWidget({Key? key, required  this.scrollHelper}) : super(key: key);
  InfiniteScrollHelper scrollHelper;
  @override
  Widget build(BuildContext context) {
    var cubit = SaleOrderCubit.get(context);
    return BlocConsumer<SaleOrderCubit,SaleOrderState>(builder: (context, state) {
      return ListView.builder(
        controller: scrollHelper.scrollController,
        itemCount:
             cubit.saleOrderList?.length ?? 0
         ,
        itemBuilder: (context, index) {
          if (index == cubit.saleOrderList.length &&
              (state is GetSaleOrderLoadingState && state.isLoadingMore )) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final saleData = cubit.saleOrderList![index];

          return SaleOrderWidget(
            data: saleData,

          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
