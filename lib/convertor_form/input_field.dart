import 'package:flutter/material.dart';

InputDecoration _inputDecoration(context, label) {
  return InputDecoration(
    labelText: label,
    disabledBorder: OutlineInputBorder(
      borderSide: BorderSide(color: Theme.of(context).primaryColor),
      borderRadius: BorderRadius.circular(15),
    ),
  );
}

class InputField extends StatefulWidget {
  final String label;
  final bool readOnly, enabled;
  final Icon icon;
  final Function iconAction;
  final TextEditingController controller;

  InputField({
    required this.label,
    required this.controller,
    required this.icon,
    required this.enabled,
    required this.iconAction,
    required this.readOnly,
  });

  @override
  State<InputField> createState() => _InputFieldState();
}

class _InputFieldState extends State<InputField> {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: <Widget>[
        Expanded(
          child: TextFormField(
            decoration: _inputDecoration(context, widget.label),
            controller: widget.controller,
            readOnly: widget.readOnly,
            enabled: widget.enabled,
          ),
        ),
        IconButton(onPressed:(){
          widget.iconAction();
          setState(() {

          });
        }, icon: widget.icon),
      ],
    );
  }
}
