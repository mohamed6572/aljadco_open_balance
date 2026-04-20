import 'dart:io';

import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/const/colors.dart';
import '../../../../../../../core/const/styles.dart';
import '../../../../../../../core/network/local/casheHelper.dart';
import '../../../../../../../core/network/local/connectivty_service.dart';
import '../../../../../../../core/widgets/custom_button.dart';
import '../../../../../../base_url_feature/base_url_feature.dart';
import '../../../../../../home_feture/dashboard_layout.dart';
import '../../../../../../home_feture/home_view.dart';
import '../../../../../../login_feture/login_form.dart';
import '../../../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/items_list.dart';
import '../../../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_item_unit_list.dart';

class OfflineInvoiceSalesDetails extends StatefulWidget {
  const OfflineInvoiceSalesDetails({super.key});

  @override
  State<OfflineInvoiceSalesDetails> createState() => _OfflineInvoiceSalesDetailsState();
}

class _OfflineInvoiceSalesDetailsState extends State<OfflineInvoiceSalesDetails> {
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
       if(state is SaveOfflineInvoicesSuccessState){
         Utils.hideLoadingScreen(context);
         Utils.snackBarSuccess(context, message: 'Saved');

         InvoiceCubit.get(context).offlineListNameController.clear();
         InvoiceCubit.get(context). D_clearSelectedItems();
         InvoiceCubit.get(context). getOfflineInvoices();
         Navigator.pop(context);
         Navigator.pop(context);

       }
       if(state is SaveOfflineInvoicesErrorState){
         Utils.hideLoadingScreen(context);
         Utils.snackBarFailed(context, message: state.error);
       }
       if(state is SaveOfflineInvoicesLoadingState)
         Utils.showLoadingScreen(context);
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.invoice_details), context: context,

          ),
          body:ListView.builder(itemBuilder: (context,index){
          var  item = cubit.dSelectedItems[index];
            return Container(
              padding: EdgeInsets.all(10),
              margin: EdgeInsets.all(5),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.mainColor)
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        height: 10,
                        width: 10,
                        decoration: BoxDecoration(
                            color: AppColors.selectedColor,
                            shape: BoxShape.circle
                        ),
                      ),
                      SizedBox(width: 10,),
                      Text(item.product.nameAr??'',style: AppStyles.bold20(context).copyWith(color: AppColors.black),),
                      Spacer(),
                      IconButton(onPressed: (){
cubit.D_removeItemFromList(index);
                      },icon: Icon(Icons.delete,color: AppColors.error,),)
                    ],
                  ),
                  Row(
                    children: [
                      Text(
                        '${AppLocalizations.of(context)!.translate(keyString
                            .quantity)}: ',
                        style: AppStyles.regular14(context)
                            .copyWith(color: AppColors.black),
                      ),
                      if(item.isGift==true)
                        Text('${item.quantity}',style: AppStyles.bold20(context).copyWith(color: AppColors.mainColor),),
                      if(item.isGift==false)
                        Container(
                          width: 60,
                          child: TextField(
                            controller: TextEditingController(
                              text: item.quantity.toStringAsFixed(1),
                            ),
                            keyboardType:
                            TextInputType.numberWithOptions(decimal: true),
                            onSubmitted: (value) {
                              final newQuntity = double.tryParse(value);
                              if (newQuntity != null) {
                                cubit.D_updateItemQuantity(index, newQuntity);
                              } else {
                                // Optional: Show error message for invalid input
                                // ScaffoldMessenger.of(context).showSnackBar(
                                //   SnackBar(content: Text(AppLocalizations.of(context)!.translate(keyString.invalid_price))),
                                // );
                              }
                            },
                          ),
                        ),
                      Spacer(),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 12.0),
                        child: Text('${item.pricePerPiece} * ${item.quantity} = ${item.totalAfterVat}  '+(AppLocalizations.of(context)!.locale==Locale('en')?'Sar':'ريال'),style: AppStyles.bold20(context).copyWith(color: AppColors.black),),
                      ),
                    ],
                  ),


                ],
              ),
            );
          },itemCount: cubit.dSelectedItems.length,),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [

                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0.h),
                    child: Text(
                        '${AppLocalizations.of(context)!.translate(keyString.totalAmount)}: ${cubit.totalPrice.toStringAsFixed(2)} ${AppLocalizations.of(context)!.translate(keyString.ryial)}'),
                  ),
                ],
              ),

              Center(
                child: Text(Utils.versionApp,style: AppStyles.bold18(context).copyWith(
                    color: AppColors.mainColor
                ),),
              ),
              SizedBox(
                height: 10.h,
              ),
              Padding(
                padding: const EdgeInsets.only(
                    bottom: 10.0, left: 10.0, right: 10.0),
                child: CustomButton(
                  height: 50,
                  text: '${AppLocalizations.of(context)!.translate(keyString.save)}',
                  onTap: () {
                    cubit.saveOfflineInvoice();
                    //  Utils.navigateTo(context, AddInvoiceDetails());
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
