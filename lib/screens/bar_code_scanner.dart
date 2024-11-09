import 'package:barcode_scan2/barcode_scan2.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scan_product_app/providers/product_provider.dart';
import 'package:scan_product_app/screens/new_product_register.dart';
import 'package:scan_product_app/screens/product_valorations_register.dart';

import '../utils/alert_dialog.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  String barcodeResult = "Escanea un código de barras";

  Future<void> _scanBarcode(BuildContext context) async {
    try {
      final scanResult = await BarcodeScanner.scan();
      final barcodeContent = scanResult.rawContent;

      if (barcodeContent.isEmpty) {
        setState(() {
          barcodeResult = 'No se detectó código';
        });
      } else {
        _findProduct(barcodeContent, context);
      }
    } catch (e) {
      setState(() {
        barcodeResult = 'Error al escanear: $e';
      });
    }
  }

  Future<void> _findProduct(String code, BuildContext context) async {
    final response = await Provider.of<ProductProvider>(
      context,
      listen: false,
    ).getProductByBarcode(code);
    if (response.item1 != null) {
      if (context.mounted) {
        Navigator.popAndPushNamed(
          context,
          ProductFound.routeName,
          arguments: {"product": response.item1},
        );
      }
    } else {
      if (context.mounted) {
        _handleError(response.item2, code, context);
      }
    }
  }

  void _handleError(int statusCode, String code, BuildContext context) {
    if (statusCode == 401) {
      showTimeOutDialog(context);
    } else if (statusCode == 500) {
      _showErrorDialog(
          context, "Ocurrió un error en el servidor. Intente más tarde.");
    } else {
      Navigator.popAndPushNamed(
        context,
        ProductRegistration.routeName,
        arguments: {"code": code},
      );
    }
  }

  void _showErrorDialog(BuildContext context, String message) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Error"),
        content: Text(message),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text("OK"),
          ),
        ],
      ),
    );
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
              onPressed: () => _scanBarcode(context),
              child: const Text('Escanear Código de Barras'),
            ),
          ],
        ),
      ),
    );
  }
}
