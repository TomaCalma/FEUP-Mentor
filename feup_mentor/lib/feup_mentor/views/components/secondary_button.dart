import 'package:flutter/material.dart';

class SecondaryButton extends StatelessWidget {
  final String text;
  final VoidCallback callback;

  const SecondaryButton({Key key, this.text, this.callback}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        child:
            Text(text, style: TextStyle(color: Theme.of(context).accentColor)),
        onPressed: callback,
        style: ElevatedButton.styleFrom(
            primary: Colors.white,
            side: BorderSide(color: Theme.of(context).accentColor, width: 1)));
  }
}
