import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/d_invoice_sales_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/invoice_sales_gride.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/invoice_sales_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/widgets/invoice_sales_table.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/cubit/sale_offer_price_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/models/sale_offer_price_model.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/desktop/widgets/sale_offer_price_gride.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_offer_price/widgets/desktop/widgets/sale_offer_price_table.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import '../sale_offer_price_widget.dart';

class DesktopSaleOfferPriceWidget extends StatelessWidget {
  DesktopSaleOfferPriceWidget({Key? key, required this.scrollHelper})
      : super(key: key);
  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOfferPriceCubit, SaleOfferPriceState>(
      builder: (context, state) {
        var cubit = SaleOfferPriceCubit.get(context);
        List<SaleOfferPriceList> dataList = [];
        dataList = cubit.saleOfferList
           ;
        return  cubit.isTable == false && cubit.isGride == true
                ? SaleOfferPriceGride(scrollHelper: scrollHelper)
                : cubit.isTable == true && cubit.isGride == false
                    ? SaleOfferPriceTable(dataList: dataList,scrollHelper: scrollHelper)
                    : Container();
      },
      listener: (context, state) {},
    );
  }


}
