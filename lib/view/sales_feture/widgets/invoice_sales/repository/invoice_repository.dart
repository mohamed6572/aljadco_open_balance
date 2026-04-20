import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/network/remote/end_points.dart';
import 'package:aljadco_open_balance/view/home_feture/model/item_from_barcode_model.dart';
import 'package:aljadco_open_balance/view/home_feture/model/open_balance_body.dart';
import 'package:aljadco_open_balance/view/home_feture/model/open_balance_init_model.dart';
import 'package:aljadco_open_balance/view/home_feture/model/open_balance_init_model.dart';
import 'package:aljadco_open_balance/view/home_feture/model/open_balance_init_model.dart';
import 'package:dio/dio.dart';
import '../../../../../core/network/remote/defult_message_responce.dart';
import '../models/get_item_price_model.dart';
import '../models/invoice_init_model.dart';

class InvoiceRepository {
  final DioService dioService;

  InvoiceRepository({required this.dioService}) ;
  T _handleError<T>(Object e, T Function({bool isSuccess, int statusCode, String message}) creator) {
    if (e is DioException) {
      final errorMessage = e.response?.data['Message'] ?? 'Unknown error occurred';
      return creator(
        isSuccess: false,
        statusCode: e.response?.statusCode ?? 400,
        message: errorMessage,
      );
    }
    return creator(
      isSuccess: false,
      statusCode: 500,
      message: e.toString(),
    );
  }

  Future<String> printInvoice(num id,num printType,bool fromMobile) async {
    print({'id': id, 'FromMobile': fromMobile,'PrintType': printType});
    final response = await dioService.getData(
      url:PRINTINVOICE,
      query: {'id': id, 'PrintType': printType,'FromMobile':fromMobile},
    );
    print(response.statusCode);
    print(response.data);
    if(response.data['Obj']['LayoutData'] == null){
      throw Exception('Failed to get invoice layout');
    }
    return response.data['Obj']['LayoutData'] == null ? response.data['Message'] : response.data['Obj']['LayoutData'] as String;
  }

  Future<ItemFromBarcodeModel> getItemByBarcode({required String barcode}) async {
    try {
      final response = await dioService.getData(
        url: GETITEMBYBARCODE,
        query: {'barcode': barcode
         // ,"ClientId":40
        },
      );
      return ItemFromBarcodeModel.fromJson(response.data as Map<String, dynamic>);
    } on Exception catch (e) {
      return _handleError(e, ItemFromBarcodeModel.new);
    }
  }

  Future<GetItemPriceModel> getItemPrice({required num id}) async {
    try {
      final response = await dioService.getData(
        url: GETITEMPRICE,
        query: {'id': id
         // ,"ClientId":40
        },
      );
      return GetItemPriceModel.fromJson(response.data as Map<String, dynamic>);
    } on Exception catch (e) {
      return _handleError(e, GetItemPriceModel.new);
    }
  }
  Future<InvoiceInit> getInvoiceInit() async {
    try {
      final response = await dioService.getData(
        url: GETINVOICEINIT,
        query: {'Trx': 1},
      );
      print(response.data);
      return InvoiceInit.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, InvoiceInit.new);

    }
  }
  Future<OpenBalanceInitModel> getOpenBalanceInit() async {
    try {
      final response = await dioService.getData(
        url: OPENBALANCEINIT,
       // query: {'Trx': 1},
      );
      print(response.data);
      return OpenBalanceInitModel.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, OpenBalanceInitModel.new);

    }
  }

  Future<DefultMessageResponce> createOpenBalance(OpenBalanceBody body)async {
    try {
      final response = await dioService.postData(
        url: CREATEOPENBALANCE,
        data: body.toJson()

      );
      print(response.data);
      return DefultMessageResponce.fromJson(response.data);
    } catch (e) {
      print("Unexpected error: $e");
      return _handleError(e, DefultMessageResponce.new);

    }
  }
}
