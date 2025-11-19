import 'package:beginner_proj/convertor_form/form_button.dart';
import 'package:beginner_proj/show_alert_dialog.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

final TextEditingController _binaryController = TextEditingController();
final RegExp _containsNonBinary = RegExp(r'[^01]');

void _deleteValue() {
  final text = _binaryController.text;
  if (text.isEmpty) return;
  // remove last character (backspace behaviour)
  _binaryController.text = text.substring(0, text.length - 1);
}

Future<void> _pasteToBinary(BuildContext context) async {
  final ClipboardData? data = await Clipboard.getData('text/plain');
  final String pasted = (data?.text ?? '').trim();

  if (pasted.isEmpty) {
    // nothing to paste — do nothing (or optionally show a message)
    return;
  }

  if (pasted.indexOf(_containsNonBinary) != -1) {
    // found a character that is NOT 0 or 1
    return showAlertDialog(
      context,
      'Input MUST be only 0\'s and 1\'s\r\n\r\nYou tried to enter: $pasted',
    );
  }

  _binaryController.text = pasted;
}

class FormButtonBar extends StatelessWidget {
  final TextEditingController binaryController;

  FormButtonBar(this.binaryController);

  @override
  Widget build(BuildContext context) {
    final _binaryController = binaryController;
    return Column(
      children: <Widget>[
        Text('Enter a binary number:'),
        ButtonBar(
          alignment: MainAxisAlignment.spaceEvenly,
          buttonMinWidth: MediaQuery.of(context).size.width * 0.24,
          children: <Widget>[
            Container(
              child: ElevatedButton.icon(
                onPressed: () => _pasteToBinary(context),
                label: Text('paste'),
                icon: Icon(Icons.content_copy),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.blue),
              ),
            ),
            FormButton(controller: _binaryController, value: '0'),
            FormButton(controller: _binaryController, value: '1'),
            IconButton(onPressed: _deleteValue, icon: Icon(Icons.backspace)),
          ],
        ),
      ],
    );
  }
}
