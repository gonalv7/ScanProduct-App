import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../providers/authentication.dart';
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

void showTimeOutDialog(BuildContext context) {
  showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Sesión expirada"),
      content: const Text(
          "Tu sesión ha expirado. Por favor, inicia sesión nuevamente."),
      actions: [
        TextButton(
          onPressed: () async {
            Navigator.of(context).pop();
            await Provider.of<Authentication>(context, listen: false).logout();
          },
          child: const Text("OK"),
        ),
      ],
    ),
  );
}
