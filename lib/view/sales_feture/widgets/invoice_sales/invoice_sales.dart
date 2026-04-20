import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/core/widgets/infinite_scroll_helper.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/desktop/desktop_invoice_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/mobile/mobile_invoice_under_review_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/mobile/mobile_invoice_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/tablet/tablet_invoice_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart' as intl;
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/core/widgets/custom_form_field.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/add_sales_invoice/add_sales_invoice.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_sales/widgets/invoice_sales_widget.dart';

import '../../../../core/local_service/key_string.dart';
import '../../../../core/local_service/local_service.dart';
import '../../../../core/widgets/widget.dart';
import 'add_sales_invoice/widgets/screen_settings_list_widget.dart';
import 'add_sales_invoice/widgets/tablet/tablet_add_sales_invoice.dart';
import 'cubit/invoice_cubit.dart';

class InvoiceSales extends StatefulWidget {
   InvoiceSales({Key? key,this.screenSettingId}) : super(key: key);
  num? screenSettingId;

  @override
  State<InvoiceSales> createState() => _InvoiceSalesState();
}

class _InvoiceSalesState extends State<InvoiceSales> {
  late InfiniteScrollHelper _scrollHelper;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = InvoiceCubit.get(context);

    if (cubit.trxList?.length == 0) {
      cubit.getInvoices(
        branchID: BrId ?? 1,
        screenSetingId: widget.screenSettingId
      );
    }
    _scrollHelper = InfiniteScrollHelper(
      onLoadMore: () async {
        cubit.currentPage += 1;
        await cubit.getInvoices(
          branchID: BrId ?? 1,
          pageNumber: cubit.currentPage,
          pageSize: cubit.pageSize,
          isLoadingMore: true,
            screenSetingId: widget.screenSettingId
        );
      },
    );
  }

  DateTime? _fromDate;
  DateTime? _toDate;

  @override
  void dispose() {
    _scrollHelper.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<InvoiceCubit, InvoiceState>(
      listener: (context, state) {
        if (state is InvoiceErrorState) {
          Utils.hideLoadingScreen(context);
         Utils.snackBarFailed(context, message: state.error);
        }
if(state is PrintLoadingState)Utils.showLoadingScreen(context);
if(state is PrintSuccessState)Utils.hideLoadingScreen(context);
if(state is PrintErrorState) {
          Utils.hideLoadingScreen(context);
          Utils.snackBarFailed(context, message: state.error);
        }
      },
      builder: (context, state) {
        var cubit = InvoiceCubit.get(context);
        return Scaffold(

          floatingActionButton: Utils.floatingActionButton(context, onTap: () {
          //  Utils.navigateTo(context, ScreenSettingsListWidget());
            Utils.navigateTo(context, AddSalesInvoice());
          }, icon: Icons.add, label: '${AppLocalizations.of(context)!.translate(keyString.add_invoice)} '+ '${cubit.selectedScreenSetting?.nameAr??''}'),
          appBar: Utils.appBar(
              title: '${cubit.selectedScreenSetting?.nameAr??AppLocalizations.of(context)!.translate(keyString.invoices)}',
             // title: '${AppLocalizations.of(context)!.translate(keyString.invoices)}',
              context: context,
              actions:
              MediaQuery.of(context).size.width > 1100
                  ? [
                      IconButton(
                        onPressed: () {
                          cubit.changeView('table');
                        },
                        icon: Icon(
                          Icons.table_chart,
                          color: cubit.isTable == true && cubit.isGride == false
                              ? AppColors.mainColor
                              : AppColors.white,
                        ),
                      ),
                      IconButton(
                        onPressed: () {
                          cubit.changeView('gride');
                        },
                        icon: Icon(
                          Icons.grid_view,
                          color:  cubit.isTable == false && cubit.isGride == true
                              ? AppColors.mainColor
                              : AppColors.white,
                        ),
                      ),
                      // IconButton(
                      //   onPressed: () {
                      //     cubit.changeView('list');
                      //   },
                      //   icon: Icon(
                      //     Icons.list,
                      //     color: cubit.isTable == false && cubit.isGride == false
                      //         ? AppColors.mainColor
                      //         : AppColors.white,
                      //   ),
                      // ),
                      IconButton(
                        onPressed: () {
                          print(BrId);
                          cubit.currentPage = 1; // Reset to first page
                          if(cubit.ifInvoiceUnderReview)
                            cubit.getInvoicesUnderReview(
                              branchID: BrId ?? 1,

                            );
                          if(cubit.ifInvoiceUnderReview==false)
                          cubit.getInvoices(
                            branchID: BrId ?? 1,
                              screenSetingId: widget.screenSettingId
                          );
                        },
                        icon: Icon(
                          Icons.refresh,
                          color: AppColors.mainColor,
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          await selectDate(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            helpText: '${AppLocalizations.of(context)!.translate(keyString.from)}',
                            onDateSelected: (pickedDate) {
                              setState(() {
                                _fromDate = pickedDate;
                              });
                            },
                          );

                          await selectDate(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            helpText: '${AppLocalizations.of(context)!.translate(keyString.to)}',
                            onDateSelected: (pickedDate) {
                              setState(() {
                                _toDate = pickedDate;
                              });
                            },
                          );

                          if (_fromDate != null && _toDate != null) {
                            cubit.currentPage = 1; // Reset to first page
                            cubit.getInvoices(
                              branchID: BrId ?? 1,
                                screenSetingId: widget.screenSettingId,
                              fromDate: intl.DateFormat('yyyy-MM-dd')
                                  .format(_fromDate!),
                              toDate: intl.DateFormat('yyyy-MM-dd')
                                  .format(_toDate!.add(Duration(days: 1))),
                            );
                          }
                        },
                        icon: Icon(
                          Icons.date_range,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ]
                  :
              [
                      IconButton(
                        onPressed: () {
                          print(BrId);
                          cubit.currentPage = 1; // Reset to first page
                          if(cubit.ifInvoiceUnderReview)
                            cubit.getInvoicesUnderReview(
                              branchID: BrId ?? 1,

                            );
                          if(cubit.ifInvoiceUnderReview==false)
                          cubit.getInvoices(
                            branchID: BrId ?? 1,
                              screenSetingId: widget.screenSettingId
                          );
                        },
                        icon: Icon(
                          Icons.refresh,
                          color: AppColors.mainColor,
                        ),
                      ),
                      IconButton(
                        onPressed: () async {
                          await selectDate(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            helpText: '${AppLocalizations.of(context)!.translate(keyString.from)}',
                            onDateSelected: (pickedDate) {
                              setState(() {
                                _fromDate = pickedDate;
                              });
                            },
                          );

                          await selectDate(
                            context: context,
                            initialDate: DateTime.now(),
                            firstDate: DateTime(2000),
                            lastDate: DateTime.now(),
                            helpText: '${AppLocalizations.of(context)!.translate(keyString.to)}',
                            onDateSelected: (pickedDate) {
                              setState(() {
                                _toDate = pickedDate;
                              });
                            },
                          );

                          if (_fromDate != null && _toDate != null) {
                            cubit.currentPage = 1; // Reset to first page
                            cubit.getInvoices(
                              branchID: BrId ?? 1,
                                screenSetingId: widget.screenSettingId,
                              fromDate: intl.DateFormat('yyyy-MM-dd')
                                  .format(_fromDate!),
                              toDate: intl.DateFormat('yyyy-MM-dd')
                                  .format(_toDate!.add(Duration(days: 1))),
                            );
                          }
                        },
                        icon: Icon(
                          Icons.date_range,
                          color: AppColors.mainColor,
                        ),
                      ),
                    ]),
          body: state is InvoiceLoadingState && !state.isLoadingMore
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : cubit.ifInvoiceUnderReview ?Column(
                  children: [

                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                      child: Container(
                        padding:  EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.selectedColor,)
                        ),
                        child: Row(
                          children: [
                            paymentItem(
                              context: context,
                              title: AppLocalizations.of(context)!
                                  .translate(keyString.invoices_reviewed),

                              isSelected: !cubit.ifInvoiceUnderReview,
                              onTap: () {
                                cubit.changeUnderReview();
                                cubit.currentPage = 1; // Reset to first page
                                cubit.getInvoices(
                                    branchID: BrId ?? 1,
                                    screenSetingId: widget.screenSettingId
                                );

                              },
                            ),
                            paymentItem(
                              context: context,
                              title: AppLocalizations.of(context)!
                                  .translate(keyString.invoices_under_review),

                              isSelected: cubit.ifInvoiceUnderReview,
                              onTap: () {
                                cubit.changeUnderReview();
                                cubit.currentPage = 1; // Reset to first page
                                cubit.getInvoicesUnderReview(
                                    branchID: BrId ?? 1,

                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                      child: CustomSearchFormField(
                        controller: cubit.invoiceUnderReviewNumberController,
                        validator: (value) {},
                        keyboardType: TextInputType.number,
                        hint: '${AppLocalizations.of(context)!.translate(keyString.invoice_number)}',
                        onChanged: (value) {
                          cubit.searchInvoiceUnderReview(value);
                        },
                      ),
                    ),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          if ((cubit.searchedInvoiceUnderReviewList?.isEmpty ?? true) &&
                              (cubit.invoicesUnderReview?.isEmpty ?? true) &&
                              (cubit.searchedInvoiceUnderReviewList?.isEmpty ?? true)) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(30.0.sp),
                                child: Text('${AppLocalizations.of(context)!.translate(keyString.no_search_results)}'),
                              ),
                            );
                          } else {
                            return AdaptiveLayout(
                                mobileLayout: (context) => MobileInvoiceUnderReviewWidget(
                                    scrollHelper: _scrollHelper),
                                tabletLayout: (context) => MobileInvoiceUnderReviewWidget(
                                      scrollHelper: _scrollHelper,
                                    ),
                                desktopLayout: (context) =>
                                    DesktopInvoiceWidget(
                                      scrollHelper: _scrollHelper,
                                    ));
                          }
                        },
                      ),
                    ),
                  ],
                ):Column(
                  children: [
                    Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                      child: Container(
                        padding:  EdgeInsets.all(6),
                        decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: AppColors.selectedColor,)
                        ),
                        child: Row(
                          children: [
                            paymentItem(
                              context: context,
                              title: AppLocalizations.of(context)!
                                  .translate(keyString.invoices_reviewed),

                              isSelected: !cubit.ifInvoiceUnderReview,
                              onTap: () {
                                cubit.changeUnderReview();
                                cubit.currentPage = 1; // Reset to first page
                                cubit.getInvoices(
                                    branchID: BrId ?? 1,
                                    screenSetingId: widget.screenSettingId
                                );
                              },
                            ),
                            paymentItem(
                              context: context,
                              title: AppLocalizations.of(context)!
                                  .translate(keyString.invoices_under_review),

                              isSelected: cubit.ifInvoiceUnderReview,
                              onTap: () {
                                cubit.changeUnderReview();
                                cubit.currentPage = 1; // Reset to first page
                                cubit.getInvoicesUnderReview(
                                    branchID: BrId ?? 1,

                                );
                              },
                            ),
                          ],
                        ),
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.0.w),
                      child: CustomSearchFormField(
                        controller: cubit.invoiceNumberController,
                        validator: (value) {},
                        keyboardType: TextInputType.number,
                        hint: '${AppLocalizations.of(context)!.translate(keyString.invoice_number)}',
                        onChanged: (value) {
                          cubit.searchInvoice(value);
                        },
                      ),
                    ),
                    Expanded(
                      child: Builder(
                        builder: (context) {
                          if ((cubit.searchedInvoiceList?.isEmpty ?? true) &&
                              (cubit.trxList?.isEmpty ?? true) &&
                              (cubit.searchedInvoiceList?.isEmpty ?? true)) {
                            return Center(
                              child: Padding(
                                padding: EdgeInsets.all(30.0.sp),
                                child: Text('${AppLocalizations.of(context)!.translate(keyString.no_search_results)}'),
                              ),
                            );
                          } else {
                            return AdaptiveLayout(
                                mobileLayout: (context) => MobileInvoiceWidget(
                                    scrollHelper: _scrollHelper),
                                tabletLayout: (context) => TabletInvoiceWidget(
                                      scrollHelper: _scrollHelper,
                                    ),
                                desktopLayout: (context) =>
                                    DesktopInvoiceWidget(
                                      scrollHelper: _scrollHelper,
                                    ));
                          }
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
