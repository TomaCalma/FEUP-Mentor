import 'package:flutter/material.dart';

class StatsCounter extends StatelessWidget {
  final int count;
  final String label;

  const StatsCounter({Key key, this.count, this.label}) : super(key: key);

  @override
  Widget build(BuildContext context) => Column(children: <Widget>[
        Text(
          count.toString(),
          style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w300),
        ),
        Text(label,
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w300))
      ]);
}
