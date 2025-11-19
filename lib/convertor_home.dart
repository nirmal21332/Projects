import 'package:beginner_proj/convertor_form/convertor_form.dart';
import 'package:flutter/material.dart';

class ConvertorHome extends StatefulWidget {
  const ConvertorHome({super.key});

  @override
  State<ConvertorHome> createState() => _ConvertorHomeState();
}

class _ConvertorHomeState extends State<ConvertorHome> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Binary to Decimal Converter')),
      body: Builder(
        builder: (BuildContext context) {
          return Padding(padding: EdgeInsets.all(10), child: ConvertorForm());
        },
      ),
    );
  }
}
