import 'dart:convert';

import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:dio/dio.dart';
import 'package:aljadco_open_balance/models/clients_model.dart';
import 'package:aljadco_open_balance/models/invoice_model.dart';
import 'package:aljadco_open_balance/models/invoice_retun_model.dart';
import 'package:aljadco_open_balance/models/products_model.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class ReturnInvoiceRepository {
  final DioService dioService;

  ReturnInvoiceRepository({required this.dioService});

  Future<InvoiceRetunModel> getInvoicesReturn({
    required String token,
    required int branchID,
    String? fromDate = '2021-01-01',
    String? toDate = '',
    int pageNumber = 1,
    int pageSize = 50,
  }) async {
    final String url = GETRETURNINVOICE;
    final response = await dioService.getData(url: url, query: {
      'pageNumber': pageNumber,
      'pageSize': pageSize,
      'fromDate': fromDate,
      'toDate': toDate,
    });
    return InvoiceRetunModel.fromJson(response.data);
  }

  Future<String> printReturnInvoice({required id, required context}) async {
    var url = 'XtraAndPOS_SaleInvoices/PrintReturnInvoice';

    try {
      final response = await dioService.getData(url: url, query: {'id': id});

      if (response.statusCode == 200) {
        // FIX: Dio often auto-parses JSON into a Map
        final dynamic responseData = response.data is String
            ? json.decode(response.data)
            : response.data;

        if (responseData['IsSuccess'] == true) {
          final obj = responseData['Obj'] as Map<String, dynamic>;
          // Get the Base64 string from LayoutData
          final String base64Value = obj['LayoutData'] ?? '';
          return base64Value;
        } else {
          Utils.snackBarFailed(context, message: responseData['Message'].toString());
          return '';
        }
      } else {
        Utils.snackBarFailed(context, message: 'Server Error: ${response.statusCode}');
      }
    } catch (error) {
      Utils.snackBarFailed(context, message: error.toString());
      print('Error occurred: $error');
    }
    return '';
  }}
