import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/invoice_return_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TInvoiceReturnDetails extends StatelessWidget {

  const TInvoiceReturnDetails({Key? key, required this.invoiceDetailsData}) : super(key: key);
  final ReturnTrx invoiceDetailsData;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(builder: (context, state) {
      var cubit = ReturnInvoiceCubit.get(context);
      return ListView.builder(

        itemCount: invoiceDetailsData.saleInvoiceReturnDetails?.length ?? 0,
        itemBuilder: (context, index) {
          return InvoiceReturnDetailsWidget(
            data: invoiceDetailsData.saleInvoiceReturnDetails![index],
          );
        },
      );
    }, listener: (context, state) {

    },);
  }
}
