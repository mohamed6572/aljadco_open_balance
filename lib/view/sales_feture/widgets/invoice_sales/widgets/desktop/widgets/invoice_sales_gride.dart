import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/invoice_sales_widget.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

class InvoiceSalesGride extends StatelessWidget {
  InvoiceSalesGride({required this.scrollHelper});

  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: MediaQuery.of(context).size.width > 1400 ? 4 : 3,
            childAspectRatio: aspectRatio(context),
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
          ),
          controller: scrollHelper.scrollController,
          itemCount: cubit.searchedInvoiceList?.isEmpty ?? true
              ? cubit.trxList?.length ?? 0
              : cubit.searchedInvoiceList?.length,
          itemBuilder: (context, index) {
            if (index == cubit.trxList?.length &&
                (state is InvoiceLoadingState && state.isLoadingMore ||
                    state is SearchInvoiceLoadingState)) {
              return Center(
                child: Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: CircularProgressIndicator(),
                ),
              );
            }

            final invoiceData = cubit.searchedInvoiceList?.isEmpty ?? true
                ? cubit.trxList![index]
                : cubit.searchedInvoiceList![index];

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
                        context: context, id: invoiceData.id ?? 0));
              },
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
