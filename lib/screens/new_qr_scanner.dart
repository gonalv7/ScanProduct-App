import 'dart:async';

import 'package:mobile_scanner/mobile_scanner.dart';

import 'package:flutter/material.dart';

class NewQrScanner extends StatefulWidget {
  static const routeName = '/scannerPage';

  const NewQrScanner({super.key});

  @override
  State<NewQrScanner> createState() => _NewQrScannerState();
}

class _NewQrScannerState extends State<NewQrScanner>
    with WidgetsBindingObserver {
  final MobileScannerController controller = MobileScannerController(
      // required options for the scanner

      );

  StreamSubscription<Object?>? _subscription;

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // If the controller is not ready, do not try to start or stop it.
    // Permission dialogs can trigger lifecycle changes before the controller is ready.
    if (!controller.value.hasCameraPermission) {
      return;
    }

    switch (state) {
      case AppLifecycleState.detached:
      case AppLifecycleState.hidden:
      case AppLifecycleState.paused:
        return;
      case AppLifecycleState.resumed:
        // Restart the scanner when the app is resumed.
        // Don't forget to resume listening to the barcode events.
        _subscription = controller.barcodes.listen(_handleBarcode);

        unawaited(controller.start());
      case AppLifecycleState.inactive:
        // Stop the scanner when the app is paused.
        // Also stop the barcode events subscription.
        unawaited(_subscription?.cancel());
        _subscription = null;
        unawaited(controller.stop());
    }
  }

  @override
  void initState() {
    super.initState();
    // Start listening to lifecycle changes.
    WidgetsBinding.instance.addObserver(this);

    // Start listening to the barcode events.
    _subscription = controller.barcodes.listen(_handleBarcode);

    // Finally, start the scanner itself.
    unawaited(controller.start());
  }

  @override
  Future<void> dispose() async {
    // Stop listening to lifecycle changes.
    WidgetsBinding.instance.removeObserver(this);
    // Stop listening to the barcode events.
    unawaited(_subscription?.cancel());
    _subscription = null;
    // Dispose the widget itself.
    super.dispose();
    // Finally, dispose of the controller.
    await controller.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: <Widget>[
          // Expanded(flex: 4, child: _buildQrView(context)),
          Expanded(
            flex: 1,
            child: FittedBox(
              fit: BoxFit.contain,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: <Widget>[
                  // const Text('Escanee un código'),
                  MobileScanner(
                    controller: controller,
                    onDetect: _handleBarcode,
                    fit: BoxFit.contain,
                    // errorBuilder: (context, error, child){
                    //   return ScannerError
                    // },
                  ),
                  // if (result != null)
                  //   Text(
                  //       // 'Barcode Type: ${describeEnum(result!.format)}   Data: ${result!.code}')
                  //       'Código: ${result!.code}')
                  // else
                  //   const Text('Escanee un código'),
                  // Row(
                  //   mainAxisAlignment: MainAxisAlignment.center,
                  //   crossAxisAlignment: CrossAxisAlignment.center,
                  //   children: <Widget>[
                  //     Container(
                  //       margin: const EdgeInsets.all(8),
                  //       child: ElevatedButton(
                  //           onPressed: () async {
                  //             await controller?.toggleFlash();
                  //             setState(() {});
                  //           },
                  //           child: FutureBuilder(
                  //             future: controller?.getFlashStatus(),
                  //             builder: (context, snapshot) {
                  //               if (snapshot.data == true) {
                  //                 return const Icon(
                  //                     Icons.flashlight_on_outlined);
                  //               } else {
                  //                 return const Icon(
                  //                     Icons.flashlight_off_outlined);
                  //               }
                  //             },
                  //           )),
                  //     ),
                  //   ],
                  // ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  void _handleBarcode(BarcodeCapture event) {
    print('event.barcodes ${event.barcodes}');
    print('event.image ${event.image}');
  }
}
