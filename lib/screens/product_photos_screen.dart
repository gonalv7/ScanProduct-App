import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:product_scan/utils/commons_utils.dart';
import 'package:product_scan/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ProductPhotosScreenPage extends StatefulWidget {
  static const routeName = '/product_photos';

  @override
  _ProductPhotosScreenPageState createState() =>
      _ProductPhotosScreenPageState();
}

class _ProductPhotosScreenPageState extends State<ProductPhotosScreenPage> {
  late File? pictureFront;
  late File? pictureIngredients;
  late File? pictureNutrition;
  late String imageBase64;
  late ImagePicker _imagePicker;
  bool showButton = false;
  late SharedPreferences _preferences;
  var birthDateText;
  var id = "";
  TextEditingController nameController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _initPrefs();
    _imagePicker = new ImagePicker();
    pictureFront = null;
    pictureIngredients = null;
    pictureNutrition = null;
  }

  _initPrefs() {
    SharedPreferences.getInstance().then((value) => {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        title: Text("Nuevo Producto"),
        backgroundColor: Colors.deepPurple,
      ),
      backgroundColor: Colors.white,
      body: Container(
        margin: EdgeInsets.all(20),
        child: _createUserProfileForm(),
      ),
    );
  }

  _cropImage(filePath, String photo) async {
    File? croppedImage = await ImageCropper.cropImage(
        sourcePath: filePath,
        maxWidth: 1080,
        maxHeight: 1080,
        compressQuality: 50);
    if (croppedImage != null) {
      setState(() {
        switch (photo) {
          case "pictureFront":
            {
              pictureFront = croppedImage;
              break;
            }
          case "pictureIngredients":
            {
              pictureIngredients = croppedImage;
              break;
            }
          default:
            {
              pictureNutrition = croppedImage;
              break;
            }
        }
      });
      pictureFront?.readAsBytes().then((value) => {
            // print(value),
            // imageBase64 = base64Encode(value),
            // appUser.image = imageBase64,
            // userService
            //     .editClient(appUser, token: token)
            //     .then((value) => value != null
            //         ? setState(() {
            //             print(appUser.imageUrl);
            //             appUser.imageUrl = value.imageUrl;
            //           })
            //         : showAlertPopup(context, networkError, ""))
          });
    }
  }

  _processImage(ImageSource origin, String photo) async {
    print("entro2");
    final pickedFile = await _imagePicker.pickImage(
        source: origin, maxHeight: 480, maxWidth: 640, imageQuality: 50);

    print("Foto");
    print(pickedFile);
    if (pickedFile != null) {
      print(pickedFile.path);
      _cropImage(pickedFile.path, photo);
    }
  }

  Widget _createUserProfileForm() {
    return Column(
      children: <Widget>[
        customSizedBox(30),
        Container(
          margin: EdgeInsets.only(left: 20),
          child: ListTile(
            title: TextField(
              autofocus: false,
              controller: nameController,
              decoration: InputDecoration(labelText: productLabel),
              onChanged: (value) => {},
            ),
          ),
        ),
        customSizedBox(30),
        Container(
            margin: EdgeInsets.only(left: 20),
            child: ListTile(
                leading: pictureFront != null
                    ? Image.file(pictureFront!)
                    : Image.network(noImageUrl),
                // : ImageInput(),
                title: InkWell(
                  child: Text(productImage1),
                  onTap: () => _showPicker(context, "pictureFront"),
                ))),
        customSizedBox(30),
        Container(
            margin: EdgeInsets.only(left: 20),
            child: ListTile(
                leading: pictureIngredients != null
                    ? Image.file(pictureIngredients!)
                    : Image.network(noImageUrl),
                title: InkWell(
                  child: Text(productImage2),
                  onTap: () => _showPicker(context, "pictureIngredients"),
                ))),
        customSizedBox(30),
        Container(
            margin: EdgeInsets.only(left: 20),
            child: ListTile(
                leading: pictureNutrition != null
                    ? Image.file(pictureNutrition!)
                    : Image.network(noImageUrl),
                title: InkWell(
                  child: Text(productImage3),
                  onTap: () => _showPicker(context, "pictureNutrition"),
                ))),
        customSizedBox(30),
        _createEditButton(context)
      ],
    );
  }

  Widget _createEditButton(BuildContext context) {
    return ElevatedButton(
        child: Container(
          width: buttonWidth,
          height: buttonHeight,
          padding: EdgeInsets.only(top: 5),
          child: Text(
            "Guardar",
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
        ),
        style: ButtonStyle(
          backgroundColor: MaterialStateProperty.all<Color>(Colors.deepPurple),
          shape: MaterialStateProperty.all<RoundedRectangleBorder>(
              RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18.0))),
        ),
        onPressed: () {
          // _setUserDataChanged();
          // userService.editClient(appUser, token: token).then((value) => {
          //       if (value == null)
          //         {showAlertPopup(context, networkError, "")}
          //       else
          //         {
          //           showAlertPopup(context, successEdit, ""),
          //           FocusScope.of(context).unfocus(),
          //           setState(() {
          //             appUser = value;
          //             name = appUser.name;
          //             lastName = appUser.lastName;
          //             email = appUser.email;
          //           })
          //         }
          //     });
        });
  }

  _setUserDataChanged() {}

  void _showPicker(context, String photo) {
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
                        _processImage(ImageSource.gallery, photo);
                        Navigator.of(context).pop();
                      }),
                  new ListTile(
                    leading: new Icon(Icons.photo_camera),
                    title: new Text('Cámara'),
                    onTap: () {
                      _processImage(ImageSource.camera, photo);
                      Navigator.of(context).pop();
                    },
                  ),
                ],
              ),
            ),
          );
        });
  }
}
