import 'package:aljadco_open_balance/core/utils/utils.dart';

import 'package:aljadco_open_balance/models/invoice_retun_model.dart';

import 'package:aljadco_open_balance/view/sales_feture/widgets/invoice_return_sales/repository/return_invoice_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';
import 'package:meta/meta.dart';

part 'return_invoice_state.dart';
class ReturnInvoiceCubit extends Cubit<ReturnInvoiceState> {
  final ReturnInvoiceRepository repository;

  ReturnInvoiceCubit(this.repository) : super(ReturnInvoiceInitial());

  static ReturnInvoiceCubit get(context) =>
      BlocProvider.of<ReturnInvoiceCubit>(context);

  int currentPage = 1;
  int pageSize = 50;
  int returnCurrentPage = 1;
  int returnPageSize = 50;

  InvoiceRetunModel? invoiceReturnModel;

  List<ReturnTrx>? trxReturnList = [];

  bool isTable = true;
  bool isGride = false;

  void changeView(text) {
    if (text == 'table') {
      isTable = true;
      isGride = false;
      emit(ChangeView());
    }
    if (text == 'gride') {
      isTable = false;
      isGride = true;
      emit(ChangeView());
    }
    if (text == 'list') {
      isTable = false;
      isGride = false;
      emit(ChangeView());
    }
  }

  Future<void> getInvoicesReturn({
    required String token,
    required int branchID,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
    bool isLoadingMore = false,
  }) async {
    toDate =
    toDate == '' ? DateFormat('yyyy-MM-dd').format(DateTime.now()) : toDate;

    if (!isLoadingMore) {
      trxReturnList = [];
      emit(InvoiceReturnLoadingState(isLoadingMore: false));
    } else {
      emit(InvoiceReturnLoadingState(isLoadingMore: true));
    }

    try {
      final invoiceReturn = await repository.getInvoicesReturn(
        token: token,
        branchID: branchID,
        fromDate: fromDate,
        toDate: toDate,
        pageNumber: pageNumber,
        pageSize: pageSize,
      );

      if (invoiceReturn.obj!.trx!.isNotEmpty) {
        trxReturnList?.addAll(
            invoiceReturn.obj!.trx!.where((elem) => elem.branchId == branchID));
        emit(InvoiceReturnSuccessState());
      } else {
        emit(InvoiceReturnErrorState('No return invoices found'));
      }
    } catch (e) {
      emit(InvoiceReturnErrorState('Error: $e'));
    }
  }

  Future<String> printReturnInvoice(
      {required num id, required BuildContext context}) async {
    try {
      emit(PrintLoadingState());
      final response = await repository.printReturnInvoice(
          id: id, context: context);
      if (response.isNotEmpty) {
        print(response);
        emit(PrintSuccessState());
        return response;
      } else {
        print(response);
        emit(PrintErrorState(response.toString()));
        Utils.snackBarFailed(context, message: response.toString());
      }
    } catch (error) {
      print(error);
      emit(PrintErrorState(error.toString()));
      Utils.snackBarFailed(context, message: error.toString());
    }
    return ''; // Return empty string if fetching failed
  }
  void dispose() {
    currentPage = 1;
    pageSize = 50;
    returnCurrentPage = 1;
    returnPageSize = 50;
    invoiceReturnModel = null;
    trxReturnList?.clear();
    emit(ReturnInvoiceInitial()); // Reset to initial state after clearing
  }

}