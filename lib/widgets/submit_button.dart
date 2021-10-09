import 'package:flutter/material.dart';

class SubmitButton extends StatelessWidget {
  final String buttonText;
  final double width;
  final double height;

  const SubmitButton({
    Key? key,
    this.buttonText = 'Guardar',
    this.width = 100,
    this.height = 10,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: Container(
        child: ElevatedButton(
          onPressed: () {},
          child: Container(
            child: Text(
              buttonText,
              style: TextStyle(fontSize: 25),
            ),
          ),
        ),
      ),
    );
  }
}
