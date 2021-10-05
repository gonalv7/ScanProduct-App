import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class ImageInput extends StatefulWidget {
  final String hintText;
  const ImageInput({
    Key? key,
    this.hintText = 'Ingrese una foto',
  }) : super(key: key);

  @override
  _ImageInputState createState() => _ImageInputState();
}

class _ImageInputState extends State<ImageInput> {
  var _showImage = false;

  Widget _addPhotoButton() {
    return Row(
      children: <Widget>[
        GestureDetector(
          onTap: () => {},
          child: DottedBorder(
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
                )),
          ),
        ),
        // SizedBox(width: 8)
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      // padding: const EdgeInsets.only(top: 8, bottom: 8), // right: 8)
      child: _addPhotoButton(),
    );
  }
}
