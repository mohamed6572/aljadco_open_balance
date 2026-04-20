import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/invoice_return_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';


class InvoiceReturnWidget extends StatelessWidget {
  const InvoiceReturnWidget({Key? key, required this.data, this.shareOnPressed, this.printOnPressed}) : super(key: key);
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
        //padding: EdgeInsets.all(16.0),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Text(
            //   '${cubit.branchModel?.obj?[cubit.selectedBranchIndex ?? 0].nameAr}',
            //   style: TextStyle(fontSize: 16.0),
            // ),
            Container(
              padding: EdgeInsets.symmetric(vertical: 6,horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.only(topLeft: Radius.circular(10),topRight: Radius.circular(10),),
              ),
              child: Text('#${data.docNo}',
                  style: AppStyles.bold20(context)
                      .copyWith(color: AppColors.white)),
            ),
            Padding(
              padding: EdgeInsets.only(bottom: 8.0,left: 16.0,right: 16.0,top: 5),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  InvoiceTextWidget(
                    leftText: '${data.clientName}',
                    leftStyle: AppStyles.bold20(context)
                        .copyWith(color: AppColors.mainColor),
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.clientName)} : ',
                  ),
                  InvoiceTextWidget(
                    rightText:
                    '${data.paymentType == 1 ? ' نقدي' : 'اجل '}',
                    righttStyle :  AppStyles.regular20(context)
                        .copyWith(color: AppColors.black),
                    leftStyle: AppStyles.regular20(context).copyWith(color: Colors.black54),
                    leftText: '${AppLocalizations.of(context)!.translate(keyString.paymentType)} :',
                  ),
                             InvoiceTextWidget(
                    leftText:
                    '${data.totalInvoice}',
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.TotalBeforeTax)} : ',
                  ),
                  InvoiceTextWidget(
                    leftText:
                    '${data.totalInvoiceVatAmount}',
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.Tax)} : ',
                  ),
                  InvoiceTextWidget(
                    leftText:
                    '${data.totalInvoiceAfterVat}',
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.totalAfterTax)} : ',
                  ),
                  InvoiceTextWidget(
                    leftText: DateFormat('yyyy/MM/dd').format(
                        DateTime.parse(
                            data.docDate ??
                                '')),
                    rightText: '${AppLocalizations.of(context)!.translate(keyString.transaction_date)} : ',
                  ),
                ],
              ),
            ),
            Divider(
              color: AppColors.mainColor,
              height: 0,
            ),
            Padding(
              padding: const EdgeInsets.only(right: 16.0,left: 16),
              child: Row(
                mainAxisAlignment:MainAxisAlignment.spaceEvenly ,
                crossAxisAlignment: CrossAxisAlignment .center,

                children: [
                  IconButton(onPressed: printOnPressed, icon: Icon(Icons.print,color: AppColors.mainColor,)),
                  SizedBox(
                    height: 60,
                    child: VerticalDivider(

                      color: AppColors.mainColor,

                    ),
                  ),
                  IconButton(onPressed: shareOnPressed, icon: Icon(Icons.share,color: AppColors.mainColor,)),


                ],
              ),
            ),
            // Row(
            //   children: [
            //     IconButton(onPressed: printOnPressed, icon: Icon(Icons.print,color: AppColors.mainColor,)),
            //     IconButton(onPressed: shareOnPressed, icon: Icon(Icons.share,color: AppColors.mainColor,)),
            //   ],
            // )
          ],
        ),
      ),
    );
  }
}
