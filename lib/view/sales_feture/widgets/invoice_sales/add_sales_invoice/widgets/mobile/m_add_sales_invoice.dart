import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';
import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/barcode_service.dart';
import 'package:aljadco_open_balance/core/widgets/custom_button.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/add_invoice_details.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/mobile/m_item_unit_list.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/sale_offer_saerch_by_name_ar_drop.dart';
import 'package:flutter/material.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/cubit/invoice_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/const/styles.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/widgets/clientName_search_drop_down_widget.dart';

import '../../../../../../../core/local_service/cubit/local_cubit.dart';
import 'items_list.dart';

class MAddSalesInvoice extends StatefulWidget {
  const MAddSalesInvoice({Key? key}) : super(key: key);

  @override
  State<MAddSalesInvoice> createState() => _MAddSalesInvoiceState();
}

class _MAddSalesInvoiceState extends State<MAddSalesInvoice> {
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
                  '${AppLocalizations.of(context)!.translate(keyString.add_invoice)} ${cubit.selectedScreenSetting?.nameAr??''}',
              context: context,
              actions: [
                IconButton(
                    onPressed: () async {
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
                              final String? scannedValue =
                                  capture.barcodes.first.rawValue;

                              if (scannedValue != null &&
                                  scannedValue.isNotEmpty) {
                                debugPrint(
                                    "QR Code scanned successfully: $scannedValue");
                                Navigator.of(context).pop(
                                    scannedValue); // Return the scanned value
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
                IconButton(onPressed: (){
                  context.read<LocaleCubit>().toggleLocale();
                }, icon: Icon(Icons.translate,color: AppColors.white,)),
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
          body: Padding(
            padding: EdgeInsets.all(10.0.sp),
            child: CustomScrollView(
              physics: NeverScrollableScrollPhysics(),
              slivers: [
                // Client Dropdown
                if(cubit.invoiceSerialResponce?.obj?.serial!=null)
                SliverToBoxAdapter(
                  child: Text('${AppLocalizations.of(context)!.translate(keyString.serial)} : ${cubit.invoiceSerialResponce?.obj?.serial}'),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 10.h,
                  ),
                ),
                SliverToBoxAdapter(
                  child: ClientNameSearchDropdownWidget(),
                ),
                SliverToBoxAdapter(
                  child: SizedBox(
                    height: 10.h,
                  ),
                ),
                SliverToBoxAdapter(
                  child: SaleOfferSearchDropdownWidget(),
                ),
               // if(userData?.allowToGiveDiscount==true)
               //  if(cubit.invoiceInit?.obj?.allowToGiveDiscount==true)
               //  SliverToBoxAdapter(
               //    child: ListTile(
               //      leading: Icon(
               //        Icons.warning_amber_outlined,
               //        color: AppColors.mainColor,
               //      ),
               //      title: Text(
               //        '${AppLocalizations.of(context)!.translate(keyString.please_enter_the_discount_before_add_the_item)}',
               //        style: AppStyles.bold18(context)
               //            .copyWith(color: AppColors.mainColor),
               //      ),
               //    ),
               //  ),
               // if(userData?.allowToGiveDiscount==true)
               //  if(cubit.invoiceInit?.obj?.allowToGiveDiscount==true)
               //  SliverToBoxAdapter(
               //    child: Padding(
               //      padding: const EdgeInsets.all(8.0),
               //      child: TextField(
               //        controller: cubit.discountController,
               //        keyboardType: TextInputType.number,
               //        onChanged: (value) => cubit.onDiscountChanged(value),
               //        decoration: InputDecoration(
               //          hintText:
               //              '${AppLocalizations.of(context)!.translate(keyString.discount)}',
               //        ),
               //      ),
               //    ),
               //  ),

                // Product Search TextField
                SliverToBoxAdapter(
                  child: Padding(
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
                ),
                SliverToBoxAdapter(
                  child: MItemUnitList(),
                ),
                SliverFillRemaining(
                  child: ItemsList(),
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
                    Utils.navigateTo(context, AddInvoiceDetails());
                  },
                ),
              ),
            ],
          ),
        );
      },
      listener: (context, state) {
        if(state is GetItemOfferLoadingState){
          Utils.showLoadingScreen(context);
        }
        if(state is GetItemOfferErrorState){
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
        if(state is GetItemOfferSuccessState){
          Utils.hideLoadingScreen(context);
        }

        // if (state is CreateInvoiceSuccessState) {
        //   Utils.hideLoadingScreen(context);
        //   Utils.toastSuccess(context, message: IfInvoideApproved==true?'${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully)}' : '${AppLocalizations.of(context)!.translate(keyString.invoice_added_successfully_to_waiting)}');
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
          // cubit.increaseItemQuantity();
          cubit.D_increaseItemQuantity();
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
          //cubit.decreaseItemQuantity();
          cubit.D_decreaseItemQuantity();
        },
        child: Icon(
          Icons.remove,
          color: AppColors.mainColor,
        ),
      ),
    );
  }
}
