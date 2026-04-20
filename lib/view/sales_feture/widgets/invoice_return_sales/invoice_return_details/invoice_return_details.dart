import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/desktop/d_invoice_return_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/mobile/m_invoice_return_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/tablet/t_invoice_return_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/m_invoice_sales_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return_details/widgets/invoice_return_details_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../core/local_service/key_string.dart';

class InvoiceReturnDetails extends StatelessWidget {
  const InvoiceReturnDetails({Key? key, required this.invoiceDetailsData})
      : super(key: key);
  final ReturnTrx invoiceDetailsData;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit, ReturnInvoiceState>(
      builder: (context, state) {
        var cubit = ReturnInvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(
              title: AppLocalizations.of(context)!
                  .translate(keyString.return_details),
              context: context),
          body: Column(
            children: [
              Expanded(
                child: AdaptiveLayout(
                  desktopLayout: (context) => DInvoiceReturnDetails(
                    invoiceDetailsData: invoiceDetailsData,
                  ),
                  mobileLayout: (BuildContext context) => MInvoiceReturnDetails(
                    invoiceDetailsData: invoiceDetailsData,
                  ),
                  tabletLayout: (context) => TInvoiceReturnDetails(
                    invoiceDetailsData: invoiceDetailsData,
                  ),
                ),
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
                    InvoiceTextWidget(
                      rightText:
                          '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} :  ',
                      righttStyle: AppStyles.bold20(context)
                          .copyWith(color: AppColors.black),
                      leftStyle: AppStyles.bold24(context)
                          .copyWith(color: AppColors.mainColor),
                      leftText: '${invoiceDetailsData.totalInvoiceAfterVat}',
                    ),
                    SizedBox(
                      height: 50.h,
                      child: VerticalDivider(
                        color: AppColors.mainColor,
                      ),
                    ),
                    Row(
                      children: [
                        IconButton(
                            onPressed: () async {
                              Utils.printLayout(
                                  context,
                                  await cubit.printReturnInvoice(
                                      context: context,
                                      id: invoiceDetailsData.id ?? 0));
                            },
                            icon: Icon(
                              Icons.print,
                              color: AppColors.selectedColor,
                            )),
                        IconButton(
                            onPressed: () async {
                              await sharePdf(
                                  context,
                                  await cubit.printReturnInvoice(
                                      context: context,
                                      id: invoiceDetailsData.id ?? 0));
                            },
                            icon: Icon(
                              Icons.share,
                              color: AppColors.selectedColor,
                            )),
                      ],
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
