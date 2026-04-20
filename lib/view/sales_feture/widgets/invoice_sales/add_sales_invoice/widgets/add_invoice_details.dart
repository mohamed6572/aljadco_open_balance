import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/home_feture/home_view.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/botom_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/d_selected_items.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/selected_items_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../core/local_service/key_string.dart';
import '../../../../../../core/local_service/local_service.dart';

class AddInvoiceDetails extends StatefulWidget {
  const AddInvoiceDetails({Key? key}) : super(key: key);

  @override
  State<AddInvoiceDetails> createState() => _AddInvoiceDetailsState();
}

class _AddInvoiceDetailsState extends State<AddInvoiceDetails> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    InvoiceCubit.get(context).getProductQuntity();
  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
            appBar: Utils.appBar(
                leading: IconButton(
                    icon:Icon(Icons.arrow_back,color: AppColors.white,),
                  onPressed:(){
                    Navigator.pop(context);
                  }
                ),
                actions: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 15.0),
                    child: Text(Utils.versionApp,style: AppStyles.bold18(context).copyWith(
                        color: AppColors.mainColor
                    ),),
                  ),
                ],
                title: '${AppLocalizations.of(context)!.translate(keyString.invoice_details)}', context: context),
            body:  Column(
              children: [
                ListTile(
                  title: Text('${AppLocalizations.of(context)!.translate(keyString.item_count)}'),
                 // trailing: Text('${cubit.selectedItems.length}'),
                  trailing: Text('${cubit.dSelectedItems.length}'),
                ),

                SelectedItemsList(),
                // DSelectedItemsList()
              ],
            ),
            bottomNavigationBar: BotomWidget());
      },
      listener: (context, state) {
        var cubit = InvoiceCubit.get(context);
       // if(state is CreateInvoiceSuccessState){
       //    print('state is $state');
       //    print('state is ${state is CreateInvoiceSuccessState}');
       //    print('state is ${IfInvoideApproved}');
       //    print('state is ${state.invoiceId}');
       //  }
        if(state is GetProductQuntityErrorState){
          Utils.snackBarFailed(context, message: state.message);
        }
        if(state is PrintSuccessState){
          Utils.hideLoadingScreen(context);
        }
        if(state is PrintErrorState){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if (state is CreateInvoiceSuccessState) {



          print(' ==============done=====================');
          print(' m Print Invoice ${state.invoiceId}');
          print('  ${cubit.invoiceInit?.obj?.printInvAuto==true}');
          print(' ==============done=====================');
          cubit.offlineMode=false;
          cubit.deleteOfflineInvoice( cubit.offlineindex);
          print(' ==============done=====================');
          print(' offline lenth ${cubit.offlineList.length}');
          print(' ==============done=====================');

            Utils.hideLoadingScreen(context);

            if(
           // IfInvoideApproved==true
            cubit.invoiceInit?.obj?.printInvAuto==true
                &&state.invoiceId != 'تحت الاعتماد') {
              Utils.snackBarSuccess(context,
                  message: '${AppLocalizations.of(context)!.translate(
                      keyString.invoice_added_successfully)}');


              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return Center(
                    child: Column(
                     mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                            width: 127,
                              child: Center(
                                child:

                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                                  children: [
                                    GestureDetector(
                                        onTap: () async {
                                          print('Print Invoice ${state.invoiceId}');

                                          Utils.printLayout(
                                              context,
                                              await cubit.printInvoice(
                                                  context: context,
                                                  printType: 1,
                                                  id: num.parse(state.invoiceId)));
                                          BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                        },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 10,),
                                          Icon(
                                            Icons.print,
                                            color: AppColors.mainColor,
                                          ),
                                          Text('A4',style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.mainColor,
                                              fontWeight: FontWeight.bold
                                          ),)
                                        ],
                                      ),),
                                    GestureDetector(
                                        onTap: () async {
                                          print('Print Invoice ${state.invoiceId}');

                                          Utils.printLayout(
                                              context,
                                              await cubit.printInvoice(
                                                  context: context,
                                                  printType: 2,
                                                  id: num.parse(state.invoiceId)));
                                          BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                        },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 10,),
                                          Icon(
                                            Icons.print,
                                            color: AppColors.mainColor,
                                          ),
                                          Text('Ibson',style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.mainColor,
                                              fontWeight: FontWeight.bold
                                          ),)
                                        ],
                                      ),),
                                    GestureDetector(
                                        onTap: () async {
                                          print('Print Invoice ${state.invoiceId}');

                                          Utils.printLayout(
                                              context,
                                              await cubit.printInvoice(
                                                  context: context,
                                                  printType: 3,
                                                  id: num.parse(state.invoiceId)));
                                          BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                        },
                                      child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          SizedBox(height: 10,),
                                          Icon(
                                            Icons.print,
                                            color: AppColors.mainColor,
                                          ),
                                          Text('Small',style: TextStyle(
                                              fontSize: 12,
                                              color: AppColors.mainColor,
                                              fontWeight: FontWeight.bold
                                          ),)
                                        ],
                                      ),),
                                  ],
                                )
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: context
                                        .read<LocaleCubit>()
                                        .state ==
                                        Locale('en')
                                        ? Radius.circular(10)
                                        : Radius.circular(0),
                                    topRight: context
                                        .read<LocaleCubit>()
                                        .state ==
                                        Locale('en')
                                        ? Radius.circular(0)
                                        : Radius.circular(10),
                                  ),
                                  color: Colors.white),
                              padding: EdgeInsets.all(10),
                            ),
                            Container(
                              width: 2,
                              height: 68,
                              child: Container(
                                width: 1,
                                color: AppColors.mainColor,
                              ),
                            ),

                            Container(
                              width: 70,
                              child: Center(
                                child: IconButton(
                                    onPressed: () async {
                                      await sharePdf(
                                          context,
                                          await cubit.printInvoice(
                                              context: context,
                                              id: num.parse(state.invoiceId)));
                                      BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                    },
                                    icon: Icon(
                                      Icons.share,
                                      color: AppColors.mainColor,
                                    )),
                              ),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                    topLeft: context
                                        .read<LocaleCubit>()
                                        .state ==
                                        Locale('en')
                                        ? Radius.circular(0)
                                        : Radius.circular(10),
                                    topRight: context
                                        .read<LocaleCubit>()
                                        .state ==
                                        Locale('en')
                                        ? Radius.circular(10)
                                        : Radius.circular(0),
                                  ),
                                  color: Colors.white),
                              padding: EdgeInsets.all(10),
                            ),
                          ],
                        ),
                        SizedBox(
                          width: 150,
                          child: Divider(
                            height: 0,
                            thickness: 2,
                            color: AppColors.mainColor,
                          ),
                        ),
                        Container(
                          padding: EdgeInsets.only(bottom: 10, top: 10),
                          width: 200,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.only(
                                  bottomLeft: Radius.circular(10),
                                  bottomRight: Radius.circular(10)),
                              color: Colors.white),
                          child: Center(
                            child: ElevatedButton(
                              onPressed: () {
                                cubit.getInvoices(
                                  branchID: BrId ?? 1,
                                    screenSetingId: cubit.selectedScreenSetting?.id
                                );
                                cubit.D_clearSelectedItems();
                                //BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
                                Utils.navigateTo(context, HomeView());
                              },
                              child: Text(
                                '${AppLocalizations.of(context)!.translate(
                                    keyString.close)}',
                                style: AppStyles.bold16(context)
                                    .copyWith(color: AppColors.white),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              );
            }

             if(
             //IfInvoideApproved==true
             cubit.invoiceInit?.obj?.printInvAuto==true
                 &&state.invoiceId == 'تحت الاعتماد'){

              Utils.snackBarSuccess(context, message: '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully_to_waiting)}');
              cubit.D_clearSelectedItems();
              BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
            }
             if(
             //IfInvoideApproved==false
             cubit.invoiceInit?.obj?.printInvAuto==false
             ) {
               Utils.snackBarSuccess(context,
                   message: '${AppLocalizations.of(context)!.translate(
                       keyString.invoice_added_successfully)}');
               cubit.D_clearSelectedItems();
               BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
             }


        }

        if(state is CreateInvoiceErrorState){
          Utils.hideLoadingScreen(context);
          BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
          Utils.snackBarFailed(context, message: state.error);
        }
      },
    );
  }
}
