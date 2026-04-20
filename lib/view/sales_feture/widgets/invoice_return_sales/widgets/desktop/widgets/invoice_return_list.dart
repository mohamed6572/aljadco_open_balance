
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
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
import 'invoice_return_list_widget.dart';

class InvoiceReturnList extends StatelessWidget {
  InvoiceReturnList({ required this.scrollController}) ;
  ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = ReturnInvoiceCubit.get(context);
        return  Column(
          children: [
            headerListWidget(context: context, headerList: [
              '${AppLocalizations.of(context)!.translate(keyString.print)}',
              '${AppLocalizations.of(context)!.translate(keyString.share)}',
              '${AppLocalizations.of(context)!.translate(keyString.transaction_date)}',
              '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)}',
              '${AppLocalizations.of(context)!.translate(keyString.Tax)}',
              '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)}',
              '${AppLocalizations.of(context)!.translate(keyString.paymentType)}',
              '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
            ]),
            Expanded(
              child: ListView.builder(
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
                  return InvoiceReturnListWidget(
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
              ),
            ),
          ],
        );
      },
    );
  }
}
