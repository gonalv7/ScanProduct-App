import 'package:flutter/material.dart';

class PasswordField extends StatefulWidget {
  final String? labelText;
  final String? hintText;
  final FocusNode? focusNode;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;
  final bool filled;
  final Icon? icon;
  final bool enabled;
  final TextInputAction textInputAction;
  final Function(String)? onFieldSubmitted;

  PasswordField({
    this.labelText,
    this.hintText,
    this.focusNode,
    this.controller,
    this.validator,
    this.onSaved,
    this.filled = false,
    this.icon,
    this.enabled = true,
    this.textInputAction = TextInputAction.done,
    this.onFieldSubmitted,
  });

  @override
  _PasswordFieldState createState() => _PasswordFieldState();
}

class _PasswordFieldState extends State<PasswordField> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      // initialValue: 'Test@123',
      controller: widget.controller,
      obscureText: _obscureText,
      focusNode: widget.focusNode,
      onFieldSubmitted: widget.onFieldSubmitted,
      decoration: InputDecoration(
        filled: widget.filled,
        icon: widget.icon,
        labelText: widget.labelText,
        hintText: widget.hintText,
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
      validator: widget.validator,
      onSaved: widget.onSaved,
      enabled: widget.enabled,
      textInputAction: widget.textInputAction,
    );
  }
}
