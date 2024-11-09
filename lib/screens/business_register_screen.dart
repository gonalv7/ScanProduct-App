import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/authentication.dart';

import '../screens/scanner_screen.dart';
import '../services/business_register_service.dart';
import '../utils/alert_dialog.dart';
import '../utils/colors.dart';
import '../utils/constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

class BusinessRegisterPage extends StatefulWidget {
  static const route = '/businessRegisterPage';

  const BusinessRegisterPage({super.key});

  @override
  _BusinessRegisterPage createState() => _BusinessRegisterPage();
}

class _BusinessRegisterPage extends State<BusinessRegisterPage> {
  late TextEditingController nameController;
  late BusinessRegisterService _businessRegisterService;
  late SharedPreferences _prefs;
  String? businessId;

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
              icon: const Icon(Icons.logout))
        ],
      ),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              margin: const EdgeInsets.only(bottom: ten),
              child: const Text(
                businessNameTitleText,
                style: TextStyle(fontSize: sixteen),
              )),
          _createBusinessInput(),
          const SizedBox(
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
        decoration: const InputDecoration(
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
        padding: const EdgeInsets.only(top: five),
        child: const Text(
          registerBusinessText,
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: sixteen, fontWeight: FontWeight.bold),
        ),
      ),
      onPressed: () async {
        if (nameController.text.isNotEmpty) {
          final businessResponse = await _businessRegisterService
              .registerBusiness(nameController.text);
          FocusScope.of(context).unfocus();
          nameController.clear();

          if (businessResponse == 201) {
            if (context.mounted) {
              Navigator.of(context).pushNamed(ScannerScreen.routeName);
            }
          } else {
            if (context.mounted) {
              _handleError(businessResponse, context);
            }
          }
        } else {
          showAlertDialog(context, errorText, errorEmptyNameText);
        }
      },
    );
  }

  void _handleError(int statusCode, BuildContext context) {
    if (statusCode == 401) {
      showTimeOutDialog(context);
    } else if (statusCode == 500) {
      showAlertDialog(context, errorText, errorRegisterBusinessText);
    }
  }
}
