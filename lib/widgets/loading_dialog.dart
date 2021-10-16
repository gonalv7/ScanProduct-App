import 'package:flutter/material.dart';

class LoadingDialog extends StatelessWidget {
  final String message;

  LoadingDialog({
    Key? key,
    this.message = 'Loading',
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      content: SizedBox(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Container(
              padding: EdgeInsets.all(8),
              child: CircularProgressIndicator(),
            ),
            Text(this.message),
          ],
        ),
      ),
    );
  }
}
