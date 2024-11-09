import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import '../screens/product_valorations_register.dart';
import '../services/product_register_service.dart';
import '../utils/alert_dialog.dart';

import '../utils/constants.dart';
import '../utils/size_config.dart';
import 'package:dotted_border/dotted_border.dart';

class ProductRegistration extends StatefulWidget {
  static const routeName = '/newProductRegistration';

  const ProductRegistration({Key? key}) : super(key: key);

  @override
  _NewProductRegisterState createState() => _NewProductRegisterState();
}

class _NewProductRegisterState extends State<ProductRegistration> {
  var _isLoading = false;
  TextEditingController _productNameController = TextEditingController();
  late File? frontPicture;
  late String? imageBase64Front;
  late File? ingredientsPicture;
  late String? imageBase64Ingredients;
  late File? nutritionalInformationPicture;
  late File? cropPicture;
  late String? imageBase64Nutritional;
  late ImagePicker _imagePicker;
  late ProductRegisterService _productRegisterService;
  bool isPressed = false;
  String _barcode = "";

  @override
  void initState() {
    super.initState();
    frontPicture = null;
    ingredientsPicture = null;
    nutritionalInformationPicture = null;
    _imagePicker = ImagePicker();
    imageBase64Front = null;
    imageBase64Ingredients = null;
    imageBase64Nutritional = null;
    cropPicture = null;
    _productRegisterService = ProductRegisterService();
  }

