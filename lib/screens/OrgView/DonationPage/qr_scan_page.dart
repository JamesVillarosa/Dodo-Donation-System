import 'package:flutter/material.dart';
import 'package:qr_code_dart_scan/qr_code_dart_scan.dart';

class QrScanPage extends StatelessWidget {
  const QrScanPage({super.key});

  @override
  Widget build(BuildContext context) {
    return QRCodeDartScanView(
      scanInvertedQRCode: true,
      typeScan: TypeScan.live,
      intervalScan: const Duration(seconds: 1),
      onCapture: (Result result) {
        Navigator.pop(context, result);
      },
    );
  }
}
