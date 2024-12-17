// import 'dart:developer';
// import 'dart:io';
// import 'package:flutter/material.dart';
// import 'package:flutter_application_copcup/src/common/constants/global_variable.dart';

// import 'package:go_router/go_router.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:google_ml_kit/google_ml_kit.dart';
// import 'package:simple_barcode_scanner/simple_barcode_scanner.dart';

// class ScanScreen extends StatefulWidget {
//   const ScanScreen({super.key});

//   @override
//   ScanScreenState createState() => ScanScreenState();
// }

// class ScanScreenState extends State<ScanScreen> {
//   XFile? _image;
//   String _activeContainer = '';
//   String result = '';

//   openGallery() async {
//     final ImagePicker picker = ImagePicker();
//     final XFile? image = await picker.pickImage(source: ImageSource.gallery);

//     if (image != null) {
//       setState(() {
//         _image = image;
//         _activeContainer = 'Gallery';
//       });

//       scanImage(image.path);
//     } else {
//       log("No image selected.");
//     }
//   }

//   scanImage(String imagePath) async {
//     final inputImage = InputImage.fromFilePath(imagePath);
//     final barcodeScanner = GoogleMlKit.vision.barcodeScanner();

//     try {
//       final barcodes = await barcodeScanner.processImage(inputImage);

//       if (barcodes.isNotEmpty) {
//         setState(() {
//           result = barcodes.first.displayValue ?? 'No barcode found';
//         });
//       } else {
//         setState(() {
//           result = 'No barcode detected';
//         });
//       }
//     } catch (e) {
//       setState(() {
//         result = 'Error scanning the image: $e';
//       });
//     }
//   }

//   simpleBarCode({required String scanType}) async {
//     String? res = await SimpleBarcodeScanner.scanBarcode(
//       context,
//       barcodeAppBar: BarcodeAppBar(
//         appBarTitle: 'Scan $scanType',
//         centerTitle: false,
//         enableBackButton: true,
//         backButtonIcon: const Icon(Icons.arrow_back_ios),
//       ),
//       isShowFlashIcon: true,
//       delayMillis: 2000,
//       cameraFace: CameraFace.back,
//     );

//     setState(() {
//       result = res ?? 'Scan failed';
//     });

//     if (scanType == 'Food') {
//       log('Food scan result: $result');
//       SnackBar(content: Text(result));
//     } else if (scanType == 'Barcode') {
//       log('Barcode scan result: $result');
//       SnackBar(content: Text(result));
//     } else if (scanType == 'Labels') {
//       log('Label scan result: $result');
//       SnackBar(content: Text(result));
//     }
//   }

//   @override
//   void dispose() {
//     super.dispose();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return ClipRRect(
//       borderRadius: const BorderRadius.only(
//         topLeft: Radius.circular(20),
//         topRight: Radius.circular(20),
//       ),
//       child: Stack(
//         fit: StackFit.expand,
//         children: [
//           Center(
//               child: Text(
//             result,
//             style: textTheme(context)
//                 .titleMedium
//                 ?.copyWith(letterSpacing: 0, fontWeight: FontWeight.w600),
//           )),
//           // Image from Gallery with fixed size (150 height, 200 width)
//           if (_image != null)
//             Column(
//               children: [
//                 const SizedBox(height: 80),
//                 Align(
//                   alignment: Alignment.topCenter,
//                   child: Image.file(
//                     cacheHeight: 150,
//                     cacheWidth: 150,
//                     File(_image!.path),
//                   ),
//                 ),
//               ],
//             ),
//           Positioned(
//             top: 8,
//             left: 15,
//             right: 15,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 GestureDetector(
//                   onTap: () {
//                     context.pop();
//                   },
//                   child: Container(
//                     height: 30,
//                     width: 30,
//                     decoration: BoxDecoration(
//                       shape: BoxShape.circle,
//                       color: Colors.black.withOpacity(0.5),
//                     ),
//                     child: Center(
//                         child: Icon(Icons.close,
//                             size: 17, color: colorScheme(context).onPrimary)),
//                   ),
//                 ),
//                 CircleAvatar(
//                   radius: 16,
//                   backgroundColor: Colors.black.withOpacity(0.5),
//                   child: const Center(
//                       child: Icon(Icons.question_mark,
//                           color: Colors.white, size: 16)),
//                 ),
//               ],
//             ),
//           ),
//           Positioned(
//             bottom: 20,
//             left: 15,
//             right: 15,
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceAround,
//               children: [
//                 customContainer(
//                   context,
//                   icon: Icons.scanner,
//                   title: 'Scan Food',
//                   isActive: _activeContainer == 'Scan Food',
//                   onTap: () {
//                     setState(() {
//                       _activeContainer = 'Scan Food';
//                     });
//                     simpleBarCode(scanType: 'Food');
//                   },
//                 ),
//                 customContainer(
//                   context,
//                   icon: Icons.barcode_reader,
//                   title: 'Bar Food',
//                   isActive: _activeContainer == 'Bar Food',
//                   onTap: () {
//                     setState(() {
//                       _activeContainer = 'Bar Food';
//                     });
//                     simpleBarCode(scanType: 'Barcode');
//                   },
//                 ),
//                 customContainer(
//                   context,
//                   icon: Icons.label,
//                   title: 'Labels',
//                   isActive: _activeContainer == 'Labels',
//                   onTap: () {
//                     setState(() {
//                       _activeContainer = 'Labels';
//                     });
//                     simpleBarCode(scanType: 'Labels');
//                   },
//                 ),
//                 customContainer(
//                   context,
//                   icon: Icons.browse_gallery,
//                   title: 'Gallery',
//                   isActive: _activeContainer == 'Gallery',
//                   onTap: openGallery,
//                 ),
//               ],
//             ),
//           ),
//         ],
//       ),
//     );
//   }

//   Widget customContainer(BuildContext context,
//       {required IconData icon,
//       required String title,
//       required bool isActive,
//       required VoidCallback onTap}) {
//     return InkWell(
//       onTap: onTap,
//       child: Container(
//         height: 91,
//         width: 75,
//         decoration: BoxDecoration(
//           color: colorScheme(context).outlineVariant.withOpacity(0.3),
//           borderRadius: BorderRadius.circular(10),
//           border: Border.all(
//             color: isActive ? Colors.red : Colors.transparent,
//             width: 2,
//           ),
//         ),
//         child: Column(
//           mainAxisAlignment: MainAxisAlignment.center,
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             Icon(icon),
//             const SizedBox(height: 10),
//             Text(
//               title,
//               style: const TextStyle(fontSize: 12),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
