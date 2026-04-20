import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/widgets/invoice_sales_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MInvoiceSalesDetails extends StatelessWidget {
   MInvoiceSalesDetails({required this.invoiceDetailsData}) ;
   final Trx invoiceDetailsData;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit,InvoiceState>(builder: (context, state) {
      var cubit = InvoiceCubit.get(context);
      return ListView.builder(

        itemCount: invoiceDetailsData.saleInvoiceDetails?.length ?? 0,
        itemBuilder: (context, index) {
          return InvoiceSalesDetailsWidget(
            data: invoiceDetailsData.saleInvoiceDetails![index],
          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
