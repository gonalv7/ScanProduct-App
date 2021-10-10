import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import 'package:product_scan/utils/constants.dart';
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
  late File? frontPicture;
  late File? ingredientsPicture;
  late File? nutritionalInformationPicture;
  late ImagePicker _imagePicker;

  @override
  void initState() {
    super.initState();
    frontPicture = null;
    ingredientsPicture = null;
    nutritionalInformationPicture = null;
    _imagePicker = new ImagePicker();
  }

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

    return Scaffold(
      appBar: AppBar(
        title: Text('Nuevo producto'),
      ),
      resizeToAvoidBottomInset: false,
      body: Container(
        height: screenHeight - (appBarHeight + statusBarHeight),
        padding: EdgeInsets.symmetric(horizontal: screenWidth/19),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _productNameInput(_productNameController),
            _productImageRow(productImage1, frontPicture),
            _productImageRow(productImage2, ingredientsPicture),
            _productImageRow(productImage3, nutritionalInformationPicture),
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
      decoration: InputDecoration(
        labelText: 'Nombre del producto',
        // border: const OutlineInputBorder(),
        filled: true,
      ),
    ),
  );
}

Widget _productImageRow(String imageDescription, File? productImage) {
  final horizontalSpace = SizeConfig.screenWidth / 15;
  print('antes 28.800000000000004');
  print({'horizontalSpace': SizeConfig.screenWidth});

  return Container(
    padding: EdgeInsets.only(left: horizontalSpace),
    child: Row(
      children: [
        ImageInput(
          productImage: productImage,
        ),
        SizedBox(width: horizontalSpace),
        Text(
          imageDescription,
          style: TextStyle(fontSize: 21),
        ),
      ],
    ),
  );
}
