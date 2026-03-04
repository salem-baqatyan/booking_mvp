import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class BarcodeScannerScreen extends StatefulWidget {
  final void Function(String scannedData)? onScanned;

  const BarcodeScannerScreen({super.key, this.onScanned});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  final MobileScannerController _controller = MobileScannerController();
  bool _scanned = false;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _onDetect(BarcodeCapture capture) {
    final List<Barcode> barcodes = capture.barcodes;
    for (final barcode in barcodes) {
      final scannedData = barcode.rawValue;
      if (scannedData != null && !_scanned) {
        _scanned = true;
        widget.onScanned?.call(scannedData);
        setState(() {});
        Navigator.pop(context);
        break;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _scanned ? Colors.black : null,
      appBar: AppBar(title: const Text('ماسح الباركود')),
      body:
          _scanned
              ? Container(color: Colors.black)
              : MobileScanner(controller: _controller, onDetect: _onDetect),
    );
  }
}
