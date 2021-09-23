import 'package:flutter/material.dart';
import 'package:product_scan/utils/constants.dart';

showAlertDialog(BuildContext context, String title, String message) {

  Widget okButton = TextButton(
    child: Text(okText),
    onPressed: () { 
      Navigator.pop(context);
    },
  );

  AlertDialog alert = AlertDialog(
    title: Text(title),
    content: Text(message),
    actions: [
      okButton,
    ],
  );
  showDialog(
    context: context,
    builder: (BuildContext context) {
      return alert;
    },
  );
}
