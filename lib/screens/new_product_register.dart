import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:product_scan/services/product_register_service.dart';
import 'package:product_scan/utils/alert_dialog.dart';

import 'package:product_scan/utils/constants.dart';
import 'package:product_scan/utils/size_config.dart';
import 'package:dotted_border/dotted_border.dart';
// import 'package:image_cropper/image_cropper.dart';

class ProductRegistration extends StatefulWidget {
  static const routeName = '/newProductRegistration';

  const ProductRegistration({Key? key}) : super(key: key);

  @override
  _NewProductRegisterState createState() => _NewProductRegisterState();
}

class _NewProductRegisterState extends State<ProductRegistration> {
  var _isLoading = false;
  TextEditingController _productNameController = new TextEditingController();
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
    _imagePicker = new ImagePicker();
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
        title: Text('Nuevo producto'),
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
              CircularProgressIndicator()
            else
              _submitButton(screenWidth, screenHeight * 0.07)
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
            style: TextStyle(fontSize: 21),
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
      default:
        productImageFile = nutritionalInformationPicture;
        break;
    }
    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () => _showPicker(context, 'photo', productImage, imageBase64),
          child: productImageFile == null
              ? DottedBorder(
                  color: Colors.grey,
                  strokeWidth: 1,
                  child: Container(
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

  void _showPicker(
      context, String photo, String pictureType, String? imageBase64) {
    showModalBottomSheet(
        context: context,
        builder: (BuildContext bc) {
          return SafeArea(
            child: Container(
              child: new Wrap(
                children: <Widget>[
                  new ListTile(
                      leading: new Icon(Icons.photo_library),
                      title: new Text('Galeria'),
                      onTap: () {
                        _processImage(ImageSource.gallery, photo, pictureType,
                            imageBase64);
                        Navigator.of(context).pop();
                      }),
                  new ListTile(
                    leading: new Icon(Icons.photo_camera),
                    title: new Text('Cámara'),
                    onTap: () {
                      _processImage(
                          ImageSource.camera, photo, pictureType, imageBase64);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }

  _processImage(
    ImageSource origin,
    String photo,
    String pictureType,
    String? imageBase64,
  ) async {
    final pickedFile = await _imagePicker.pickImage(
        source: origin, maxHeight: 480, maxWidth: 640, imageQuality: 50);
    if (pickedFile != null) {
      // _cropImage(pickedFile.path, photo, pictureType, imageBase64);
      _setImageFile(pictureType);
    }
  }

  // _cropImage(
  //     filePath, String photo, String pictureType, String? imageBase64) async {
  //   // File? croppedImage = await ImageCropper.cropImage(
  //   //     sourcePath: filePath,
  //   //     maxWidth: 1080,
  //   //     maxHeight: 1080,
  //   //     compressQuality: 50);
  //   if (croppedImage != null) {
  //     setState(() {
  //       cropPicture = croppedImage;
  //       _setImageFile(pictureType);
  //     });
  //     cropPicture?.readAsBytes().then(
  //           (value) => {
  //             imageBase64 = base64Encode(value),
  //             _setImageBase64(pictureType, imageBase64)
  //           },
  //         );
  //   }
  // }

  _setImageBase64(String pictureType, String? imageBase64) {
    switch (pictureType) {
      case 'Front':
        this.imageBase64Front = imageBase64;
        break;
      case 'Ingredients':
        this.imageBase64Ingredients = imageBase64;
        break;
      default:
        this.imageBase64Nutritional = imageBase64;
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
      default:
        nutritionalInformationPicture = cropPicture;
    }
  }

  Widget _submitButton(double width, double height) {
    return SizedBox(
      width: width,
      height: height,
      child: Container(
        child: ElevatedButton(
          onPressed: () => _submitProduct(),
          child: Container(
            child: Text(
              productButtontext,
              style: TextStyle(fontSize: 25),
            ),
          ),
        ),
      ),
    );
  }

  Future<void> _submitProduct() async {
    try {
      if (!isPressed) {
        if (_checkImages()) {
          isPressed = true;
          setState(() => this._isLoading = true);
          var response = await _productRegisterService.registerProduct(
            _productNameController.text,
            _barcode,
            imageBase64Front!,
            imageBase64Ingredients!,
            imageBase64Nutritional!,
          );

          if (response != null) {
            Navigator.popAndPushNamed(
              context,
              '/productFound',
              arguments: {"product": response},
            );
          } else {
            showAlertDialog(context, "Error", errorCreateProduct);
          }

          isPressed = false;
        }
      }
    } catch (error) {
      setState(() => this._isLoading = false);
      showAlertDialog(
        context,
        'Error al registrar el producto',
        'Por favor, intente nuevamente',
      );

      const errorMessage =
          'Ha ocurrido un error. Por favor intente de nuevo más tarde';
      print(errorMessage);
    }
  }

  bool _checkImages() {
    return imageBase64Front != null &&
        imageBase64Ingredients != null &&
        imageBase64Nutritional != null;
  }
}

Widget _productNameInput(TextEditingController _productNameController) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 10, horizontal: 10),
    child: TextField(
      textCapitalization: TextCapitalization.sentences,
      controller: _productNameController,
      decoration: InputDecoration(
        labelText: 'Nombre del producto',
        // border: const OutlineInputBorder(),
        filled: true,
      ),
    ),
  );
}
