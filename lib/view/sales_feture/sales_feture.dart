
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/repository/return_invoice_repository.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/screen_settings_list_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/sale_offer_price.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/sale_order.dart';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/widgets/home_tab_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/invoice_return.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales.dart';

import '../../core/local_service/key_string.dart';
import '../../core/widgets/widget.dart';
import '../login_feture/cubit/login_cubit.dart';

class SalesFeture extends StatelessWidget {
  const SalesFeture({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    var loginCubit = LoginCubit.get(context);
    var tabsList = [
      if((isChildScreenAllowed(loginCubit.userRoles.obj?.screens, 'sales', 'salesReturn')))
      IntrinsicHeight(
        child: HomeTabWidget(
          iconSize: 45,
          text:AppLocalizations.of(context)!.translate(keyString.sales_return),
          imageUrl: 'https://cdn-icons-png.flaticon.com/512/3502/3502183.png',
          onTap: () {
         Utils.navigateTo(context, InvoiceReturn());
          },
        ),
      ),
      if((isChildScreenAllowed(loginCubit.userRoles.obj?.screens, 'sales', 'salesInvoice')))
      IntrinsicHeight(
        child: HomeTabWidget(
          iconSize: 45,
          text: AppLocalizations.of(context)!.translate(keyString.invoices),
          imageUrl: 'https://cdn-icons-png.flaticon.com/512/1052/1052857.png',
          onTap: () {
           // Utils.navigateTo(context, InvoiceSales());
            Utils.navigateTo(context, ScreenSettingsListWidget());
          },
        ),
      ),
      if((isChildScreenAllowed(loginCubit.userRoles.obj?.screens, 'sales', 'offerPrice')))
      IntrinsicHeight(
        child: HomeTabWidget(
          iconSize: 45,
          text: AppLocalizations.of(context)!.translate(keyString.sale_price_offer),
          imageUrl: 'https://cdn-icons-png.flaticon.com/512/4256/4256900.png',
          onTap: () {
            Utils.navigateTo(context, SalePriceOffer());
          },
        ),
      ),
      if((isChildScreenAllowed(loginCubit.userRoles.obj?.screens, 'sales', 'saleOrder')))
      IntrinsicHeight(
        child: HomeTabWidget(
          iconSize: 45,
          text: AppLocalizations.of(context)!.translate(keyString.sale_order),
          imageUrl: 'https://cdn-icons-png.flaticon.com/512/3081/3081648.png',
          onTap: () {
            Utils.navigateTo(context, SaleOrder());
          },
        ),
      ),
    ];
    return
         Scaffold(
          appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.sales), context: context),
          body: Padding(
            padding: EdgeInsets.all(20.0),
            child:  CustomScrollView(
              slivers: [
                SliverGrid.count(
                  crossAxisCount:
                  crossAxisCount( context),
                  crossAxisSpacing:10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2 / 1.85,
                  children: tabsList,
                )
              ],
            )
          ),
        );

  }
}
