import 'package:flutter/material.dart';
import 'package:product_scan/utils/size_config.dart';

class ProductRegister extends StatefulWidget {
  static const routeName = '/productRegister';

  const ProductRegister({Key? key}) : super(key: key);

  @override
  State<ProductRegister> createState() => _ProductRegisterState();
}

class _ProductRegisterState extends State<ProductRegister> {
  TextEditingController _commentsController = new TextEditingController();
  bool _fatExcess = false;
  bool _saturatedFatExcess = false;
  bool _sodiumExcess = false;
  bool _sugarExcess = false;
  bool _inExhibition = false;
  bool _onSale = false;

  final double _horizontalPadding = 30;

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

    return Scaffold(
      appBar: AppBar(
        title: Text('Registrar producto'),
      ),
      body: LayoutBuilder(
        builder: (context, constraint) {
          return SingleChildScrollView(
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
                      productDisplay(),
                      valorationCheckboxListTile(),
                      commentsTextField(),
                      submitButton(),
                    ],
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget productDisplay() {
    return Expanded(
      flex: 1,
      child: Container(
        // padding: EdgeInsets.symmetric(vertical: SizeConfig.blockSizeVertical),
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
                  'https://flutter.github.io/assets-for-api-docs/assets/widgets/owl.jpg',
                ),
              ),
            ),
            Container(
              child: const Text(
                'Producto encontrado',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget valorationCheckboxListTile() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('Exceso de grasas'),
          value: _fatExcess,
          onChanged: (value) => {
            setState(() {
              _fatExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('Exceso de grasas saturadas'),
          value: _saturatedFatExcess,
          onChanged: (value) => {
            setState(() {
              _saturatedFatExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('Exceso de sodio'),
          value: _sodiumExcess,
          onChanged: (value) => {
            setState(() {
              _sodiumExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('Exceso de azúcares'),
          value: _sugarExcess,
          onChanged: (value) => {
            setState(() {
              _sugarExcess = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('En exhibición'),
          value: _inExhibition,
          onChanged: (value) => {
            setState(() {
              _inExhibition = value!;
            })
          },
        ),
        CheckboxListTile(
          controlAffinity: ListTileControlAffinity.leading,
          title: Text('En promoción'),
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

  Expanded commentsTextField() {
    return Expanded(
      flex: 1,
      child: Align(
        alignment: Alignment.center,
        child: Container(
          // padding: EdgeInsets.only(top: SizeConfig.blockSizeVertical),
          // padding: EdgeInsets.symmetric(vertical: SizeConfig.blockSizeVertical),
          child: TextField(
            controller: _commentsController,
            maxLines: 3,
            decoration: const InputDecoration(
              border: const OutlineInputBorder(),
              labelText: 'Comentarios',
            ),
          ),
        ),
      ),
    );
  }

  Expanded submitButton() {
    return Expanded(
      child: Align(
        alignment: Alignment.center,
        child: SizedBox(
          width: SizeConfig.screenWidth,
          height: SizeConfig.screenHeight * 0.07,
          child: Container(
            child: ElevatedButton(
              onPressed: () {},
              child: Container(
                child: Text(
                  'Guardar',
                  style: TextStyle(fontSize: 25),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
