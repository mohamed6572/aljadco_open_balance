import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/invoice_return_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MInvoiceReturn extends StatelessWidget {
   MInvoiceReturn({Key? key,required this.scrollController}) : super(key: key);
  ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(builder: (context, state) {
      var cubit = ReturnInvoiceCubit.get(context);
      return ListView.builder(
        controller: scrollController,
        itemCount: cubit.trxReturnList?.length ??
            0 +
                (state is InvoiceReturnLoadingState && state.isLoadingMore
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
            shareOnPressed: () async{

              await sharePdf(
                  context,
                  await cubit.printReturnInvoice(
                      context: context,
                      id: cubit.trxReturnList![index].id ?? 0));
            },
          );
        },
      );

    }, listener: (context, state) {

    },);
  }
}
