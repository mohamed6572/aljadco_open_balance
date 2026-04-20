import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/sale_order_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../cubit/sale_order_cubit.dart';

class SaleOrderGride extends StatelessWidget {
  SaleOrderGride({required this.scrollHelper});

  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1400 ? 4 : 3,
            childAspectRatio: aspectRatio(context),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          controller: scrollHelper.scrollController,
          itemCount: cubit.saleOrderList.length ?? 0,
          itemBuilder: (context, index) {
            if (index == cubit.saleOrderList.length &&
                (state is GetSaleOrderLoadingState && state.isLoadingMore) ){
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }

            final data = cubit.saleOrderList[index];

            return SaleOrderWidget(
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
