import 'package:flutter/material.dart';

class PrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback callback;

  const PrimaryButton({Key key, this.text, this.callback}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        child: Text(text, style: const TextStyle(color: Colors.white)),
        onPressed: callback,
        style: ElevatedButton.styleFrom(
          primary: Theme.of(context).accentColor,
        ));
  }
}
