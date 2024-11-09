import 'package:flutter/material.dart';
import 'package:scan_product_app/utils/alert_dialog.dart';
import '../models/product.dart';
import '../models/valoration.dart';
import '../services/product_register_service.dart';
import '../utils/constants.dart';
import '../utils/size_config.dart';

class ProductFound extends StatefulWidget {
  static const routeName = '/productFound';

  const ProductFound({Key? key}) : super(key: key);

  @override
  State<ProductFound> createState() => _ProductFoundState();
}

class _ProductFoundState extends State<ProductFound> {
  final TextEditingController _commentsController = TextEditingController();
  bool _fatExcess = false;
  bool _saturatedFatExcess = false;
  bool _sodiumExcess = false;
  bool _sugarExcess = false;
  bool _inExhibition = false;
  bool _onSale = false;
  late Product _product;
  late ProductRegisterService _productRegisterService;

  final double _horizontalPadding = 30;

  @override
  void initState() {
    super.initState();
    _productRegisterService = ProductRegisterService();
  }

  @override
  void dispose() {
    _commentsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig().init(context);
    final screenHeight = SizeConfig.screenHeight;
    final appBarHeight = SizeConfig.appBarHeight;
    final statusBarHeight = SizeConfig.statusBarHeight;
    final paddingTop = SizeConfig.blockSizeVertical * 1.6;

    if (ModalRoute.of(context) != null) {
      final Map<String, dynamic> argument =
          ModalRoute.of(context)!.settings.arguments! as Map<String, dynamic>;
      _product = argument['product'] as Product;
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Registrar producto'),
      ),
      body: SingleChildScrollView(
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minHeight: screenHeight - (appBarHeight + statusBarHeight),
            maxHeight: screenHeight - (appBarHeight + statusBarHeight),
          ),
          child: IntrinsicHeight(
            child: Padding(
              padding: EdgeInsets.only(
                top: paddingTop,
                right: _horizontalPadding,
                left: _horizontalPadding,
              ),
              child: Column(
                children: [
                  _productDisplay(),
                  _valorationCheckboxListTile(),
                  _commentsTextField(),
                  _submitButton('Guardar'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _productDisplay() {
    return Expanded(
      flex: 1,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: EdgeInsets.symmetric(
              horizontal: SizeConfig.blockSizeHorizontal * 3,
            ),
            child: Image(
              height: SizeConfig.blockSizeVertical * 10,
              width: SizeConfig.blockSizeHorizontal * 16,
              image: NetworkImage(
                _product.frontImageUrl != null
                    ? _product.frontImageUrl!
                    : noImageUrl,
              ),
            ),
          ),
          Flexible(
            child: Text(
              _product.name!,
              // 'Ravioles masa de espinaca rellenas de verdura 750g el buen gusto',
              // 'Papas Lays 500g',
              textAlign: TextAlign.left,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _valorationCheckboxListTile() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Exceso de grasas'),
          value: _fatExcess,
          onChanged: (value) => {
            setState(() {
              _fatExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Exceso de grasas saturadas'),
          value: _saturatedFatExcess,
          onChanged: (value) => {
            setState(() {
              _saturatedFatExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Exceso de sodio'),
          value: _sodiumExcess,
          onChanged: (value) => {
            setState(() {
              _sodiumExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('Exceso de azúcares'),
          value: _sugarExcess,
          onChanged: (value) => {
            setState(() {
              _sugarExcess = value!;
            })
          },
        ),
        const Divider(),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('En exhibición'),
          value: _inExhibition,
          onChanged: (value) => {
            setState(() {
              _inExhibition = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: const Text('En promoción'),
          value: _onSale,
          onChanged: (value) => {
            setState(() {
              _onSale = value!;
            })
          },
        ),
      ],
    );
  }

  Expanded _commentsTextField() {
    return Expanded(
      flex: 1,
      child: Align(
        alignment: Alignment.center,
        child: TextField(
          controller: _commentsController,
          textInputAction: TextInputAction.done,
          maxLines: 3,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Comentarios',
          ),
        ),
      ),
    );
  }

  Expanded _submitButton(String buttonText) {
    return Expanded(
      child: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: SizeConfig.screenWidth,
          height: SizeConfig.screenHeight * 0.07,
          child: ElevatedButton(
            onPressed: () async {
              var valoration = Valoration(
                barcode: _product.barcode,
                excessFat: _fatExcess,
                excessSaturatedFat: _saturatedFatExcess,
                excessSodium: _sodiumExcess,
                excessSugar: _sugarExcess,
                onDisplay: _inExhibition,
                onSale: _onSale,
                comments: _commentsController.text,
              );
              var response = await _productRegisterService
                  .registerProductValoration(valoration);
              if (response == 201) {
                Navigator.pop(context);
              } else {
                _handleError(response, context);
              }
            },
            child: Text(
              buttonText,
              style: const TextStyle(fontSize: 25),
            ),
          ),
        ),
      ),
    );
  }

  void _handleError(int statusCode, BuildContext context) {
    if (statusCode == 401) {
      showTimeOutDialog(context);
    } else if (statusCode == 500) {
      showAlertDialog(context, errorText, errorValorationsRegistration);
    }
  }
}
