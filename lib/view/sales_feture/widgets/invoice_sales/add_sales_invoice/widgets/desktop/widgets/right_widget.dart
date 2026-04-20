import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/d_selected_items.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/selected_items_list.dart';
import 'package:flutter/material.dart';

import '../../botom_widget.dart';

class RightWidget extends StatelessWidget {
  const RightWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return   Expanded(flex: 3,
      child: Column(
        children: [
          DSelectedItemsList(),
          BotomWidget()
        ],
      ),
    );
  }
}
