import 'package:flutter/material.dart';

class Spinner extends StatelessWidget {
  final Widget child;
  final bool isLoading;

  const Spinner({Key key, this.child, this.isLoading}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return !isLoading
        ? child
        : Stack(children: [
            Opacity(
              opacity: 0.3,
              child: child,
            ),
            Center(
                child: CircularProgressIndicator(
                    color: Theme.of(context).accentColor))
          ]);
  }
}
