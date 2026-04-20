import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/invoice_return_details_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DInvoiceReturnDetails extends StatelessWidget {

  const DInvoiceReturnDetails({Key? key, required this.invoiceDetailsData}) : super(key: key);
  final ReturnTrx invoiceDetailsData;
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit,ReturnInvoiceState>(builder: (context, state) {
      var cubit = ReturnInvoiceCubit.get(context);
      return GridView.builder(
        gridDelegate:   SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: MediaQuery.sizeOf(context).width>1500?3:2,
          childAspectRatio:aspectRatio( context),

          crossAxisSpacing: 10,
          mainAxisSpacing: 10,
        ),
        itemCount: invoiceDetailsData.saleInvoiceReturnDetails?.length ?? 0,
        itemBuilder: (context, index) {
          return InvoiceReturnDetailsWidget(
            data: invoiceDetailsData.saleInvoiceReturnDetails![index],
          );
        },
      );
    }, listener: (context, state) {

    },);
  } double aspectRatio(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    const double smallScreenWidth = 1370.0;
    const double mediumScreenWidth = 1490.0;
    if (screenWidth < smallScreenWidth) {
      return 2.5;
    } else if (screenWidth < mediumScreenWidth) {
      return 2.8;
    } else {
      return 2;
    }
  }
}
