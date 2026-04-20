import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/invoice_sales.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../../core/utils/utils.dart';
import '../../../../../../core/widgets/widget.dart';
import '../../../../../home_feture/widgets/home_tab_widget.dart';
import '../../cubit/invoice_cubit.dart';
import '../add_sales_invoice.dart';

class ScreenSettingsListWidget extends StatefulWidget {
  const ScreenSettingsListWidget({super.key});

  @override
  State<ScreenSettingsListWidget> createState() =>
      _ScreenSettingsListWidgetState();
}

class _ScreenSettingsListWidgetState extends State<ScreenSettingsListWidget> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    BlocProvider.of<InvoiceCubit>(context).getInvoiceInit(context);
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(listener: (context, state) {
      if (state is GetInvoiceInitLoadingState) {
        Utils.showLoadingScreen(context);
      }
      if (state is GetInvoiceInitSuccessState) {
        Utils.hideLoadingScreen(context);
      }
      if (state is GetInvoiceInitErrorState) {
        Utils.hideLoadingScreen(context);
        Utils.snackBarFailed(context, message: state.error);
      }
      if (state is CreateInvoiceSuccessState) {
        print('add  Print Invoice ${state.invoiceId}');
      }
      if(state is GetInvoiceSerialLoadingState){
        Utils.showLoadingScreen(context);
      }
      if(state is GetInvoiceSerialErrorState){
        Utils.hideLoadingScreen(context);
        Utils.snackBarFailed(context, message: state.error);
      }
      if(state is GetInvoiceSerialSuccessState){
        Utils.hideLoadingScreen(context);
        Utils.navigateTo(context, InvoiceSales(screenSettingId:InvoiceCubit.get(context).selectedScreenSetting?.id ));

      }
    }, builder: (context, state) {
      var cubit = InvoiceCubit.get(context);
      return state is GetInvoiceInitLoadingState? Scaffold(
        appBar:Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.invoices)}', context: context),

        body: Center(
          child: CircularProgressIndicator(),
        ),
      ):


        cubit.invoiceInit?.obj?.screenSettings == null ||
          cubit.invoiceInit!.obj!.screenSettings!.isEmpty ? InvoiceSales() :Scaffold(
        appBar:Utils.appBar(title: '${AppLocalizations.of(context)!.translate(keyString.invoices)}', context: context),
        body:Padding(
            padding: EdgeInsets.all(20.0),
            child:  CustomScrollView(
              slivers: [
                SliverGrid.builder(
                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount:
                  crossAxisCount( context),
                  crossAxisSpacing:10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 2 / 1.85,),
                 itemCount: cubit.invoiceInit?.obj?.screenSettings?.length ?? 0,
                  itemBuilder: (context,index){
                    var screen= cubit.invoiceInit?.obj?.screenSettings?[index];
                    return IntrinsicHeight(
                      child: HomeTabWidget(
                        iconSize: 45,
                        text: "${screen?.nameAr}",
                        imageUrl: imagesShoping[index % imagesShoping.length],
                        onTap: () {
                          cubit.selectScreenSetting(screen!);
                        },
                      ),
                    );
                  },
                )
              ],
            )
        ),
        // ListView.separated(
        //     itemBuilder: (context, index) {
        //       var screen= cubit.invoiceInit?.obj?.screenSettings?[index];
        //       return InkWell(
        //         onTap: (){
        //          cubit.selectScreenSetting(screen!);
        //
        //         },
        //         child: Padding(
        //           padding: const EdgeInsets.all(20.0),
        //           child: Text("- ${screen?.nameAr}",style: AppStyles.bold20(context).copyWith(color: AppColors.black),),
        //         ),
        //       );
        //     },
        //     separatorBuilder: (context, index) {
        //       return Divider();
        //     },
        //     itemCount: cubit.invoiceInit?.obj?.screenSettings?.length ?? 0),
      );
    });
  }
  List<String> imagesShoping = [
    'https://cdn-icons-png.flaticon.com/512/3081/3081648.png', // أيقونة تسوق/مبيعات
    'https://cdn-icons-png.flaticon.com/512/1170/1170678.png', // سلة مشتريات
    'https://cdn-icons-png.flaticon.com/512/942/942748.png',   // واجهة متجر
    'https://cdn-icons-png.flaticon.com/512/3502/3502183.png', // مرتجعات/طلبات
    'https://cdn-icons-png.flaticon.com/512/2331/2331970.png', // كاونتر بيع
    'https://cdn-icons-png.flaticon.com/512/1052/1052857.png', // فواتير
  ];
}
