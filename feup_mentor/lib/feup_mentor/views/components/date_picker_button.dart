import 'package:flutter/material.dart';

class DatePickerButton extends StatefulWidget {
  final Function(DateTime) onChanged;
  final DateTime initialValue;

  const DatePickerButton({Key key, this.onChanged, this.initialValue})
      : super(key: key);

  @override
  State<DatePickerButton> createState() => _DatePickerButtonState();
}

class _DatePickerButtonState extends State<DatePickerButton> {
  DateTime _availability = DateTime.now().add(const Duration(days: 7));

  @override
  void initState() {
    super.initState();
    _availability = widget.initialValue;
  }

  void pickDate(BuildContext context) async {
    final DateTime now = DateTime.now();
    final DateTime initialDate = DateTime(now.year, now.month, now.day + 1);

    final DateTime selected = await showDatePicker(
        context: context,
        initialDate: _availability.difference(initialDate).isNegative
            ? initialDate
            : _availability,
        firstDate: initialDate,
        lastDate: DateTime(now.year + 5));

    if (selected != null && selected != _availability) {
      setState(() {
        _availability = selected;
        widget.onChanged(_availability);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8),
        padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
        decoration: BoxDecoration(
            border: Border(
                bottom: BorderSide(
                    color: Theme.of(context).accentColor, width: 2))),
        child: Row(children: [
          Container(
              margin: const EdgeInsets.only(right: 4),
              child: Text(
                  '${_availability.day}/${_availability.month}/${_availability.year}')),
          const Icon(Icons.date_range),
        ]),
      ),
      onTap: () {
        final FocusScopeNode currentFocus = FocusScope.of(context);
        if (!currentFocus.hasPrimaryFocus) {
          currentFocus.unfocus();
        }
        pickDate(context);
        widget.onChanged(_availability);
      },
    );
  }
}
