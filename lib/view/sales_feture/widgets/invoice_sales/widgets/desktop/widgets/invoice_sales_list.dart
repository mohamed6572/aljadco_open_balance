import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/d_invoice_sales_widget.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';

class InvoiceSalesList extends StatelessWidget {
  InvoiceSalesList({required this.scrollHelper});

  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Column(
          children: [
            headerListWidget(context: context, headerList: [
              '${AppLocalizations.of(context)!.translate(keyString.actions)}',

              '${AppLocalizations.of(context)!.translate(keyString.transaction_date)}',
              '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)}',
              '${AppLocalizations.of(context)!.translate(keyString.Tax)}',
              '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)}',
              '${AppLocalizations.of(context)!.translate(keyString.paymentType)}',
              '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
              '${AppLocalizations.of(context)!.translate(keyString.invoice_number)}',
            ]),
            Expanded(
              child: ListView.builder(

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

                  final invoiceData =
                  cubit.searchedInvoiceList?.isEmpty ?? true
                      ? cubit.trxList![index]
                      : cubit.searchedInvoiceList![index];

                  return DInvoiceSalesWidget(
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
              ),
            ),
          ],
        );
      },
      listener: (context, state) {},
    );
  }


}
