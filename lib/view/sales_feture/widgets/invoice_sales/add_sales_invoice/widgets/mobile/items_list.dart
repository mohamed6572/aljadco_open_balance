import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/d_product_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_product_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ItemsList extends StatelessWidget {
  const ItemsList({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Padding(
          padding: EdgeInsets.all(5.0.sp),
          child: cubit.allItemsByGroupsList ==null ?
              Center(child: CircularProgressIndicator(),)
              : Column(
            children: [

              10.verticalSpace,

              if (state is GetAllItemsByGroupSuccessState ||
                  cubit.productSearchResultsLocal.isEmpty||cubit.allItemsByGroupsList != null && cubit.searchProductController.text.isEmpty)
                MProductList(items: cubit.allItemsByGroupsList!,searchItems: [],),
              if (state is SearchProductSuccessState &&
                  cubit.searchProductController.text.isNotEmpty)
                MProductList(searchItems: cubit.productSearchResultsLocal,items: [],),




            ],
          ),
        );
      },
    );
  }
}
