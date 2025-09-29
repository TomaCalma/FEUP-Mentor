import 'package:flutter/material.dart';

class PrimaryAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;

  const PrimaryAppBar({Key key, this.title}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return AppBar(
        title: Text(title, key: Key('title'),),
        backgroundColor: Colors.white,
        titleTextStyle:
            TextStyle(color: Theme.of(context).accentColor, fontSize: 18),
        iconTheme: IconThemeData(color: Theme.of(context).accentColor));
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
