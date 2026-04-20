import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';
import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:get_storage/get_storage.dart';
import 'package:path_provider/path_provider.dart';

abstract class PrinterState {}

class PrinterInitial extends PrinterState {}

class PrinterLoaded extends PrinterState {
  final String? ip;
  PrinterLoaded(this.ip);
}

class PrinterPrinting extends PrinterState {}

class PrinterSuccess extends PrinterState {
  final String message;
  PrinterSuccess(this.message);
}

class PrinterError extends PrinterState {
  final String error;
  PrinterError(this.error);
}


class PrinterCubit extends Cubit<PrinterState> {
  PrinterCubit() : super(PrinterInitial());

  static final GetStorage _storage = GetStorage();
  static const _printerKey = 'printer_ip';

  /// Load saved printer IP
  Future<void> loadPrinter() async {
    final ip = _storage.read<String>(_printerKey);
    emit(PrinterLoaded(ip));
  }

  /// Save printer IP
  Future<void> savePrinter(String ip) async {
    await _storage.write(_printerKey, ip);
    emit(PrinterLoaded(ip));
  }

  /// Print Base64 PDF
  Future<void> printBase64Pdf(String base64Pdf) async {
    final printerIp = _storage.read<String>(_printerKey);

    if (printerIp == null) {
      emit(PrinterError('No printer IP saved!'));
      return;
    }

    try {
      emit(PrinterPrinting());

      // Decode Base64 and save as PDF
      File pdfFile = await _savePdfFromBase64(base64Pdf);

      // Send PDF to the printer
      await _sendPdfToPrinter(printerIp, pdfFile);

      emit(PrinterSuccess('Printed successfully!'));
    } catch (e) {
      print('Error printing: $e');
      emit(PrinterError('Error printing: $e'));
    }
  }

  /// Decode and save Base64 PDF
  Future<File> _savePdfFromBase64(String base64String) async {
    Uint8List bytes = base64Decode(base64String);
    Directory tempDir = await getTemporaryDirectory();
    String filePath = '${tempDir.path}/receipt.pdf';

    File file = File(filePath);
    await file.writeAsBytes(bytes);
    return file;
  }


  // Future<File> convertPdfToImage(File pdfFile) async {
  //   final doc = await PdfDocument.openFile(pdfFile.path);
  //   final page = await doc.getPage(0); // Get first page
  //   final image = await page.render(width: page.width, height: page.height);
  //   await page.close();
  //
  //   Directory tempDir = await getTemporaryDirectory();
  //   File imageFile = File('${tempDir.path}/receipt.png');
  //   await imageFile.writeAsBytes(image!.bytes);
  //   return imageFile;
  // }

  /// Send PDF to printer via RAW socket (port 9100)
  Future<void> _sendPdfToPrinter(String printerIp, File pdfFile) async {
    try {
      List<int> pdfBytes = await pdfFile.readAsBytes();
      Socket socket = await Socket.connect(printerIp, 9100, timeout: Duration(seconds: 5));
      socket.add(pdfBytes);
      await socket.flush();
      await socket.close();
      debugPrint('✅ Successfully sent PDF to printer: $printerIp');
    } catch (e) {
      debugPrint('❌ Error connecting to printer: $e');
      emit(PrinterError('Printer not found or unreachable!: $e'));
      throw Exception('Printer not found or unreachable!');
    }
  }

}
