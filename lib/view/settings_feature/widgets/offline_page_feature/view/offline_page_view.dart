import 'dart:io';

import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/offline_page_feature/view/widgets/offline_invoice_sales_widget/offline_add_invoice_sales.dart';
import 'package:aljadco_open_balance/view/settings_feature/widgets/offline_page_feature/view/widgets/offline_invoice_sales_widget/offline_invoice_sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/network/local/casheHelper.dart';
import '../../../../../core/network/local/connectivty_service.dart';
import '../../../../base_url_feature/base_url_feature.dart';
import '../../../../home_feture/dashboard_layout.dart';
import '../../../../home_feture/home_view.dart';
import '../../../../login_feture/login_form.dart';
import '../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/items_list.dart';
import '../../../../sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_item_unit_list.dart';

class OfflinePage extends StatefulWidget {
  const OfflinePage({super.key});

  @override
  State<OfflinePage> createState() => _OfflinePageState();
}

class _OfflinePageState extends State<OfflinePage> {
  @override
  void initState() {
    super.initState();

    final cubit = context.read<InvoiceCubit>();


      cubit.loadItemsFromCache();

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
      appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.offline_mode), context: context,

      leading: IconButton(onPressed: ()async{
        bool isOnline = await ConnectivityService().checkNow();
        var userData = await AuthLocalDataSource.getUser(boxName: 'user');


        if (isOnline) {
          Utils.snackBarSuccess(context, message: 'Online');
          InvoiceCubit.get(context).noConnection=false;
          Utils.navigateToAndFinish(context,
              Utils.base_url== '' ? BaseUrlFeature() : userData!=null ?
        (Platform.isWindows||Platform.isMacOS)?
        DashboardLayout():
        HomeView():LoginForm()
          );
        } else {
          Utils.snackBarFailed(context, message: 'Check Your Connection');

        }
      }, icon: Icon(Icons.wifi_protected_setup))
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children:  [

          Image.asset('assets/icon/logo.png',height: 150,),
            SizedBox(height: 20,),
            Expanded(
              child: GridView.count(
                childAspectRatio: 2.3/1,
                crossAxisCount: 2
                ,children: [
                ItemsWidget(AppLocalizations.of(context)!.translate(keyString.sales_invoice),OfflineInvoiceSales()),

              ],),
            )


          ],
        ),
      ),

    );
  },
);
  }
  Widget ItemsWidget(text,widget){
    return InkWell(
      onTap: (){
        Utils.navigateTo(context, widget);
      },
      child: Container(
        padding: EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: AppColors.lightGrey.withValues(alpha: 0.4),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.selectedColor)
        ),
        child:
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 10,
              height: 10,
              
              decoration: BoxDecoration(
                color: AppColors.mainColor,
                shape: BoxShape.circle
              ),
            ),
            SizedBox(width: 10,),
            Expanded(child: Text(text,style: AppStyles.bold20(context).copyWith(color: AppColors.black),textAlign: TextAlign.center,)),
          ],
        ),
      ),
    );
  }
}
