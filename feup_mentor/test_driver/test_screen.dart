import 'package:flutter/material.dart';

import 'test_utils.dart';

class TestScreen extends StatefulWidget {
  final List<String> routes;

  const TestScreen({Key key, this.routes}) : super(key: key);

  @override
  State<TestScreen> createState() => _TestScreenState();
}

class _TestScreenState extends State<TestScreen> {
  Map<String, dynamic> args = {};
  String mentorProfile = "";
  String user = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        body: Column(children: [
      TextField(key: const Key("user"), controller: TextEditingController(text: user)),
      TextField(key: const Key("mentor profile"), onChanged: (str) {
          mentorProfile = str;
      },),
      ...widget.routes.map((r) => ElevatedButton(
          key: Key(r),
          onPressed: () { Navigator.pushNamed(context, "/$r", arguments: TestUtils.getArgs(user, mentorProfile)); },
          child: Text(r)))
    ]));
  }
}
