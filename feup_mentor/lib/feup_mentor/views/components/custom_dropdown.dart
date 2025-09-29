import 'package:flutter/material.dart';

class CustomDropdown extends StatefulWidget {
  final Function(String) onChanged;
  final String initialValue;

  const CustomDropdown({Key key, this.onChanged, this.initialValue = '1'})
      : super(key: key);

  @override
  State<CustomDropdown> createState() => _CustomDropdownState();
}

class _CustomDropdownState extends State<CustomDropdown> {
  String _maxMentees = '1';

  @override
  void initState() {
    super.initState();
    _maxMentees = widget.initialValue;
  }

  void changeMaxMentees(String val) {
    setState(() {
      _maxMentees = val;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DropdownButton<String>(
      value: _maxMentees,
      style: TextStyle(color: Colors.black),
      items: <String>['1', '2', '3', '4', '5']
          .map<DropdownMenuItem<String>>(((String e) =>
              DropdownMenuItem<String>(child: Text(e), value: e)))
          .toList(),
      onChanged: (value) {
        changeMaxMentees(value);
        widget.onChanged(value);
      },
      underline: Container(height: 2, color: Theme.of(context).accentColor),
    );
  }
}
