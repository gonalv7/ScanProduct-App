import 'dart:io';

import 'package:flutter/material.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

class ImageInput extends StatefulWidget {
  final String hintText;
  File? productImage;

  ImageInput({
    Key? key,
    this.hintText = 'Ingrese una foto',
    required this.productImage,
  }) : super(key: key);

  @override
  _ImageInputState createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  var _showImage = false;
  late ImagePicker _imagePicker;

  @override
  void initState() {
    super.initState();
    _imagePicker = new ImagePicker();
  }

  Widget _addPhotoButton() {
    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () => _showPicker(context, 'photo'),
          child: widget.productImage == null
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
                          widget.hintText,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),
                )
              : Container(
                  width: 100,
                  height: 100,
                  child: Image.file(widget.productImage!, fit: BoxFit.fill,),
                ),
        ),
        // SizedBox(width: 8)
      ],
    );
  }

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

  _cropImage(filePath, String photo) async {
    File? croppedImage = await ImageCropper.cropImage(
        sourcePath: filePath,
        maxWidth: 1080,
        maxHeight: 1080,
        compressQuality: 50);
    if (croppedImage != null) {
      setState(() {
        widget.productImage = croppedImage;
      });
      // pictureFront?.readAsBytes().then((value) => {
      //       // print(value),
      //       // imageBase64 = base64Encode(value),
      //       // appUser.image = imageBase64,
      //       // userService
      //       //     .editClient(appUser, token: token)
      //       //     .then((value) => value != null
      //       //         ? setState(() {
      //       //             print(appUser.imageUrl);
      //       //             appUser.imageUrl = value.imageUrl;
      //       //           })
      //       //         : showAlertPopup(context, networkError, ""))
      //     });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.only(top: 8, bottom: 8), // right: 8)
      child: _addPhotoButton(),
    );
  }
}
