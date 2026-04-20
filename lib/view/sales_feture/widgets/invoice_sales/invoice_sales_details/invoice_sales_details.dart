import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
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

              Divider(
                color: AppColors.mainColor,
              ),
              SizedBox(
                height: 10.h,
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
