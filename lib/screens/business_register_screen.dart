import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:product_scan/providers/authentication.dart';

import 'package:product_scan/screens/scanner_screen.dart';
import 'package:product_scan/services/business_register_service.dart';
import 'package:product_scan/utils/alert_dialog.dart';
import 'package:product_scan/utils/colors.dart';
import 'package:product_scan/utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BusinessRegisterPage extends StatefulWidget {
  static const route = '/businessRegisterPage';

  @override
  _BusinessRegisterPage createState() => _BusinessRegisterPage();
}

class _BusinessRegisterPage extends State<BusinessRegisterPage> {
  late TextEditingController nameController;
  late BusinessRegisterService _businessRegisterService;
  late SharedPreferences _prefs;
  String? businessId = null;

  @override
  void initState() {
    super.initState();
    nameController = TextEditingController();
    _businessRegisterService = BusinessRegisterService();
    _initPrefs();
  }

  _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
    businessId = _prefs.getString(establishmentId);
    if (businessId != null) {
      Navigator.pushNamed(context, ScannerScreen.routeName);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        actions: <Widget>[
          IconButton(
              onPressed: () =>
                  Provider.of<Authentication>(context, listen: false).logout(),
              icon: Icon(Icons.logout))
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              margin: EdgeInsets.only(bottom: ten),
              child: Text(
                businessNameTitleText,
                style: TextStyle(fontSize: sixteen),
              )),
          _createBusinessInput(),
          SizedBox(
            height: twenty,
          ),
          _createRegiserButton()
        ],
      ),
    );
  }

  Widget _createBusinessInput() {
    return ListTile(
      title: TextField(
        textCapitalization: TextCapitalization.words,
        autofocus: false,
        controller: nameController,
        decoration: InputDecoration(
          labelText: businessNameLabel,
          filled: true,
          fillColor: fillInputColor,
        ),
        onChanged: (value) => {},
      ),
    );
  }

  Widget _createRegiserButton() {
    return ElevatedButton(
      child: Container(
        width: buttonWidth,
        height: buttonHeight,
        padding: EdgeInsets.only(top: five),
        child: Text(
          registerBusinessText,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: sixteen, fontWeight: FontWeight.bold),
        ),
      ),
      style: ButtonStyle(
        // backgroundColor: MaterialStateProperty.all<Color>(Colors.deepPurple),
        shape: MaterialStateProperty.all<RoundedRectangleBorder>(
          RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(eighteen),
          ),
        ),
      ),
      onPressed: () async {
        if (nameController.text.isNotEmpty) {
          final businessResponse = await _businessRegisterService
              .registerBusiness(nameController.text);
          FocusScope.of(context).unfocus();
          nameController.clear();

          if (businessResponse != null) {
            Navigator.of(context).pushNamed(ScannerScreen.routeName);
          } else {
            showAlertDialog(context, errorText, errorRegisterBusinessText);
          }
        } else {
          showAlertDialog(context, errorText, errorEmptyNameText);
        }
      },
    );
  }
}
