import 'package:beginner_proj/convertor.dart';
import 'package:beginner_proj/convertor_form/form_button_bar.dart';
import 'package:beginner_proj/convertor_form/input_field.dart';
import 'package:beginner_proj/show_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Convertor convertor = Convertor();

TextEditingController _binaryController = TextEditingController();
TextEditingController _decimalController = TextEditingController();

void _reset() {
  _binaryController.text = '';
  _decimalController.text = '';
}

void _copyDecimal(BuildContext context) {
  if (_decimalController.text.isEmpty)
    return showAlertDialog(context, 'No value to copy!');

  Clipboard.setData(ClipboardData(text: _decimalController.text));
  return showAlertDialog(context, 'Decimal copied to clipboard');
}

void Function(String) _convert = (input) {

  if (input.isEmpty) {
    _binaryController.text = '0';
  }
  _decimalController.text = convertor.bin2dec(input).toString();
};

class ConvertorForm extends StatefulWidget {
  const ConvertorForm({super.key});

  @override
  State<ConvertorForm> createState() => _ConvertorFormState();
}

class _ConvertorFormState extends State<ConvertorForm> {

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    setState(() {

    });
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      child: Column(
        children: <Widget>[
          InputField(
            label: 'Binary',
            controller: _binaryController,
            icon: Icon(Icons.close),
            enabled: false,
            iconAction: () => _reset(),
            readOnly: true,
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.02),

          InputField(
            label: 'Decimal',
            controller: _decimalController,
            icon: Icon(Icons.content_copy),
            enabled: false,
            iconAction: (){
              _copyDecimal(context);
            },
            readOnly: true,
          ),

          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          FormButtonBar(_binaryController),
          SizedBox(height: MediaQuery.of(context).size.height * 0.02),
          ElevatedButton(
            onPressed: () => _convert(_binaryController.text),
            child: Text('convert!'),
          ),
        ],
      ),
    );
  }
}
