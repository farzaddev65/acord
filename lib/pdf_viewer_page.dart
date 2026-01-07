// import 'dart:io';
//
// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
// import 'package:syncfusion_flutter_pdfviewer/pdfviewer.dart';
//
// class PdfViewerPage extends StatefulWidget {
//   final String url;
//
//   const PdfViewerPage({super.key, required this.url});
//
//   @override
//   State<PdfViewerPage> createState() => _PdfViewerPageState();
// }
//
// class _PdfViewerPageState extends State<PdfViewerPage> {
//
//
//   @override
//   Widget build(final BuildContext context) => Scaffold(
//     body: _buildPageView(),
//   );
//
//   Widget _buildPageView() => Directionality(
//         textDirection: TextDirection.ltr,
//         child: SfPdfViewer.asset(
//           widget.url,
//           canShowScrollHead: false,
//         ),
//       );
//
// }
