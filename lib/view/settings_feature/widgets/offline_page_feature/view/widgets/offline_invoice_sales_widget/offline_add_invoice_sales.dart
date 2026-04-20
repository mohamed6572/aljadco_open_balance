import 'dart:io';

import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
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
import 'offline_invoice_sales_details.dart';

class AddOfflineInvoiceSales extends StatefulWidget {
  const AddOfflineInvoiceSales({super.key});

  @override
  State<AddOfflineInvoiceSales> createState() => _AddOfflineInvoiceSalesState();
}

class _AddOfflineInvoiceSalesState extends State<AddOfflineInvoiceSales> {
  String _clientSearchQuery = '';
  List<clientName_Obj> _filteredClients = [];

  @override
  void initState() {
    super.initState();
    final cubit = context.read<InvoiceCubit>();
    cubit.loadItemsFromCache();
    _filteredClients = cubit.clientsCashed;
  }

  void _filterClients(String query, List<clientName_Obj> allClients) {
    setState(() {
      _clientSearchQuery = query;
      if (query.isEmpty) {
        _filteredClients = allClients;
      } else {
        _filteredClients = allClients.where((client) =>
          (client.nameAr ?? '').toLowerCase().contains(query.toLowerCase()) ||
          (client.nameEn ?? '').toLowerCase().contains(query.toLowerCase())
        ).toList();
      }
    });
  }

  void _showClientSearchDialog(BuildContext context, InvoiceCubit cubit) async {
    showDialog(
      context: context,
      builder: (context) {
        String searchQuery = '';
        List<clientName_Obj> filtered = List.from(cubit.clientsCashed);
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              title: Text(AppLocalizations.of(context)!.translate(keyString.clientName)),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    autofocus: true,
                    decoration: InputDecoration(
                      hintText: AppLocalizations.of(context)!.translate(keyString.search),
                      prefixIcon: Icon(Icons.search),
                    ),
                    onChanged: (query) {
                      setState(() {
                        searchQuery = query;
                        filtered = cubit.clientsCashed.where((client) =>
                          (client.nameAr ?? '').toLowerCase().contains(query.toLowerCase()) ||
                          (client.nameEn ?? '').toLowerCase().contains(query.toLowerCase())
                        ).toList();
                      });
                    },
                  ),
                  SizedBox(height: 10),
                  Container(
                    height: 200,
                    width: double.maxFinite,
                    child: filtered.isEmpty
                        ? Center(child: Text(AppLocalizations.of(context)!.translate(keyString.no_results)))
                        : ListView.builder(
                            itemCount: filtered.length,
                            itemBuilder: (context, index) {
                              final client = filtered[index];
                              return ListTile(
                                title: Text(client.nameAr ?? ''),
                                subtitle: client.nameEn != null ? Text(client.nameEn!) : null,
                                onTap: () {
                                  setState(() {
                                    cubit.selectedClient = client;
                                  });
                                  Navigator.of(context).pop();
                                  this.setState(() {}); // update main widget
                                },
                              );
                            },
                          ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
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

              actions:[ IconButton(onPressed: ()async{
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
          body: Column(
            children:  [
              Padding(
                padding: EdgeInsets.all(10.0.sp),
                child: TextField(
                  controller: cubit.offlineListNameController,
                  decoration: InputDecoration(
                    hintText:
                    '${AppLocalizations.of(context)!.translate(keyString.name)}',
                    contentPadding: EdgeInsets.symmetric(
                        vertical: 10.0.h, horizontal: 10.0.w),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () => _showClientSearchDialog(context, cubit),
                      child: AbsorbPointer(
                        child: TextField(
                          readOnly: true,
                          decoration: InputDecoration(
                            hintText: '${AppLocalizations.of(context)!.translate(keyString.clientName)}',
                            prefixIcon: Icon(Icons.person),
                          ),
                          controller: TextEditingController(
                            text: cubit.selectedClient?.nameAr ?? '',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: EdgeInsets.all(10.0.sp),
                child: TextField(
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
              ),
              MItemUnitList(),
              Expanded(child: ItemsList()),
            ],
          ),
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  //    increamentButton(cubit),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 8.0.h),
                    child: Text(
                        '${AppLocalizations.of(context)!.translate(keyString.totalAmount)}: ${cubit.totalPrice.toStringAsFixed(2)} ${AppLocalizations.of(context)!.translate(keyString.ryial)}'),
                  ),
                  // decreamentButton(cubit),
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
                  text: '${AppLocalizations.of(context)!.translate(keyString.next)}',
                  onTap: () {
                    Utils.navigateTo(context, OfflineInvoiceSalesDetails());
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
