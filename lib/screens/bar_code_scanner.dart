import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:permission_handler/permission_handler.dart';

import 'package:flutter/material.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  String barcodeResult = "Escanea un código de barras";

  Future<void> scanBarcode() async {
    var cameraStatus = await Permission.camera.status;

    if (!cameraStatus.isGranted) {
      await Permission.camera.request();
    }

    if (await Permission.camera.isGranted) {
      try {
        var scanResult = await BarcodeScanner.scan();

        setState(() {
          barcodeResult = scanResult.rawContent.isEmpty
              ? 'No se detectó código'
              : 'Código escaneado: ${scanResult.rawContent}';
        });
      } catch (e) {
        setState(() {
          barcodeResult = 'Error al escanear: $e';
        });
      }
    } else {
      setState(() {
        barcodeResult = 'Permiso de cámara denegado';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Lector de Códigos de Barras'),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Text(
              barcodeResult,
              textAlign: TextAlign.center,
              style: const TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: scanBarcode,
              child: const Text('Escanear Código de Barras'),
            ),
          ],
        ),
      ),
    );
  }
}
