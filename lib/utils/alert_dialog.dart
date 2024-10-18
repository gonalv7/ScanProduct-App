import 'package:flutter/material.dart';

import 'constants.dart';

showAlertDialog(BuildContext context, String title, String message) {
  Widget okButton = TextButton(
    child: const Text(okText),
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
