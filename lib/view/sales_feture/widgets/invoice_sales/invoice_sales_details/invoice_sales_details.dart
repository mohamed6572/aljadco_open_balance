import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/d_invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/m_invoice_sales_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/widgets/invoice_sales_details_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../core/local_service/key_string.dart';
import '../../../../../core/local_service/local_service.dart';

class InvoiceSalesDetails extends StatelessWidget {
  const InvoiceSalesDetails({Key? key, required this.invoiceDetailsData})
      : super(key: key);
  final Trx invoiceDetailsData;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.invoice_details)}', context: context),
          body: Column(
            children: [
              Expanded(
                child: AdaptiveLayout(
                    mobileLayout: (context) => MInvoiceSalesDetails(invoiceDetailsData:invoiceDetailsData),
                    tabletLayout: (context) => MInvoiceSalesDetails(invoiceDetailsData:invoiceDetailsData),
                    desktopLayout: (context) => DInvoiceSalesDetails(invoiceDetailsData:invoiceDetailsData)),
              ),
              Divider(
                color: AppColors.mainColor,
              ),
              SizedBox(
                height: 10.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: 20.0.w,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        GestureDetector(
                          onTap: () async {
                              Utils.printLayout(
                                  context,
                                  await cubit.printInvoice(
                                      context: context,
                                      printType: 1,
                                      id: invoiceDetailsData.id ?? 0));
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
                          ),),
                        GestureDetector(
                          onTap: () async {
                              Utils.printLayout(
                                  context,
                                  await cubit.printInvoice(
                                      context: context,
                                      printType: 2,
                                      id: invoiceDetailsData.id ?? 0));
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
                          ),),
                        GestureDetector(
                          onTap: () async {
                              Utils.printLayout(
                                  context,
                                  await cubit.printInvoice(
                                      context: context,
                                      printType: 3,
                                      id: invoiceDetailsData.id ?? 0));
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
                            onPressed: () async {
                              await sharePdf(
                                  context,
                                  await cubit.printInvoice(
                                      context: context,
                                      id: invoiceDetailsData.id ?? 0));
                            },
                            icon: Icon(
                              Icons.share,
                              color: AppColors.selectedColor,
                            )),
                      ],
                    ),
                    SizedBox(
                      height: 50.h,
                      child: VerticalDivider(
                        color: AppColors.mainColor,
                      ),
                    ),
                    InvoiceTextWidget(
                      leftText: '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} :  ',
                      leftStyle: AppStyles.bold20(context)
                          .copyWith(color: AppColors.black),
                      righttStyle: AppStyles.bold24(context)
                          .copyWith(color: AppColors.mainColor),
                      rightText: '${invoiceDetailsData.totalInvoiceAfterVat}',
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 10.h,
              ),
            ],
          ),
        );
      },
      listener: (context, state) {},
    );
  }
}
