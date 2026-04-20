import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/desktop/widgets/d_sale_order_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/desktop/widgets/m_sale_order_details.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales_text.dart';

import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';
import '../../cubit/sale_order_cubit.dart';
import '../../models/sale_order_model.dart';

class SaleOrderDetailsScreen extends StatelessWidget {
  const SaleOrderDetailsScreen({Key? key, required this.dataList})
      : super(key: key);
  final SaleOrderList dataList;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.invoice_details)}', context: context),
          body: Column(
            children: [
              Expanded(
                child: AdaptiveLayout(
                    mobileLayout: (context) => MSaleOrderDetails(dataList:dataList),
                    tabletLayout: (context) => MSaleOrderDetails(dataList:dataList),
                    desktopLayout: (context) => DSaleOrderDetails(dataList:dataList)),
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
