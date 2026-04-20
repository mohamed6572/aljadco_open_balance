import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/edit_sale_order/d_edit_sale_order.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../cubit/sale_order_cubit.dart';
import '../../../models/sale_order_model.dart';
import '../../sale_order_details/sale_order_details_screen.dart';

class SaleOrderTable extends StatefulWidget {
   SaleOrderTable({super.key,required this.dataList,required this.scrollHelper});
  List<SaleOrderList> dataList;
   InfiniteScrollHelper scrollHelper;
  @override
  State<SaleOrderTable> createState() => _SaleOrderTableState();
}

class _SaleOrderTableState extends State<SaleOrderTable> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit,SaleOrderState>(builder: (context, state) {
      var cubit = SaleOrderCubit.get(context);
      return Padding(
        padding: const EdgeInsets.all(8.0),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: SingleChildScrollView(
            controller: widget.scrollHelper.scrollController,
            child: Table(
              border: TableBorder.all(
                  color: AppColors.mainColor),
              defaultVerticalAlignment:
              TableCellVerticalAlignment.middle,columnWidths: {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
                5: FlexColumnWidth(1),
                6: FlexColumnWidth(1),
                7: FlexColumnWidth(1.2),
              },
              children: [

                TableRow(
                  children: [
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.invoice_number)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.clientName)}'),
                    tableRow(
                        context, '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.Tax)}'),
                    tableRow(
                        context, '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.transaction_date)}'),

                    tableRow(context,  '${AppLocalizations.of(context)!.translate(keyString.actions)}',),
                  ],
                ),
                ...widget.dataList
                    .map(
                      (data) => TableRow(
                    children: [
                      tableCell('#${data.id}'),
                      tableCell('${data.totalInvoice}'),
                      tableCell(
                          data.clientName ?? 'N/A'),

                      tableCell(data
                          .totalInvoiceVatAmount
                          .toString()),
                      tableCell(data
                          .totalInvoiceAfterVat
                          .toString()),
                      tableCell(intl.DateFormat(
                          'yyyy/MM/dd')
                          .format(DateTime.parse(
                          data.docDate ?? ''))),

                       Row(
                         mainAxisAlignment: MainAxisAlignment.center,
                         children: [
                           IconButton(
                                  onPressed: () {
                                    Utils.navigateTo(
                                        context,
                                        SaleOrderDetailsScreen(
                                          dataList: data,
                                        ));
                                  },
                                  icon: Icon(Icons.remove_red_eye)),

                           IconButton(
                               onPressed: () {
                                 if (data.id != null &&
                                     state is! DeleteSaleOrderLoadingState)
                                   cubit.deleteSaleOrder(data.id ?? 0);
                               },
                               icon:  Icon(
                                 Icons.delete,
                                 color: Colors.red,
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

    }, listener: (context, state) {

    },);
  }
}
