import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:product_scan/utils/size_config.dart';
import 'package:product_scan/widgets/image_input.dart';
import 'package:product_scan/widgets/submit_button.dart';

class ProductRegistration extends StatefulWidget {
  static const routeName = '/newProductRegistration';

  const ProductRegistration({Key? key}) : super(key: key);

  @override
  _NewProductRegisterState createState() => _NewProductRegisterState();
}

class _NewProductRegisterState extends State<ProductRegistration> {
  TextEditingController _productNameController = new TextEditingController();
  Map<String, String> _productImageUrls = {
    'image1': '',
    'image2': '',
    'image3': '',
  };

  @override
  void dispose() {
    _productNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    final screenHeight = SizeConfig.screenHeight;
    final screenWidth = SizeConfig.screenWidth;
    final appBarHeight = SizeConfig.appBarHeight;
    final statusBarHeight = SizeConfig.statusBarHeight;

    print({"containerHeight": screenHeight - (appBarHeight + statusBarHeight)});

    return Scaffold(
      appBar: AppBar(
        title: Text('Nuevo producto'),
      ),
      resizeToAvoidBottomInset: false,
      body: Container(
        height: screenHeight - (appBarHeight + statusBarHeight),
        padding: EdgeInsets.symmetric(horizontal: 20),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            Text(
              'Nuevo Producto',
              style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
            ),
            _productNameInput(_productNameController),
            _productImageRow(1),
            _productImageRow(2),
            _productImageRow(3),
            SubmitButton(
              buttonText: 'Guardar',
              width: screenWidth,
              height: screenHeight * 0.07,
            ),
          ],
        ),
      ),
    );
  }
}

Widget _productNameInput(TextEditingController _productNameController) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    child: TextField(
      controller: _productNameController,
      // decoration: const InputDecoration(
      //   border: const OutlineInputBorder(),
      //   labelText: 'Nombre del producto',
      // ),
      decoration: InputDecoration(
        labelText: 'Nombre del producto',
        filled: true,
        // border: const OutlineInputBorder(),
      ),
    ),
  );
}

Widget _productImageRow(int imageNumber) {
  return Row(
    // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
    mainAxisAlignment: MainAxisAlignment.center,
    children: [
      ImageInput(),
      SizedBox(width: 30),
      Text(
        'Image $imageNumber',
        style: TextStyle(fontSize: 21),
      ),
    ],
  );
}
