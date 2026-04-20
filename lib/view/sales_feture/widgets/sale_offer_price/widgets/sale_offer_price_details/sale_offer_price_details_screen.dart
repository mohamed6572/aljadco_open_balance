import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/d_invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/m_invoice_sales_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/desktop/widgets/d_sale_offer_price_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/desktop/widgets/m_sale_offer_price_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales_details/widgets/invoice_sales_details_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';
import '../../models/sale_offer_price_model.dart';

class SaleOfferPirceDetailsScreen extends StatelessWidget {
  const SaleOfferPirceDetailsScreen({Key? key, required this.dataList})
      : super(key: key);
  final SaleOfferPriceList dataList;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.invoice_details)}', context: context),
          body: Column(
            children: [
              Expanded(
                child: AdaptiveLayout(
                    mobileLayout: (context) => MSaleOfferPriceDetails(dataList:dataList),
                    tabletLayout: (context) => MSaleOfferPriceDetails(dataList:dataList),
                    desktopLayout: (context) => DSaleOfferPriceDetails(dataList:dataList)),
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
                child: InvoiceTextWidget(
                  rightText: '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} :  ',
                  righttStyle: AppStyles.bold20(context)
                      .copyWith(color: AppColors.black),
                  leftStyle: AppStyles.bold24(context)
                      .copyWith(color: AppColors.mainColor),
                  leftText: '${dataList.totalInvoiceAfterVat}',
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
