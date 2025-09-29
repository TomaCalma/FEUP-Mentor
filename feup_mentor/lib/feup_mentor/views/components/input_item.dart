import 'package:flutter/material.dart';

class InputItem extends StatelessWidget {
  final Text label;
  final FormField formInput;

  const InputItem({Key key, this.label, this.formInput}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [label, formInput]);
  }
}
