import 'dart:io';

import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../../../core/network/local/casheHelper.dart';
import '../../../../../../../core/network/local/connectivty_service.dart';
import '../../../../../../base_url_feature/base_url_feature.dart';
import '../../../../../../home_feture/dashboard_layout.dart';
import '../../../../../../home_feture/home_view.dart';
import '../../../../../../login_feture/login_form.dart';
import '../../../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/add_sales_invoice.dart';
import 'offline_add_invoice_sales.dart';
import 'offline_invoice_details.dart';

class OfflineInvoiceSales extends StatefulWidget {
  const OfflineInvoiceSales({super.key});

  @override
  State<OfflineInvoiceSales> createState() => _OfflineInvoiceSalesState();
}

class _OfflineInvoiceSalesState extends State<OfflineInvoiceSales> {

  @override
  void initState() {
    super.initState();

    final cubit = context.read<InvoiceCubit>();


    cubit.loadItemsFromCache();

      context.read<InvoiceCubit>().getOfflineInvoices();


  }
  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        // TODO: implement listener
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.invoice_salse_offline), context: context,

              actions: [
                IconButton(onPressed: ()async{
                  await cubit.getOfflineInvoices();
                }, icon: Icon(Icons.refresh)),

                IconButton(onPressed: ()async{
                bool isOnline = await ConnectivityService().checkNow();
                var userData = await AuthLocalDataSource.getUser(boxName: 'user');
                InvoiceCubit.get(context).noConnection=false;

                if (isOnline) {
                  Utils.snackBarSuccess(context, message: 'Online');

                  Utils.navigateToAndFinish(context,
                      Utils.base_url== '' ? BaseUrlFeature() : userData!=null ?
                      (Platform.isWindows||Platform.isMacOS)?
                      DashboardLayout():
                      HomeView():LoginForm()
                  );
                } else {
                  Utils.snackBarFailed(context, message: 'Check Your Connection');

                }
              }, icon: Icon(Icons.wifi_protected_setup))]
          ),
          floatingActionButton: Container(
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                borderRadius: BorderRadius.circular(12)
              ),
              child: IconButton(onPressed: (){
                Utils.navigateTo(context, AddOfflineInvoiceSales());
              }, icon: Icon(Icons.add,color: AppColors.white,))),
          body: Builder(
            builder: (context) {
              if (state is GetOfflineInvoicesLoadingState) {
                return Center(child: CircularProgressIndicator());
              }

              if (state is GetOfflineInvoicesSuccessState &&
                  cubit.offlineList.isEmpty) {
                return Center(child: Text('No Offline Invoices'));
              }

              return ListView.builder(
                itemCount: cubit.offlineList.length,
                itemBuilder: (context, index) {
                  final item = cubit.offlineList[index];
                  print('=================================');
                  print('${item.listName}');
                  print('=================================');
                  return InkWell(
                    onTap: (){
                      Utils.navigateTo(context, OfflineInvoiceDetails(items:item.items));
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      margin: EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: AppColors.mainColor),
                      ),
                      child: Row(
                        children: [
                          Container(
                            height: 10,
                            width: 10,
                            decoration: BoxDecoration(
                              color: AppColors.selectedColor,
                              shape: BoxShape.circle,
                            ),
                          ),
                          SizedBox(width: 10),
                          Text(
                            item.listName,
                            style: AppStyles.bold20(context).copyWith(color: AppColors.black),
                          ),
                          Spacer(),
                          IconButton(onPressed: (){
                            cubit.deleteOfflineInvoice(index);
                          }, icon: Icon(Icons.delete,color: AppColors.error,)),
                          CustomButton(
                            onTap: () {
                              cubit.offlineMode=true;
                              cubit.offlineindex=index;

                              cubit.loadOfflineInvoiceToActive(item.items);

                              // Navigate to the invoice screen
                              Utils.navigateTo(context, AddSalesInvoice());
                            },
                            width: 70,
                            height: 40,
                            text: 'submit',
                          )
                        ],
                      ),
                    ),
                  );
                },
              );
            },
          ),
        );
      },
    );
  }
}
