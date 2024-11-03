import 'package:barcode_scan2/barcode_scan2.dart';

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:scan_product_app/providers/product_provider.dart';
import 'package:scan_product_app/screens/new_product_register.dart';
import 'package:scan_product_app/screens/product_valorations_register.dart';

class BarcodeScannerScreen extends StatefulWidget {
  const BarcodeScannerScreen({super.key});

  @override
  State<BarcodeScannerScreen> createState() => _BarcodeScannerScreenState();
}

class _BarcodeScannerScreenState extends State<BarcodeScannerScreen> {
  String barcodeResult = "Escanea un código de barras";

  _scanBarcode(BuildContext context) async {
    try {
      final scanResult = await BarcodeScanner.scan();

      setState(() {
        barcodeResult = scanResult.rawContent.isEmpty
            ? 'No se detectó código'
            : _findProduct(scanResult.rawContent, context);
      });
    } catch (e) {
      //   setState(() {
      //     barcodeResult = 'Error al escanear: $e';
      //   });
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
              onPressed: () => _scanBarcode(context),
              child: const Text('Escanear Código de Barras'),
            ),
          ],
        ),
      ),
    );
  }

  _findProduct(String code, BuildContext context) async {
    var product = await Provider.of<ProductProvider>(
      context,
      listen: false,
    ).getProductByBarcode(code);

    if (product != null) {
      print('Encontrado statuscode');
      Navigator.popAndPushNamed(context, ProductFound.routeName,
          arguments: {"product": product});
      // enviar datos de producto, por route params o provider
    } else {
      print('NO ENCONTRADO statuscode');
      Navigator.popAndPushNamed(context, ProductRegistration.routeName,
          arguments: {"code": code});
    }
  }
}
