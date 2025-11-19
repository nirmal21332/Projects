import 'package:flutter/material.dart';

void _insertValue(TextEditingController controller,String value) =>
    controller.text=value+controller.text;

class FormButton extends StatefulWidget {
  const FormButton({super.key,required this.controller,required this.value});

  final String value;
  final TextEditingController controller;

  @override
  State<FormButton> createState() => _FormButtonState();
}

class _FormButtonState extends State<FormButton> {
  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: (){
      _insertValue(widget.controller, widget.value);
      setState(() {

      });
    }, child:Text(widget.value));
  }
}
