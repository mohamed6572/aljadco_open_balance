import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/clientName_search_drop_down_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/sale_offer_saerch_by_name_ar_drop.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../../core/local_service/local_service.dart';
import '../../mobile/m_product_list.dart';
import 'd_product_list.dart';

class MidleWidget extends StatelessWidget {
   MidleWidget({Key? key}) : super(key: key);


  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Expanded(
          flex: 2,
          child: Container(
            decoration: BoxDecoration(
              border: Border(
                right: BorderSide(color: AppColors.mainColor, width: 2),
                left: BorderSide(color: AppColors.mainColor, width: 2),
              ),
            ),
            child: Padding(
              padding: EdgeInsets.all(5.0.sp),
              child: Directionality(
                textDirection: TextDirection.rtl,
                child: Column(
                  children: [
                    // Client Dropdown
                    Directionality(
                        textDirection: TextDirection.ltr,
                        child: ClientNameSearchDropdownWidget()),
                    10.verticalSpace,
                    Directionality(
                        textDirection: TextDirection.ltr,
                        child: SaleOfferSearchDropdownWidget()),
                    10.verticalSpace,
                    TextField(
                      controller: cubit.searchProductController,
                      onChanged: (query) async =>
                      await cubit.searchProductLocal(query),
                      decoration: InputDecoration(
                        hintText:
                        '${AppLocalizations.of(context)!.translate(keyString.item)}',
                        contentPadding: EdgeInsets.symmetric(
                            vertical: 10.0.h, horizontal: 10.0.w),
                      ),
                    ),
                    10.verticalSpace,
                    if (state is GetAllItemsByGroupSuccessState ||
                        cubit.allItemsByGroupsList != null)
                      Expanded(
                          child:   (state is GetAllItemsByGroupSuccessState ||
                              cubit.productSearchResultsLocal.isEmpty||cubit.allItemsByGroupsList != null && cubit.searchProductController.text.isEmpty)?
                          MProductList(items: cubit.allItemsByGroupsList!,searchItems: [],):
                          (state is SearchProductSuccessState &&
                              cubit.searchProductController.text.isNotEmpty)?
                          MProductList(searchItems: cubit.productSearchResultsLocal,items: [],):Container(),),

                    // Show Spinner while searching
                    if (state is GetAllItemsByGroupLoadingState ||
                        cubit.allItemsByGroupsList == null)
                      const Center(child: CircularProgressIndicator()),


                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
