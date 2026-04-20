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
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import '../invoice_sales_widget.dart';

class DesktopInvoiceWidget extends StatelessWidget {
  DesktopInvoiceWidget({Key? key, required this.scrollHelper})
      : super(key: key);
  InfiniteScrollHelper scrollHelper;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        List<Trx> invoiceDataList = [];
        invoiceDataList = cubit.searchedInvoiceList?.isEmpty ?? true
            ? cubit.trxList!
            : cubit.searchedInvoiceList!;
        return cubit.isTable == false && cubit.isGride == false
            ? InvoiceSalesList(scrollHelper: scrollHelper)
            : cubit.isTable == false && cubit.isGride == true
                ? InvoiceSalesGride(scrollHelper: scrollHelper)
                : cubit.isTable == true && cubit.isGride == false
                    ? InvoiceSalesTable(invoiceDataList: invoiceDataList,scrollHelper: scrollHelper)
                    : Container();
      },
      listener: (context, state) {},
    );
  }


}
