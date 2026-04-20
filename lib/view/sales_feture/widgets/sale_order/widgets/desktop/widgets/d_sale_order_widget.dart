import 'package:aljadco_open_balance/core/widgets/widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/sale_order_details/sale_order_details_screen.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../cubit/sale_order_cubit.dart';
import '../../../models/sale_order_model.dart';


class DSaleOrderWidget extends StatelessWidget {
  DSaleOrderWidget(
      {Key? key, required this.dataList,})
      : super(key: key);
  final SaleOrderList dataList;


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      listener: (context, state) {

      },
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        return Container(
          margin: EdgeInsets.all(8.0),
          padding: EdgeInsets.all(16.0),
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
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,

            children: [  IconButton(

                onPressed: () {
                  Utils.navigateTo(
                      context,
                      SaleOrderDetailsScreen(
                        dataList: dataList,
                      ));
                },
                icon: Icon(Icons.remove_red_eye)),

              ListItemText(
                text: intl.DateFormat('yyyy/MM/dd')
                    .format(DateTime.parse(dataList.docDate ?? '')),
                flex: 2,
                context: context,
              ),
              ListItemText(
                text: '${dataList.totalInvoiceAfterVat}',
                context: context,
              ),
              ListItemText(
                text: '${dataList.totalInvoiceVatAmount}',
                context: context,
              ),
              ListItemText(
                text: '${dataList.totalInvoice}',
                context: context,
              ),

              ListItemText(
                text: '${dataList.clientName}',
                flex: 2,
                context: context,
              ),
              ListItemText(
                  text: '#${dataList.id}',
                  context: context,
                  style: AppStyles.medium18(context)
                      .copyWith(color: AppColors.grey)),
            ],
          ),
        );
      },
    );
  }
}
