import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/invoice_return_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';
import 'package:intl/intl.dart' as intl;

class InvoiceReturnListWidget extends StatelessWidget {
  const InvoiceReturnListWidget({Key? key, required this.data, this.shareOnPressed, this.printOnPressed}) : super(key: key);
  final ReturnTrx data ;
  final void Function()? shareOnPressed ;
  final void Function()? printOnPressed ;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Utils.navigateTo(context, InvoiceReturnDetails(invoiceDetailsData: data,) );
      },
      child: Container(
          margin: EdgeInsets.all(8.0),
          padding: EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.0),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.5),
                spreadRadius: 2,
                blurRadius: 5,
                offset: Offset(0, 3),
              ),
            ],
          ),
          child:Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [

              Expanded(
                child: IconButton(
                    onPressed: printOnPressed,
                    icon: Icon(
                      Icons.print,
                      color: AppColors.mainColor,
                    )),
              ),
              Expanded(
                child: IconButton(
                    onPressed: shareOnPressed,
                    icon: Icon(
                      Icons.share,
                      color: AppColors.mainColor,
                    )),
              ),
              ListItemText(
                text: intl.DateFormat('yyyy/MM/dd')
                    .format(DateTime.parse(data.docDate ?? '')),
                flex: 2,
                context: context,
              ),
              ListItemText(
                text: '${data.totalInvoiceAfterVat}',
                context: context,
              ),
              ListItemText(
                text: '${data.totalInvoiceVatAmount}',
                context: context,
              ),ListItemText(
                text: '${data.totalInvoice}',
                context: context,
              ),
              ListItemText(
                text: '${data.paymentType == 1 ? ' نقدي' : 'اجل '}',
                context: context,
              ),
              ListItemText(
                text: '${data.clientName}',
                flex: 2,
                context: context,
              ),

            ],
          )



      ),
    );
  }
}