import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/add_sale_order/widgets/sale_order_clientName.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/add_sale_order/widgets/sale_order_productName_search_drop_down_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/sale_order/widgets/add_sale_order/widgets/sale_order_selected_items_list.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';
import '../../cubit/sale_order_cubit.dart';


class DEditSaleOrder extends StatelessWidget {
  const DEditSaleOrder({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SaleOrderCubit, SaleOrderState>(
      builder: (context, state) {
        var cubit = SaleOrderCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(
              title: '${AppLocalizations.of(context)!.translate(keyString.edit)}',
              context: context,
              leading: IconButton(
                  onPressed: () {
                    cubit.clearAll();
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back))),
          body: Padding(
            padding: EdgeInsets.all(20.0),
            child: Row(
              children: [  Expanded(child: Column(
                children: [
                  SaleOrderSelectedItemsList(),
                  Container(
                    decoration: BoxDecoration(
                      border: Border(
                        top: BorderSide(
                          color: AppColors.mainColor,
                          width: 1.0, // Adjust the width as needed
                        ),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.mainColor,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              onPressed:  () {
                                cubit.editSaleOrder();
                              },
                              child:
                              state is CreateSaleOrderLoadingState
                                  ? CircularProgressIndicator(
                                color: AppColors.white,
                              )
                                  :
                              Icon(
                                Icons.done,
                                color: AppColors.white,
                              )),
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString.totalAmount)} : ${cubit.totalPrice == 0.0 ? '0.0' : cubit.totalPrice.toStringAsFixed(2)}',
                            style: AppStyles.bold18(context)
                                .copyWith(color: AppColors.black),
                          ),
                        ],
                      ),
                    ),
                  )
                ],
              )),

                VerticalDivider(color: AppColors.mainColor,),
                Expanded(
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                            style: AppStyles.bold18(context)
                                .copyWith(color: AppColors.black),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      SaleOrderClientName(),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Text(
                            '${AppLocalizations.of(context)!.translate(keyString.productName)}',
                            style: AppStyles.bold18(context)
                                .copyWith(color: AppColors.black),
                          )
                        ],
                      ),
                      SizedBox(
                        height: 10.h,
                      ),
                      SaleOrderProductNameSearchDropdownWidget(),


                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
      listener: (context, state) {
        if( state is UpdateSaleOrderLoadingState)
        {
          Utils.showLoadingScreen(context);
        }

        if (state is UpdateSaleOrderSuccessState) {

          // SaleOrderCubit.get(context).getSaleOrderInit();
          SaleOrderCubit.get(context).getsaleOrder();
          // SaleOrderCubit.get(context).clearAll();
          Utils.hideLoadingScreen(context);
          Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)!.translate(keyString.saved_done)}');
        } else if (state is UpdateSaleOrderErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
      },
    );
  }
}