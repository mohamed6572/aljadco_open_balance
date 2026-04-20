import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/desktop/widgets/invoice_return_gride.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/desktop/widgets/invoice_return_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/desktop/widgets/invoice_return_list_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/desktop/widgets/invoice_return_table.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/invoice_return_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;

class DInvoiceReturn extends StatelessWidget {
  DInvoiceReturn({Key? key, required this.scrollController}) : super(key: key);
  ScrollController scrollController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit, ReturnInvoiceState>(
      builder: (context, state) {
        var cubit = ReturnInvoiceCubit.get(context);
        return cubit.isTable == false && cubit.isGride == false
            ? InvoiceReturnList(scrollController: scrollController)
            : cubit.isTable == false && cubit.isGride == true
                ? InvoiceReturnGride(scrollController: scrollController)
                : cubit.isTable == true && cubit.isGride == false
                    ? InvoiceReturnTable(data: cubit.trxReturnList??[],scrollController: scrollController)
                    : Container();
      },
      listener: (context, state) {},
    );
  }


}
