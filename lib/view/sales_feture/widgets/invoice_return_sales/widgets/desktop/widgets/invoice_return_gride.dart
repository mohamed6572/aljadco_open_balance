import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/invoice_return_widget.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;

import '../../../invoice_return_details/invoice_return_details.dart';

class InvoiceReturnGride extends StatelessWidget {
   InvoiceReturnGride({ required this.scrollController}) ;
  ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = ReturnInvoiceCubit.get(context);
        return  GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount:
            MediaQuery.of(context).size.width > 1400 ? 4 : 3,
            childAspectRatio: aspectRatio(context),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          controller: scrollController,
          itemCount: cubit.trxReturnList?.length ??
              0 +
                  (state is InvoiceReturnLoadingState &&
                      state.isLoadingMore
                      ? 1
                      : 0),
          itemBuilder: (context, index) {
            if (index == cubit.trxReturnList?.length &&
                state is InvoiceReturnLoadingState &&
                state.isLoadingMore) {
              // Display loading indicator at the end
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }
            return InvoiceReturnWidget(
              data: cubit.trxReturnList![index],
              printOnPressed: () async {
                Utils.printLayout(
                    context,
                    await cubit.printReturnInvoice(
                        context: context,
                        id: cubit.trxReturnList![index].id ?? 0));
              },
              shareOnPressed: () async {
                await sharePdf(
                    context,
                    await cubit.printReturnInvoice(
                        context: context,
                        id: cubit.trxReturnList![index].id ?? 0));
              },
            );
          },
        );
      },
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
