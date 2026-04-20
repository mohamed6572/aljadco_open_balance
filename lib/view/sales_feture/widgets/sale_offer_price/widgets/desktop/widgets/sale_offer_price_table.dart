import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/edit_sale_offer_price/d_edit_sale_offer_price.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/models/return_data_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../sale_offer_price_details/sale_offer_price_details_screen.dart';
import '../../sale_offer_price_details/widgets/sale_offer_price_details_widget.dart';
import 'd_sale_offer_price_details.dart';

class SaleOfferPriceTable extends StatefulWidget {
   SaleOfferPriceTable({super.key,required this.dataList,required this.scrollHelper});
  List<SaleOfferPriceList> dataList;
   InfiniteScrollHelper scrollHelper;
  @override
  State<SaleOfferPriceTable> createState() => _SaleOfferPriceTableState();
}

class _SaleOfferPriceTableState extends State<SaleOfferPriceTable> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit,SaleOfferPriceState>(builder: (context, state) {
      var cubit = SaleOfferPriceCubit.get(context);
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
                                        SaleOfferPirceDetailsScreen(
                                          dataList: data,
                                        ));
                                  },
                                  icon: Icon(Icons.remove_red_eye)),
                           IconButton(
                                  onPressed: () {
                                    cubit.searchCustomers(data.clientName??'',isEdit: true);
                                    cubit.editSaleOfferPriceInit(data);
                                    print(cubit.selectedItems);

                                      Utils.navigateTo(context, DEditSaleOfferPrice());

                                  },
                                  icon: Icon(Icons.edit),color: AppColors.selectedColor,),
                           IconButton(
                               onPressed: () {
                                 if (data.id != null &&
                                     state is! DeleteSaleOfferPriceLoadingState)
                                   cubit.deleteSaleOfferPrice(data.id ?? 0);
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
