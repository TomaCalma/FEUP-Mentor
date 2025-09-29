import 'package:flutter/material.dart';

import 'category_list.dart';

class CategoryFormField extends FormField<List<String>> {
  void dummy(List<String> param) {}

  CategoryFormField(
      {Key key,
      FormFieldSetter<List<String>> onSaved,
      List<String> initialValue = const [],
      AutovalidateMode autovalidateMode = AutovalidateMode.disabled})
      : super(
            key: key,
            onSaved: onSaved,
            validator: (selected) => selected.isEmpty
                ? 'Seleciona pelo menos uma categoria de mentoria'
                : null,
            initialValue: initialValue,
            autovalidateMode: autovalidateMode,
            builder: (state) {
              return Column(children: [
                CategoryList(
                    initialState: initialValue,
                    onStateChange: (categories) {
                      state.didChange(categories);
                    }),
                if (state.hasError)
                  Text(
                    state.errorText,
                    key: const Key('category error message'),
                    style: const TextStyle(color: Colors.red),
                  )
              ]);
            });
}
