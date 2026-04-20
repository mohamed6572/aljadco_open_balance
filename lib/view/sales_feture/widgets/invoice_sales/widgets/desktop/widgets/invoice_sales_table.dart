import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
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
import '../../../models/get_returned_quntity_model.dart';

class InvoiceSalesTable extends StatefulWidget {
   InvoiceSalesTable({super.key,required this.invoiceDataList,required this.scrollHelper});
  List<Trx> invoiceDataList;
   InfiniteScrollHelper scrollHelper;
  @override
  State<InvoiceSalesTable> createState() => _InvoiceSalesTableState();
}

class _InvoiceSalesTableState extends State<InvoiceSalesTable> {
  GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit,InvoiceState>(builder: (context, state) {
      var cubit = InvoiceCubit.get(context);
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
              TableCellVerticalAlignment.middle
              ,columnWidths: {
                0: FlexColumnWidth(1),
                1: FlexColumnWidth(1),
                2: FlexColumnWidth(1),
                3: FlexColumnWidth(1),
                4: FlexColumnWidth(1),
                5: FlexColumnWidth(1),
                6: FlexColumnWidth(1),
                7: FlexColumnWidth(2.1),
              },
              children: [

                TableRow(
                  children: [
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.invoice_number)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.clientName)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.paymentType)}'),
                    tableRow(
                        context, '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.Tax)}'),
                    tableRow(
                        context, '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)}'),
                    tableRow(context, '${AppLocalizations.of(context)!.translate(keyString.transaction_date)}'),

                    tableRow(context,  '${AppLocalizations.of(context)!.translate(keyString.actions)}',),
                  ],
                ),
                ...widget.invoiceDataList
                    .map(
                      (data) => TableRow(
                    children: [
                      tableCell('#${data.id}'),
                      tableCell('${data.totalInvoice}'),
                      tableCell(
                          data.clientName ?? 'N/A'),
                      tableCell(data.paymentType == 1
                          ? ' ${AppLocalizations.of(context)!.translate(keyString.cash)}'
                          : '${AppLocalizations.of(context)!.translate(keyString.credit)} '),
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
                              onPressed: () async {
                                await sharePdf(
                                    context,
                                    await cubit.printInvoice(
                                    context: context, id: data.id ?? 0));
                              },
                              icon: Icon(
                                Icons.share,
                                color: AppColors.mainColor,
                              )),
                          GestureDetector(
                              onTap: ()async {
                                Utils.printLayout(
                                    context,
                                    await cubit.printInvoice(
                                      printType: 1,
                                    context: context, id: data.id ?? 0));
                              },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 10,),
                                Icon(
                                  Icons.print,
                                  color: AppColors.mainColor,
                                ),
                                Text('A4',style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold
                                ),)
                              ],
                            ),),     SizedBox(width: 5,),
                          GestureDetector(
                              onTap: ()async {
                                Utils.printLayout(
                                    context,
                                    await cubit.printInvoice(
                                      printType: 2,
                                    context: context, id: data.id ?? 0));
                              },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 10,),
                                Icon(
                                  Icons.print,
                                  color: AppColors.mainColor,
                                ),
                                Text('Ibson',style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold
                                ),)
                              ],
                            ),),   SizedBox(width: 5,),
                          GestureDetector(
                              onTap: ()async {
                                Utils.printLayout(
                                    context,
                                    await cubit.printInvoice(
                                      printType: 3,
                                    context: context, id: data.id ?? 0));
                              },
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SizedBox(height: 10,),
                                Icon(
                                  Icons.print,
                                  color: AppColors.mainColor,
                                ),
                                Text('Small',style: TextStyle(
                                    fontSize: 12,
                                    color: AppColors.mainColor,
                                    fontWeight: FontWeight.bold
                                ),)
                              ],
                            ),),

                          IconButton(
                              onPressed: () {
                                showReturnInvoiceBottomSheet(
                                    context, cubit.returnedInvoiceQuntity);
                              },
                              icon: Icon(Icons.redo)),  IconButton(
                              onPressed: () {
                                Utils.navigateTo(
                                    context,
                                    InvoiceSalesDetails(
                                      invoiceDetailsData: data,
                                    ));
                              },
                              icon: Icon(Icons.remove_red_eye)),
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
  void showReturnInvoiceBottomSheet(BuildContext context, GetReturnedQuntityObj? invoiceData) {
     InvoiceCubit cubit = InvoiceCubit.get(context);

     showModalBottomSheet(
       context: context,
       isScrollControlled: true,
       builder: (BuildContext context) {
         return Padding(
           padding: MediaQuery.of(context).viewInsets,
           child: Form(
             key: _formKey,
             child: Wrap(
               children: [
                 ListView.builder(
                   shrinkWrap: true,
                   itemCount: invoiceData?.invoice?.saleInvoiceDetails?.length ?? 0,
                   itemBuilder: (context, index) {
                     var detail = invoiceData!.invoice!.saleInvoiceDetails![index];
                     return ListTile(
                       title: Text(detail.nameAr ?? ''),
                       subtitle: Text('${AppLocalizations.of(context)!.translate(keyString.quantity)}: ${detail.quantity}'),
                       trailing: SizedBox(
                         width: 100,
                         child: TextFormField(
                           initialValue: '0.0',
                           keyboardType: TextInputType.number,
                           onChanged: (value) {
                             setState(() {
                               detail.returnedQty =
                                   num.tryParse(value) ?? detail.quantity!;
                             });
                           },
                           validator: (value) {
                             final intValue =
                                 num.tryParse(value ?? '') ?? detail.quantity!;
                             if (intValue > detail.quantity!) {
                               return '${AppLocalizations.of(context)!.translate(keyString.the_entered_quantity_is_greater_than_the_available_quantity)}';
                             } else if (intValue < 0) {
                               return '${AppLocalizations.of(context)!.translate(keyString.quntity_must_be_postive)}';
                             }
                             return null;
                           },
                         ),
                       ),
                     );
                   },
                 ),
                 Center(
                   child: BlocConsumer<InvoiceCubit, InvoiceState>(
                     listener: (context, state) {
                       if (state is CreateReturnInvoiceSuccessState) {
                         Navigator.pop(context); // Close the bottom sheet
                         Utils.snackBarSuccess(context,
                             message: '${AppLocalizations.of(context)!.translate(keyString.invoice_returned_successfully)}');
                       } else if (state is CreateReturnInvoiceErrorState) {
                         Navigator.pop(context); // Close the bottom sheet
                         Utils.snackBarFailed(context,
                             message: '${AppLocalizations.of(context)!.translate(keyString.faild_to_rereturn_invoice)}');
                       }
                     },
                     builder: (context, state) {
                       return ElevatedButton(
                         onPressed: () {
                           if (_formKey.currentState!.validate()) {
                             final updatedDetails =
                             invoiceData?.invoice?.saleInvoiceDetails?.map((detail) {
                               // Ensure returnedQty is set to the original quantity if not modified
                               detail.returnedQty ??= detail.quantity!;
                               print(detail.returnedQty);

                               return ReturnInvoiceDetail(
                                 price: detail.price ?? 0,
                                 discount: detail.discount ?? 0,
                                 vat: detail.vat ?? 0,
                                 itemID: detail.itemID ?? 0,
                                 quantity: detail.quantity ?? 0,
                                 uniteId: detail.uniteId ?? 0,
                                 saleInvoiceDetailId: detail.id ?? 0,
                                 productId: detail.productId ?? 0,
                                 returnedQty: detail.returnedQty ?? 0,
                                 correctQty: detail.correctQty ?? 0,
                                 docDate: DateTime.now().toIso8601String(),
                                 productBarcode: detail.productBarcode ?? '',
                                 totalPriceAfterVat:
                                 detail.totalPriceAfterVat ?? 0,
                                 vatAmount: detail.vatAmount ?? 0,
                               );
                             }).toList();

                             cubit.createReturnInvoice(
                                 invoiceData!.invoice!, updatedDetails!);
                           }
                         },
                         style: ElevatedButton.styleFrom(
                           backgroundColor: AppColors.mainColor,
                         ),
                         child: state is CreateReturnInvoiceLoadingState
                             ? Padding(
                           padding: const EdgeInsets.all(8.0),
                           child: CircularProgressIndicator(
                             valueColor: AlwaysStoppedAnimation<Color>(
                                 Colors.white),
                           ),
                         )
                             : Text('${AppLocalizations.of(context)!.translate(keyString.return_confirmation)}',
                             style: AppStyles.medium18(context)),
                       );
                     },
                   ),
                 ),
               ],
             ),
           ),
         );
       },
     );
   }}
