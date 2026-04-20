import 'package:aljadco_open_balance/core/local_service/key_string.dart';
import 'package:aljadco_open_balance/core/local_service/local_service.dart';
import 'package:aljadco_open_balance/core/widgets/adaptive_layout_widget.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/cubit/return_invoice_cubit.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/desktop/d_invoice_return.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/mobile/m_invoice_return.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/tablet/t_invoice_return.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:aljadco_open_balance/core/const/colors.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/widgets/invoice_return_widget.dart';

class InvoiceReturn extends StatefulWidget {
  const InvoiceReturn({Key? key}) : super(key: key);

  @override
  State<InvoiceReturn> createState() => _InvoiceReturnState();
}

class _InvoiceReturnState extends State<InvoiceReturn> {
  ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    var cubit = ReturnInvoiceCubit.get(context);
    if (cubit.trxReturnList?.length == 0) {
      cubit.getInvoicesReturn(
        token: userData?.accessToken ?? '',
        branchID: BrId ?? 1,
      );
    }
    _scrollController.addListener(() {
      if (_scrollController.position.atEdge) {
        if (_scrollController.position.pixels != 0) {
          // At the bottom of the list
          cubit.returnCurrentPage += 1;
          cubit.getInvoicesReturn(
            token: userData?.accessToken ?? '',
            branchID: BrId ?? 1,
            pageNumber: cubit.returnCurrentPage,
            pageSize: cubit.returnPageSize,
            isLoadingMore: true,
          );
        }
      }
    });
  }

  DateTime? _fromDate;
  DateTime? _toDate;

  Future<void> _selectFromDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      helpText: AppLocalizations.of(context)!.translate(keyString.from),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _fromDate = picked;
      });
    }
  }

  Future<void> _selectToDate(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      helpText: AppLocalizations.of(context)!.translate(keyString.to),
      initialDate: DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setState(() {
        _toDate = picked;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<ReturnInvoiceCubit, ReturnInvoiceState>(
      listener: (context, state) {
        if (state is InvoiceReturnErrorState) {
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
        var cubit = ReturnInvoiceCubit.get(context);
        return Scaffold(
          appBar: Utils.appBar(title: AppLocalizations.of(context)!.translate(keyString.sales_return), context: context, actions:MediaQuery.of(context).size.width > 1100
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
                cubit.returnCurrentPage = 1; // Reset to first page
                cubit.getInvoicesReturn(
                  token: userData?.accessToken ?? '',
                  branchID: BrId ?? 1,
                );
              },
              icon: Icon(
                Icons.refresh,
                color: AppColors.mainColor,
              ),
            ),
            IconButton(
              onPressed: () async {
                await _selectFromDate(context);
                await _selectToDate(context);

                if (_fromDate != null && _toDate != null) {
                  cubit.returnCurrentPage = 1; // Reset to first page
                  cubit.getInvoicesReturn(
                    token: userData?.accessToken ?? '',
                    branchID: BrId ?? 1,
                    fromDate: DateFormat('yyyy-MM-dd').format(_fromDate!),
                    toDate: DateFormat('yyyy-MM-dd').format(_toDate!),
                  );
                }
              },
              icon: Icon(
                Icons.date_range,
                color: AppColors.mainColor,
              ),
            ),
          ]
              : [
            IconButton(
              onPressed: () {
                cubit.returnCurrentPage = 1; // Reset to first page
                cubit.getInvoicesReturn(
                  token: userData?.accessToken ?? '',
                  branchID: BrId ?? 1,
                );
              },
              icon: Icon(
                Icons.refresh,
                color: AppColors.mainColor,
              ),
            ),
            IconButton(
              onPressed: () async {
                await _selectFromDate(context);
                await _selectToDate(context);

                if (_fromDate != null && _toDate != null) {
                  cubit.returnCurrentPage = 1; // Reset to first page
                  cubit.getInvoicesReturn(
                    token: userData?.accessToken ?? '',
                    branchID: BrId ?? 1,
                    fromDate: DateFormat('yyyy-MM-dd').format(_fromDate!),
                    toDate: DateFormat('yyyy-MM-dd').format(_toDate!),
                  );
                }
              },
              icon: Icon(
                Icons.date_range,
                color: AppColors.mainColor,
              ),
            ),
          ]),
          body: state is InvoiceReturnLoadingState && !state.isLoadingMore
              ? Center(
                  child: CircularProgressIndicator(),
                )
              : AdaptiveLayout(
                  mobileLayout: (context) =>
                      MInvoiceReturn(scrollController: _scrollController),
                  tabletLayout: (context) =>
                      TInvoiceReturn(scrollController: _scrollController),
                  desktopLayout: (context) =>
                      DInvoiceReturn(scrollController: _scrollController)),
        );
      },
    );
  }
}