  @override
  void dispose() {
    _productNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (ModalRoute.of(context) != null) {
      final Map<String, String?> argument =
          ModalRoute.of(context)!.settings.arguments! as Map<String, String?>;
      _barcode = argument['code'] as String;
    }
    SizeConfig().init(context);
    final screenHeight = SizeConfig.screenHeight;
    final screenWidth = SizeConfig.screenWidth;
    final appBarHeight = SizeConfig.appBarHeight;
    final statusBarHeight = SizeConfig.statusBarHeight;

    final _horizontalPadding = screenWidth / 20.57;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nuevo producto'),
      ),
      resizeToAvoidBottomInset: false,
      body: Container(
        height: screenHeight - (appBarHeight + statusBarHeight),
        padding: EdgeInsets.symmetric(horizontal: _horizontalPadding),
        child: Column(
          mainAxisSize: MainAxisSize.max,
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            _productNameInput(_productNameController),
            _productImageRow(productImage1, "Front", imageBase64Front),
            _productImageRow(
                productImage2, "Ingredients", imageBase64Ingredients),
            _productImageRow(
                productImage3, "Nutritional", imageBase64Nutritional),
            if (_isLoading)
              const CircularProgressIndicator()
            else
              _submitButton(screenWidth, screenHeight * 0.07, context)
          ],
        ),
      ),
    );
  }

  Widget _productImageRow(
      String imageDescription, String productImage, String? imageBase64) {
    final horizontalSpace = SizeConfig.screenWidth / 13;

    return Container(
      padding: EdgeInsets.only(left: horizontalSpace),
      child: Row(
        children: [
          _addPhotoButton(productImage, imageBase64),
          SizedBox(width: horizontalSpace),
          Text(
            imageDescription,
            style: const TextStyle(fontSize: 21),
          ),
        ],
      ),
    );
  }

  Widget _addPhotoButton(String productImage, String? imageBase64) {
    File? productImageFile;
    switch (productImage) {
      case 'Front':
        productImageFile = frontPicture;
        break;
      case 'Ingredients':
        productImageFile = ingredientsPicture;
        break;
      case 'Nutritional':
        productImageFile = nutritionalInformationPicture;
        break;
    }
    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () {
            _openCamera(context, 'photo', productImage, imageBase64);
            FocusScope.of(context).unfocus();
          },
          child: productImageFile == null
              ? DottedBorder(
                  color: Colors.grey,
                  strokeWidth: 1,
                  child: const SizedBox(
                    width: 100,
                    height: 100,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: <Widget>[
                        Icon(Icons.add_photo_alternate, color: Colors.grey),
                        Text(
                          "Ingrese una foto",
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : Container(
                  width: 100,
                  height: 100,
                  child: Image.file(
                    productImageFile,
                    fit: BoxFit.fill,
                  ),
                ),
        ),
      ],
    );
  }

  void _openCamera(
    context,
    String photo,
    String pictureType,
    String? imageBase64,
  ) {
    _processImage(ImageSource.camera, photo, pictureType, imageBase64);
  }

  _processImage(
    ImageSource origin,
    String photo,
    String pictureType,
    String? imageBase64,
  ) async {
    final pickedFile = await _imagePicker.pickImage(
        source: origin, maxHeight: 960, maxWidth: 1280, imageQuality: 100);
    if (pickedFile != null) {
      setState(() {
        cropPicture = File(pickedFile.path);
        _setImageFile(pictureType);
      });
      final bytes = File(pickedFile.path).readAsBytesSync();
      imageBase64 = base64Encode(bytes);
      _setImageBase64(pictureType, imageBase64);
    }
  }

  _setImageBase64(String pictureType, String? imageBase64) {
    switch (pictureType) {
      case 'Front':
        imageBase64Front = imageBase64;
        break;
      case 'Ingredients':
        imageBase64Ingredients = imageBase64;
        break;
      case 'Nutritional':
        imageBase64Nutritional = imageBase64;
        break;
    }
  }

  _setImageFile(String pictureType) {
    switch (pictureType) {
      case 'Front':
        frontPicture = cropPicture;
        break;
      case 'Ingredients':
        ingredientsPicture = cropPicture;
        break;
      case 'Nutritional':
        nutritionalInformationPicture = cropPicture;
        break;
    }
  }

  Widget _submitButton(double width, double height, BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: ElevatedButton(
        onPressed: () => _submitProduct(context),
        child: const Text(
          productButtontext,
          style: TextStyle(fontSize: 25),
        ),
      ),
    );
  }

  Future<void> _submitProduct(BuildContext context) async {
    try {
      if (!isPressed) {
        if (_checkImages() && _checkProductName()) {
          isPressed = true;
          setState(() => _isLoading = true);

          final response = await _productRegisterService.registerProduct(
            _productNameController.text,
            _barcode,
            imageBase64Front!,
            imageBase64Ingredients!,
            imageBase64Nutritional!,
          );

          if (response.item1 == 201 && response.item2 != null) {
            if (context.mounted) {
              Navigator.popAndPushNamed(
                context,
                ProductFound.routeName,
                arguments: {"product": response.item2},
              );
            }
          } else {
            if (context.mounted) {
              _handleError(response.item1, context);
            }
            isPressed = false;
            setState(() {
              _isLoading = false;
            });
          }
          isPressed = false;
        } else {
          showAlertDialog(context, "Error", validationFieldsError);
        }
      }
    } catch (error) {
      setState(() => this._isLoading = false);

      if (context.mounted) {
        showAlertDialog(
          context,
          'Error al registrar el producto',
          'Por favor, intente nuevamente',
        );
      }
    }
  }

  void _handleError(int statusCode, BuildContext context) {
    if (statusCode == 401) {
      showTimeOutDialog(context);
    } else if (statusCode == 500) {
      showAlertDialog(context, errorText, errorCreateProduct);
    }
  }

  bool _checkImages() {
    return imageBase64Front != null &&
        imageBase64Ingredients != null &&
        imageBase64Nutritional != null;
  }

  bool _checkProductName() {
    return _productNameController.text.isNotEmpty;
  }
}

Widget _productNameInput(TextEditingController productNameController) {
  return Container(
    padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    child: TextField(
      textCapitalization: TextCapitalization.sentences,
      controller: productNameController,
      decoration: const InputDecoration(
        labelText: 'Nombre del producto',
        // border: const OutlineInputBorder(),
        filled: true,
      ),
    ),
  );
}
