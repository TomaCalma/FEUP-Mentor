import 'package:flutter/material.dart';

@immutable
class RoleDescription extends StatelessWidget {
  final String title;
  final String description;

  const RoleDescription({Key key, this.title, this.description})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Flexible(
        child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(color: Theme.of(context).accentColor, fontSize: 22),
        ),
        Container(margin: EdgeInsets.only(top: 6), child: Text(description))
      ],
    ));
  }
}
