import 'dart:convert';
import 'dart:typed_data';
import 'package:aljadco_open_balance/core/network/local/casheHelper.dart';
import 'package:aljadco_open_balance/core/network/remote/dio_service.dart';
import 'package:aljadco_open_balance/core/utils/utils.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';
import 'package:http/http.dart' as http;
import 'package:ai_barcode_scanner/ai_barcode_scanner.dart';

part 'base_url_state.dart';

class BaseUrlCubit extends Cubit<BaseUrlState> {
  BaseUrlCubit() : super(BaseUrlInitial());

  static BaseUrlCubit get(context) => BlocProvider.of<BaseUrlCubit>(context);
  DioService dioService = DioService();
  String name = '';
  String scannedData = "";

  void getBaseUrl({
     String? userName,
     String? password,
    String? code,
    String? secret,
  }) async {
    emit(BaseUrlLoading());

    Map<String, dynamic> data = secret == ''
        ? {
      "userName": userName?? 'Admin',
      "password": password??'Admin1',
      "clientCode": code.toString()} :
    code == '' ? {
      "userName": userName?? 'Admin',
      "password": password??'Admin1',
      "clientSecret": secret.toString(),
    } :
    {
      "userName": userName?? 'Admin',
      "password": password??'Admin1',
      "clientCode": code.toString(),
      "clientSecret": secret.toString(),
    };

//{userName: Admin, password: Admin1, clientCode: 19001}
    try {
      await AuthLocalDataSource.removeUser(boxName: 'base_url');
      Utils.base_url = '';
      print(data);
      var responce = await http.post(Uri.parse(
          'https://innovationksa.ddns.net:5103/ExtraAndPOS_CompanySetting/GetCompanyClientData'),
        body: jsonEncode(data),
        headers: {
          'Content-Type': 'application/json',
        },
      );
      print(responce.body);
      var responceData = jsonDecode(responce.body);
      if (responceData['IsSuccess'] == true) {
        print(responceData['Obj']['BackEndPort']);
        print(responceData['Obj']['NameAr']);
        name = responceData['Obj']['NameAr'];
        await AuthLocalDataSource.saveUser(data: {
          "name": name,
        }, boxName: 'company_name');
        await AuthLocalDataSource.saveUser(boxName: 'base_url', data: {
          'base_url': responceData['Obj']['BackEndPort'],});

        await AuthLocalDataSource.saveUser(boxName: 'c_code', data: {
          'code': code,});
        var res_code = await AuthLocalDataSource.getUser(boxName: 'c_code');
      
      if(res_code!=null){
        Utils.code= res_code['code'] as String;
      }

        Utils.base_url = responceData['Obj']['BackEndPort'];
        await DioService().setBaseUrl(Utils.base_url);
        emit(BaseUrlSuccses());
      } else {
        print('//////////////////////////////////');
        print(responceData['Message']);
        emit(BaseUrlError(responceData['Message']));
      }
    } catch (e) {
      print(e.toString());
      emit(BaseUrlError(e.toString().contains(
          'The status code of 400')
          ? 'تأكد من الاتصال بالانترنت'
          : 'كود العميل غير موجود'));
    }
  }
  Future<void> scanQrCode(BuildContext context) async {
    try {
      final qrResult = await Navigator.of(context).push<String>(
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
print(qrResult);
      if (qrResult != null && qrResult.isNotEmpty && qrResult != "-1") {
        var jsonData = jsonDecode(qrResult);
        print(jsonData);

        // Call the function with parsed data
        getBaseUrl(
          userName: jsonData['userName'],
          password: jsonData['password'],
          code: jsonData['clientCode'],
          secret: jsonData['clientSecret'],
        );
      }
    } catch (e) {
      print('Error scanning QR code: $e');
    }
  }


  Future<void> setAllowToUpdate(bool value) async {
    Utils.allowToUpdate = value;
    await Utils.saveAllowToUpdateToCache(value);
    emit(ChangeAllowToUpdateState());
  }
}
