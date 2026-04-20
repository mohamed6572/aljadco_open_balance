// import 'dart:io';
//
// import 'package:camera/camera.dart';
// import 'package:flutter/material.dart';
// import 'package:google_ml_kit/google_ml_kit.dart';
//
// class BarcodeScannerScreen extends StatefulWidget {
//   @override
//   _BarcodeScannerScreenState createState() => _BarcodeScannerScreenState();
// }
//
// class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
//   late CameraController _cameraController;
//   late Future<void> _initializeControllerFuture;
//   late BarcodeScanner _barcodeScanner;
//   bool _isScanning = false;
//
//   @override
//   void initState() {
//     super.initState();
//     _barcodeScanner = GoogleMlKit.vision.barcodeScanner();
//     _initializeCamera();
//   }
//
//   Future<void> _initializeCamera() async {
//     final cameras = await availableCameras();
//     final camera = cameras.first;
//
//     _cameraController = CameraController(camera, ResolutionPreset.medium);
//     _initializeControllerFuture = _cameraController.initialize();
//   }
//
//   @override
//   void dispose() {
//     _barcodeScanner.close();
//     _cameraController.dispose();
//     super.dispose();
//   }
//
//   void _scanBarcode() async {
//     if (_isScanning) return;
//     setState(() {
//       _isScanning = true;
//     });
//
//     try {
//       await _initializeControllerFuture;
//
//       // Capture an image
//       final image = await _cameraController.takePicture();
//       final inputImage = InputImage.fromFilePath(image.path);
//
//       // Process the image for barcodes
//       final barcodes = await _barcodeScanner.processImage(inputImage);
//
//       if (barcodes.isNotEmpty) {
//         for (Barcode barcode in barcodes) {
//           print('Barcode found! Value: ${barcode.value.displayValue}');
//           // Perform actions with the barcode value
//         }
//       }
//     } catch (e) {
//       print('Error scanning barcode: $e');
//     } finally {
//       setState(() {
//         _isScanning = false;
//       });
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(title: Text('Barcode Scanner')),
//       body: FutureBuilder<void>(
//         future: _initializeControllerFuture,
//         builder: (context, snapshot) {
//           if (snapshot.connectionState == ConnectionState.done) {
//             return Stack(
//               children: [
//                 CameraPreview(_cameraController),
//                 Positioned(
//                   bottom: 20,
//                   left: 0,
//                   right: 0,
//                   child: Center(
//                     child: ElevatedButton(
//                       onPressed: _scanBarcode,
//                       child: Text('Scan Barcode'),
//                     ),
//                   ),
//                 ),
//               ],
//             );
//           } else {
//             return Center(child: CircularProgressIndicator());
//           }
//         },
//       ),
//     );
//   }
// }
