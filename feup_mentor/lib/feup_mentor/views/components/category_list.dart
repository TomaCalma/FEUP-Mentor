import 'package:flutter/material.dart';

class CategoryList extends StatefulWidget {
  final List<String> initialState;
  final void Function(List<String>) onStateChange;

  const CategoryList(
      {Key key, this.initialState = const [ ], this.onStateChange})
      : super(key: key);

  @override
  State<CategoryList> createState() => _CategoryListState();
}

class _CategoryListState extends State<CategoryList> {
  final List<String> _categories = [
    'Ajuda UCs',
    'Erasmus',
    'Instalações FEUP',
    'Integração',
  ];
  List<String> _selected = [];

  @override
  void initState() {
    super.initState();
    _selected = widget.initialState.toList();
  }

  void toggleSelected(String cat) {
    setState(() {
      _selected.contains(cat) ? _selected.remove(cat) : _selected.add(cat);
      widget.onStateChange(_selected);
      });
  }

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: _categories
          .map((tag) => Container(
              margin: const EdgeInsets.only(right: 8),
              child: InputChip(
                  key: Key(tag),
                  avatar: Icon(
                    _selected.contains(tag) ? Icons.remove : Icons.add,
                    color: Colors.white,
                  ),
                  onPressed: () {
                    toggleSelected(tag);
                  },
                  backgroundColor: _selected.contains(tag)
                      ? Theme.of(context).accentColor
                      : Theme.of(context).accentColor.withAlpha(190),
                  label: Text(
                    tag,
                    style: const TextStyle(color: Colors.white, fontSize: 14),
                  ))))
          .toList(),
    );
  }
}