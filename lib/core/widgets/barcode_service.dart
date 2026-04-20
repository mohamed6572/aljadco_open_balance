//import 'package:flutter_barcode_scanner/flutter_barcode_scanner.dart';

class BarcodeService {
  static Future<String> scanBarcode() async {
    try {
      return  '';
      // await FlutterBarcodeScanner.scanBarcode(
      //   '#ff6666', // Specify your preferred scanner overlay color
      //   'Cancel', // Specify the text for the cancel button
      //   true, // Specify if the scanner should pause for manual interaction
      //   ScanMode.BARCODE, // Specify the scan mode (barcode or QR code)
      // );
    } catch (e) {
      // Handle any errors that occur during barcode scanning
      print('Error scanning barcode: $e');
      return ''; // Return an empty string or null based on your error handling strategy
    }
  }
}
