import 'package:aljadco_open_balance/core/local_service/cubit/local_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/d_selected_items.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/dynamic_table.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/left_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/right_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/desktop/widgets/midle_widget.dart';

import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';

import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';
import '../../../models/items_model.dart';

class DAddSalesInvoice extends StatefulWidget {
  const DAddSalesInvoice({Key? key}) : super(key: key);

  @override
  State<DAddSalesInvoice> createState() => _DAddSalesInvoiceState();
}

class _DAddSalesInvoiceState extends State<DAddSalesInvoice> {
  @override
  void initState() {
    super.initState();
    InvoiceCubit.get(context).getAllItemsByGroup();
    InvoiceCubit.get(context).getAllProduct();
    InvoiceCubit.get(context).getCustomers();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(
            title:
                '${AppLocalizations.of(context)!.translate(keyString.add_invoice)}',
            context: context,
            leading: IconButton(
                onPressed: () {
                  cubit.D_clearSelectedItems();
                  cubit.getInvoices(
                    branchID: BrId ?? 1,
                  );
                  Navigator.pop(context);
                },
                icon: Icon(Icons.arrow_back)),

            // actions: [
            //   IconButton(
            //    // onPressed: () => _openSelectionDialog(context, cubit),
            //     onPressed: (){
            //         Utils.navigateTo(context, DSelectedItemsListDialog());
            //     },
            //     icon: Icon(Icons.insert_chart),
            //   ),
            // ],
          ),
          body: Row(
            children: [
              LeftWidget(),
              MidleWidget(),
              if(state is GetProductQuntityLoadingState)
                Expanded(child: Center(child: CircularProgressIndicator())),
              if(state is !GetProductQuntityLoadingState)
              RightWidget(),
            ],
          ),
        );
      },
      listener: (context, state) {
        if(state is CreateInvoiceSuccessState){
          print('d Print Invoice ${state.invoiceId}');
        }
        // if (state is CreateInvoiceSuccessState && IfInvoideApproved == true&&state.invoiceId != 'تحت الاعتماد') {
        //   Utils.hideLoadingScreen(context);
        //   Utils.toastSuccess(context,
        //       message: IfInvoideApproved == true
        //           ? '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully)}'
        //           : '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully_to_waiting)}');
        //   var cubit = InvoiceCubit.get(context);
        //
        //   showDialog(
        //     context: context,
        //     barrierDismissible: false,
        //     builder: (BuildContext context) {
        //       return Center(
        //         child: Column(
        //           mainAxisSize: MainAxisSize.min,
        //           children: [
        //             Row(
        //               mainAxisAlignment: MainAxisAlignment.center,
        //               children: [
        //                 Container(
        //                   width: 70,
        //                   child: Center(
        //                     child: IconButton(
        //                         onPressed: () async {
        //                           print('Print Invoice ${state.invoiceId}');
        //                           Utils.printLayout(
        //                               context,
        //                               await cubit.printInvoice(
        //                                   context: context,
        //                                   id: num.parse(state.invoiceId)));
        //                         },
        //                         icon: Icon(
        //                           Icons.print,
        //                           color: AppColors.mainColor,
        //                         )),
        //                   ),
        //                   decoration: BoxDecoration(
        //                       borderRadius: BorderRadius.only(
        //                         topLeft: context.read<LocaleCubit>().state ==
        //                                 Locale('en')
        //                             ? Radius.circular(10)
        //                             : Radius.circular(0),
        //                         topRight: context.read<LocaleCubit>().state ==
        //                                 Locale('en')
        //                             ? Radius.circular(0)
        //                             : Radius.circular(10),
        //                       ),
        //                       color: Colors.white),
        //                   padding: EdgeInsets.all(10),
        //                 ),
        //                 Container(
        //                   width: 2,
        //                   height: 68,
        //                   child: Container(
        //                     width: 1,
        //                     color: AppColors.mainColor,
        //                   ),
        //                 ),
        //                 Container(
        //                   width: 70,
        //                   child: Center(
        //                     child: IconButton(
        //                         onPressed: () async {
        //                           await sharePdf(
        //                               context,
        //                               await cubit.printInvoice(
        //                                   context: context,
        //                                   id: num.parse(state.invoiceId)));
        //                         },
        //                         icon: Icon(
        //                           Icons.share,
        //                           color: AppColors.mainColor,
        //                         )),
        //                   ),
        //                   decoration: BoxDecoration(
        //                       borderRadius: BorderRadius.only(
        //                         topLeft: context.read<LocaleCubit>().state ==
        //                                 Locale('en')
        //                             ? Radius.circular(0)
        //                             : Radius.circular(10),
        //                         topRight: context.read<LocaleCubit>().state ==
        //                                 Locale('en')
        //                             ? Radius.circular(10)
        //                             : Radius.circular(0),
        //                       ),
        //                       color: Colors.white),
        //                   padding: EdgeInsets.all(10),
        //                 ),
        //               ],
        //             ),
        //             SizedBox(
        //               width: 95,
        //               child: Divider(
        //                 height: 0,
        //                 thickness: 2,
        //                 color: AppColors.mainColor,
        //               ),
        //             ),
        //             Container(
        //               padding: EdgeInsets.only(bottom: 10, top: 10),
        //               width: 142,
        //               decoration: BoxDecoration(
        //                   borderRadius: BorderRadius.only(
        //                       bottomLeft: Radius.circular(10),
        //                       bottomRight: Radius.circular(10)),
        //                   color: Colors.white),
        //               child: Center(
        //                 child: ElevatedButton(
        //                   onPressed: () {
        //                     cubit.getInvoices(
        //                       branchID: BrId ?? 1,
        //                     );
        //                     Navigator.pop(context);
        //                   },
        //                   child: Text(
        //                     '${AppLocalizations.of(context)!.translate(keyString.close)}',
        //                     style: AppStyles.bold16(context)
        //                         .copyWith(color: AppColors.white),
        //                   ),
        //                 ),
        //               ),
        //             ),
        //           ],
        //         ),
        //       );
        //     },
        //   );
        // } else if (state is CreateInvoiceErrorState) {
        //   Utils.hideLoadingScreen(context);
        //   Utils.toastFailed(context, message: state.error);
        // }
      },
    );
  }



  void _openSelectionDialog(BuildContext context, InvoiceCubit cubit) {
    List<ItemsUnits>? itemUnits = [];

    cubit.allItemsByGroupsList!.forEach((element) {
      element.item?.forEach((e) {
        e.itemUnits?.forEach((value) {
          itemUnits.add(value);
        });
      });
    });
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.6,
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Select a Category",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Divider(),
                Expanded(
                  child: ListView.builder(
                    itemCount: itemUnits.length, // Replace with your categories
                    itemBuilder: (context, index) {
                      final category = itemUnits[index];
                      return ListTile(
                        title: Text(category.nameAr ?? ''),
                        // Replace with actual category name
                        onTap: () => _openProductSelectionDialog(
                            context, cubit, itemUnits),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _openProductSelectionDialog(
      BuildContext context, InvoiceCubit cubit, dynamic category) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
          child: Container(
            width: MediaQuery.of(context).size.width * 0.8,
            height: MediaQuery.of(context).size.height * 0.6,
            padding: EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  "Select a Product",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Divider(),
                Expanded(
                  child: ListView.builder(
                    itemCount: category.length,
                    // Replace with actual items in the category
                    itemBuilder: (context, index) {
                      final item = category[index];
                      return ListTile(
                        title: Text(item.nameAr),
                        subtitle: Text('${item.price} ريال'),
                        onTap: () {
                          cubit.selectedItemUnit = item;
                          cubit.quantityController.text = '1';
                          cubit.D_AddItemToList();
                          Navigator.pop(
                              context); // Close product selection dialog
                          Navigator.pop(
                              context); // Close category selection dialog
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
