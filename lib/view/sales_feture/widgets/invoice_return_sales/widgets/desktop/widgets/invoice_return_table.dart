import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../invoice_return_details/invoice_return_details.dart';

class InvoiceReturnTable extends StatelessWidget {
   InvoiceReturnTable({Key? key, required this.data,required this.scrollController}) : super(key: key);
  final List<ReturnTrx> data ;
   ScrollController scrollController;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(
  listener: (context, state) {
    // TODO: implement listener
  },
  builder: (context, state) {
    var cubit = ReturnInvoiceCubit.get(context);
    return Padding(
      padding:  EdgeInsets.all(8.0),
      child: Directionality(
        textDirection: TextDirection.rtl,
        child: SingleChildScrollView(
          controller:scrollController,
          child: Table(
            border: TableBorder.all(
                color: AppColors.mainColor),
            defaultVerticalAlignment:
            TableCellVerticalAlignment.middle,
            children: [
              TableRow(
                children: [
                  tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.clientName)}'),
                  tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.paymentType)}'),
                  tableRow(
                      context, '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)}'),
                  tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.Tax)}'),
                  tableRow(
                      context, '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)}'),
                  tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.transaction_date)}'),
                  tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.actions)}'),

                ],
              ),
              ...cubit.trxReturnList!
                  .map(
                    (data) => TableRow(
                  children: [
                    tableCell(data.clientName ?? 'N/A'),
                    tableCell(data.paymentType == 1 ? '${AppLocalizations.of(context)!.translate(keyString.cash)}' : '${AppLocalizations.of(context)!.translate(keyString.credit)} '),
                    tableCell(data.totalInvoice.toString()),
                    tableCell(data.totalInvoiceVatAmount.toString()),
                    tableCell(data.totalInvoiceAfterVat.toString()),
                    tableCell(intl.DateFormat('yyyy/MM/dd').format(DateTime.parse(data.createdDate ?? ''))),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [

                        IconButton(
                            onPressed: ()async {   await sharePdf(
                                context,
                                await cubit.printReturnInvoice(
                                context: context,
                                id: data.id ?? 0));

                            },
                            icon: Icon(
                              Icons.share,
                              color: AppColors.mainColor,
                            )),
                        IconButton(
                            onPressed: () async {
                              Utils.printLayout(
                                  context,
                                  await cubit.printReturnInvoice(
                                  context: context,
                                  id: data.id ?? 0));
                            },
                            icon: Icon(
                              Icons.print,
                              color: AppColors.mainColor,
                            )),     IconButton(
                            onPressed: () async {
                              Utils.navigateTo(context, InvoiceReturnDetails(invoiceDetailsData: data,) );
                            },
                            icon: Icon(
                              Icons.remove_red_eye,
                              color: AppColors.black,
                            )),
                      ],
                    ),
          
                    // Extract date part
                  ],
                ),
              )
                  .toList(),
            ],
          ),
        ),
      ),
    );
  },
);
  }
}
