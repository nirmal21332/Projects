import 'package:flutter/material.dart';

Function(BuildContext, String) _showAlertDialog = (context, message) {
  final AlertDialog alert = AlertDialog(
    content: Text(message),
    actions: <Widget>[CloseButton()],
    title: Icon(Icons.warning, color: Colors.amber[700]),
  );
  return showDialog(context: context, builder: (context) => alert);
};

get showAlertDialog {
  return _showAlertDialog;
}
