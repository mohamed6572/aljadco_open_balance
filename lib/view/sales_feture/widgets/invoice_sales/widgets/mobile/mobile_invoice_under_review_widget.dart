import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/utils.dart';
import '../invoice_sales_widget.dart';

class MobileInvoiceUnderReviewWidget extends StatelessWidget {
   MobileInvoiceUnderReviewWidget({Key? key, required  this.scrollHelper}) : super(key: key);
  InfiniteScrollHelper scrollHelper;
  @override
  Widget build(BuildContext context) {
    var cubit = InvoiceCubit.get(context);
    return BlocConsumer<InvoiceCubit,InvoiceState>(builder: (context, state) {
      return ListView.builder(
        controller: scrollHelper.scrollController,
        itemCount: cubit.searchedInvoiceUnderReviewList?.isEmpty ?? true
            ? cubit.invoicesUnderReview?.length ?? 0
            : cubit.searchedInvoiceUnderReviewList?.length,
        itemBuilder: (context, index) {
          if (index == cubit.invoicesUnderReview?.length &&
              (state is InvoiceLoadingState && state.isLoadingMore ||
                  state is SearchInvoiceLoadingState)) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(8.0),
                child: CircularProgressIndicator(),
              ),
            );
          }

          final invoiceData = cubit.searchedInvoiceUnderReviewList?.isEmpty ?? true
              ? cubit.invoicesUnderReview![index]
              : cubit.searchedInvoiceUnderReviewList![index];

          return InvoiceSalesWidget(
            data: invoiceData,
            printSmallOnPressed: () async {
              print('Print Invoice ${invoiceData.id}');
              Utils.printLayout(
                  context,
                  await cubit.printInvoice(
                    printType: 3,
                      context: context,
                      id: invoiceData.id ?? 0));
            },
            printIbsonOnPressed: () async {
              print('Print Invoice ${invoiceData.id}');
              Utils.printLayout(
                  context,
                  await cubit.printInvoice(
                    printType: 2,
                      context: context,
                      id: invoiceData.id ?? 0));
            },
            printa4OnPressed: () async {
              print('Print Invoice ${invoiceData.id}');
              Utils.printLayout(
                  context,
                  await cubit.printInvoice(
                      context: context,
                      printType: 1,
                      id: invoiceData.id ?? 0));
            },
            shareOnPressed: () async {
              await sharePdf(
                  context,
                  await cubit.printInvoice(
                      context: context,
                      id: invoiceData.id ?? 0));
            },
          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
