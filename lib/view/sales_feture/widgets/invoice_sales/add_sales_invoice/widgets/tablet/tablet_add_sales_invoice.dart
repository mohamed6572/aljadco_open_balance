// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/botom_widget.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/rent_cars_selected_items_list.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:aljadco_open_balance/core/const/colors.dart';
// import 'package:aljadco_open_balance/core/const/styles.dart';
// import 'package:aljadco_open_balance/core/utils/utils.dart';
// import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/clientName_search_drop_down_widget.dart';
//
// import 'widgets/transfer_product_search_widget.dart';
//
// class AddSalesInvoice extends StatelessWidget {
//   const AddSalesInvoice({Key? key}) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocConsumer<InvoiceCubit, InvoiceState>(
//       builder: (context, state) {
//         var cubit = InvoiceCubit.get(context);
//         return Scaffold(
//           appBar: Utils.appBar(
//               title: 'اضافة فاتورة',
//               context: context,
//               leading: IconButton(
//                   onPressed: () {
//                     cubit.clearSelectedItems();
//                     Navigator.pop(context);
//                   },
//                   icon: Icon(Icons.arrow_back))),
//           body: Padding(
//             padding: EdgeInsets.all(20.0.sp),
//             child: SingleChildScrollView(
//               child: Column(
//                 children: [
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Text(
//                         'اسم العميل',
//                         style: AppStyles.bold18(context)
//                             .copyWith(color: AppColors.black),
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   ClientNameSearchDropdownWidget(),
//                   Row(
//                     mainAxisAlignment: MainAxisAlignment.end,
//                     children: [
//                       Text(
//                         'اسم الصنف',
//                         style: AppStyles.bold18(context)
//                             .copyWith(color: AppColors.black),
//                       )
//                     ],
//                   ),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   ProductNameSearchDropdownWidget(),
//                   SizedBox(
//                     height: 10.h,
//                   ),
//                   SelectedItemsList(),
//                 ],
//               ),
//             ),
//           ),
//           bottomNavigationBar: BotomWidget(),
//         );
//       },
//       listener: (context, state) {
//         if (state is CreateInvoiceSuccessState) {
//           Utils.toastSuccess(context, message: 'تم اضافة الفاتورة بنجاح');
//         } else if (state is CreateInvoiceErrorState) {
//           Utils.toastFailed(context, message: state.error);
//         }
//       },
//     );
//   }
// }
import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:aljadco_open_balance/core/const/assets.dart';
import 'package:aljadco_open_balance/core/widgets/barcode_service.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/add_invoice_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/botom_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/items_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_item_unit_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/sale_offer_saerch_by_name_ar_drop.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/selected_items_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/clientName_search_drop_down_widget.dart';

import '../../../../../../../core/local_service/cubit/local_cubit.dart';
import '../../../../../../../core/local_service/key_string.dart';
import '../../../../../../../core/local_service/local_service.dart';


class TabletAddSalesInvoice extends StatefulWidget {
  @override
  State<TabletAddSalesInvoice> createState() => _TabletAddSalesInvoiceState();
}

class _TabletAddSalesInvoiceState extends State<TabletAddSalesInvoice> {
  @override
  void initState() {
    super.initState();
    InvoiceCubit.get(context).getAllItemsByGroup();
    InvoiceCubit.get(context).getAllProduct();
    InvoiceCubit.get(context).getCustomers();}

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(

          appBar: Utils.appBar(
              title: AppLocalizations.of(context)!.translate(keyString.add_invoice),
              context: context,actions: [
              IconButton(
              onPressed: ()async {
                var BrId = await Navigator.of(context).push<String>(
                  MaterialPageRoute(
                    builder: (context) => AiBarcodeScanner(
                      onDispose: () {
                        /// This is called when the barcode scanner is disposed.
                        /// You can write your own logic here.
                        debugPrint("Barcode scanner disposed!");
                      },
                      hideGalleryButton: false,
                      controller: MobileScannerController(
                        detectionSpeed: DetectionSpeed.noDuplicates,
                      ),
                      onDetect: (BarcodeCapture capture) {
                        // Extract the first scanned barcode value
                        final String? scannedValue = capture.barcodes.first.rawValue;

                        if (scannedValue != null && scannedValue.isNotEmpty) {
                          debugPrint("QR Code scanned successfully: $scannedValue");
                          Navigator.of(context).pop(scannedValue); // Return the scanned value
                        }
                      },
                      validator: (value) {
                        // Optional: Add validation logic for the scanned value
                        if (value.barcodes.isEmpty) return false;
                        return true;
                      },
                    ),
                  ),
                );

                cubit.afterScanBarcode(BrId!);
        },
            icon: Icon(Icons.qr_code_scanner_outlined)),
        ],
              leading: IconButton(
                  onPressed: () {
                    cubit.clearSelectedItems();
                    cubit.getInvoices(
                      branchID: BrId ?? 1,
                    );
                    Navigator.pop(context);
                  },
                  icon: Icon(Icons.arrow_back))),
          body: Row(
            children: [
              Expanded(flex: 2,
                child: Container(
                  margin: EdgeInsets.all(10),
                  height: MediaQuery.of(context).size.height,
                  decoration: BoxDecoration(
                    border: Border(

                      right:context.read<LocaleCubit>().state.languageCode=='ar'?BorderSide.none: BorderSide(color: AppColors.mainColor, width: 2),
                      left:context.read<LocaleCubit>().state.languageCode=='ar'?BorderSide(color: AppColors.mainColor, width: 2):BorderSide.none,

                    ),
                  ),
                  child:  Column(
                    children: [
                      Expanded(child: SelectedItemsList()),
                      BotomWidget()
                    ],
                  ),



                            ),
              ),

              Expanded(
                flex: 2,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: SizedBox(height: 20,),
                    ),
                    // Client Dropdown
                    SliverToBoxAdapter(
                      child: ClientNameSearchDropdownWidget(),
                    ),
                    SliverToBoxAdapter(
                      child: SaleOfferSearchDropdownWidget(),
                    ),
                    //if(userData?.allowToGiveDiscount==true)
                    if(cubit. invoiceInit?.obj?.allowToGiveDiscount==true)
                    SliverToBoxAdapter(
                      child: ListTile(
                        leading: Icon(
                          Icons.warning_amber_outlined,
                          color: AppColors.mainColor,
                        ),
                        title: Text(
                          '${AppLocalizations.of(context)!.translate(keyString.please_enter_the_discount_before_add_the_item)}',
                          style: AppStyles.bold18(context)
                              .copyWith(color: AppColors.mainColor),
                        ),
                      ),
                    ),
                  //  if(userData?.allowToGiveDiscount==true)
                    if( cubit.invoiceInit?.obj?.allowToGiveDiscount==true)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: TextField(
                          controller: cubit.discountController,
                          keyboardType: TextInputType.number,
                          onChanged: (value) => cubit.onDiscountChanged(value),
                          decoration: InputDecoration(
                            hintText: '${AppLocalizations.of(context)!.translate(keyString.discount)}',

                          ),
                        ),
                      ),

                    ),

                    // Product Search TextField
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.all(10.0.sp),
                        child: TextField(
                          controller: cubit.searchProductController,
                          onChanged: (query) async =>
                          await cubit.searchProductLocal(query),
                          decoration: InputDecoration(
                            hintText: '${AppLocalizations.of(context)!.translate(keyString.item)}',
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 10.0.h, horizontal: 10.0.w),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: MItemUnitList(),
                    ),
                    SliverFillRemaining(
                      child: ItemsList(),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 8.0.h),
                        child:
                        Text('${AppLocalizations.of(context)!.translate(keyString.totalAmount)}: ${cubit.totalPrice.toStringAsFixed(2)} ريال'),
                      ),
                    ),
                    // if (state is SearchProductSuccessState &&
                    //     cubit.searchProductController.text.isNotEmpty)
                    //   ProductList(products: cubit.productSearchResults!),
                    // if (state is GetAllProductSuccessState ||
                    //     cubit.searchProductController.text.isEmpty)
                    //   ProductList(products: cubit.allProducts!),
                    //
                    // // Show Spinner while searching
                    // if (state is GetAllProductLoadingState ||
                    //     state is SearchProductLoadingState)
                    //   const Center(child: CircularProgressIndicator()),

                    // Total price display

                  ],
                ),
              ),
              // Expanded(
              //   flex: 2,
              //   child: Padding(
              //     padding: EdgeInsets.all(10.0.sp),
              //     child: Directionality(
              //       textDirection: TextDirection.rtl,
              //       child: Column(
              //         children: [
              //           // Client Dropdown
              //           Directionality(
              //               textDirection: TextDirection.ltr,
              //               child: ClientNameSearchDropdownWidget()),
              //
              //           ListTile(
              //             leading: Icon(
              //               Icons.warning_amber_outlined,
              //               color: AppColors.mainColor,
              //             ),
              //             title: Text(
              //               'يرجى اضافة الخصم قبل اضافة الصنف. الخصم على الحبة الواحدة',
              //               style: AppStyles.bold18(context)
              //                   .copyWith(color: AppColors.mainColor),
              //             ),
              //           ),
              //           ListTile(
              //             title: Text('الخصم'),
              //             trailing: SizedBox(
              //               width: MediaQuery.of(context).size.width * 0.3,
              //               child: TextField(
              //                 controller: cubit.discountController,
              //                 keyboardType: TextInputType.number,
              //                 onChanged: (value) => cubit.onDiscountChanged(value),
              //                 decoration: InputDecoration(
              //                   hintText: 'الخصم',
              //                   hintTextDirection: TextDirection.ltr,
              //                 ),
              //               ),
              //             ),
              //           ),
              //
              //           // Product Search TextField
              //           Padding(
              //             padding: EdgeInsets.all(10.0.sp),
              //             child: TextField(
              //               controller: cubit.searchProductController,
              //               onChanged: (query) async =>
              //                   await cubit.searchProduct(query),
              //               decoration: InputDecoration(
              //                 hintText: 'الصنف',
              //                 contentPadding: EdgeInsets.symmetric(
              //                     vertical: 10.0.h, horizontal: 10.0.w),
              //               ),
              //             ),
              //           ),
              //
              //           if (state is SearchProductSuccessState &&
              //               cubit.searchProductController.text.isNotEmpty)
              //             ProductList(products: cubit.productSearchResults!),
              //           if (state is GetAllProductSuccessState ||
              //               cubit.searchProductController.text.isEmpty)
              //             ProductList(products: cubit.allProducts!),
              //
              //           // Show Spinner while searching
              //           if (state is GetAllProductLoadingState ||
              //               state is SearchProductLoadingState)
              //             const Center(child: CircularProgressIndicator()),
              //
              //           // Total price display
              //           Row(
              //             mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              //             children: [
              //               increamentButton(cubit),
              //               Padding(
              //                 padding: EdgeInsets.symmetric(vertical: 8.0.h),
              //                 child:
              //                     Text('اجمالي الفاتورة: ${cubit.totalPrice} ريال'),
              //               ),
              //               decreamentButton(cubit),
              //             ],
              //           )
              //         ],
              //       ),
              //     ),
              //   ),
              // ),
            ],
          ),

        );
      },
      listener: (context, state) {
        if(state is CreateInvoiceSuccessState){
          print('t Print Invoice ${state.invoiceId}');
        }
        // if (state is CreateInvoiceSuccessState&&IfInvoideApproved==true && state.invoiceId != 'تحت الاعتماد') {
        //   Utils.hideLoadingScreen(context);
        //   Utils.toastSuccess(context, message:IfInvoideApproved==true?'${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully)}' : '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully_to_waiting)}');
        //   var cubit = InvoiceCubit.get(context);
        //
        //     showDialog(
        //       context: context,
        //       barrierDismissible: false,
        //       builder: (BuildContext context) {
        //         return Center(
        //           child: Column(
        //             mainAxisSize: MainAxisSize.min,
        //             children: [
        //               Row(
        //                 mainAxisAlignment: MainAxisAlignment.center,
        //                 children: [
        //                   Container(
        //                     width: 70,
        //                     child: Center(
        //                       child: IconButton(
        //                           onPressed: () async {
        //                             print('Print Invoice ${state.invoiceId}');
        //                             Utils.printLayout(
        //                                 context,
        //                                 await cubit.printInvoice(
        //                                     context: context,
        //                                     id: num.parse(state.invoiceId) ));
        //                           },
        //                           icon: Icon(
        //                             Icons.print,
        //                             color: AppColors.mainColor,
        //                           )),
        //                     ),
        //                     decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.only(
        //                           topLeft:context.read<LocaleCubit>().state ==Locale('en')? Radius.circular(10): Radius.circular(0),
        //                           topRight:context.read<LocaleCubit>().state ==Locale('en')? Radius.circular(0): Radius.circular(10),
        //                         ),
        //                         color: Colors.white),
        //                     padding: EdgeInsets.all(10),
        //                   ),
        //                   Container(
        //                     width: 2,
        //                     height: 68,
        //                     child: Container(
        //                       width:1,
        //
        //                       color: AppColors.mainColor,
        //                     ),
        //                   ),
        //                   Container(
        //                     width: 70,
        //                     child: Center(
        //                       child: IconButton(
        //                           onPressed: () async {
        //                             await sharePdf(
        //                                 context,
        //                                 await cubit.printInvoice(
        //                                     context: context,
        //                                     id: num.parse(state.invoiceId)));
        //                           },
        //                           icon: Icon(
        //                             Icons.share,
        //                             color: AppColors.mainColor,
        //                           )),
        //                     ),
        //                     decoration: BoxDecoration(
        //                         borderRadius: BorderRadius.only(
        //                           topLeft:context.read<LocaleCubit>().state ==Locale('en')? Radius.circular(0): Radius.circular(10),
        //                           topRight:context.read<LocaleCubit>().state ==Locale('en')? Radius.circular(10): Radius.circular(0),
        //                         ),
        //                         color: Colors.white),
        //                     padding: EdgeInsets.all(10),
        //                   ),
        //                 ],
        //               ),
        //               SizedBox(
        //                 width: 95,
        //
        //                 child: Divider(
        //                   height: 0,
        //                   thickness: 2,
        //                   color: AppColors.mainColor,
        //                 ),
        //               ),
        //               Container(
        //                 padding:
        //                 EdgeInsets.only(bottom: 10, top: 10),
        //                 width: 142,
        //                 decoration: BoxDecoration(
        //                     borderRadius: BorderRadius.only(
        //                         bottomLeft: Radius.circular(10),
        //                         bottomRight: Radius.circular(10)),
        //                     color: Colors.white),
        //                 child: Center(
        //                   child: ElevatedButton(
        //                     onPressed: () {
        //                       cubit.getInvoices(
        //                         branchID: BrId ?? 1,
        //                       );
        //                       Navigator.pop(context);
        //                     },
        //                     child: Text(
        //                       '${AppLocalizations.of(context)!.translate(keyString.close)}',
        //                       style: AppStyles.bold16(context)
        //                           .copyWith(color: AppColors.white),
        //                     ),
        //                   ),
        //                 ),
        //               ),
        //             ],
        //           ),
        //         );
        //       },
        //     );
        //
        // } else if (state is CreateInvoiceErrorState) {
        //   Utils.hideLoadingScreen(context);
        //   Utils.toastFailed(context, message: state.error);
        // }

      },
    );
  }

  increamentButton(cubit) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      margin: EdgeInsets.symmetric(vertical: 5.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.mainColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          cubit.increaseItemQuantity();
        },
        child: Icon(
          Icons.add,
          color: AppColors.mainColor,
        ),
      ),
    );
  }

  decreamentButton(cubit) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 5.h),
      margin: EdgeInsets.symmetric(vertical: 5.w),
      decoration: BoxDecoration(
        border: Border.all(color: AppColors.mainColor),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        onTap: () {
          cubit.decreaseItemQuantity();
        },
        child: Icon(
          Icons.remove,
          color: AppColors.mainColor,
        ),
      ),
    );
  }
}
