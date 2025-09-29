// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';
import 'package:uni/feup_mentor/views/components/primary_app_bar.dart';

import '../../models/profile_data.dart';
import '../../models/user.dart';
import '../../services/mock_api.dart';
import '../components/primary_button.dart';
import '../components/secondary_button.dart';
import '../components/category_form_field.dart';
import '../components/custom_dropdown.dart';
import '../components/date_picker_button.dart';
import '../components/input_item.dart';
import '../components/spinner.dart';

class MentoringRegisterScreen extends StatefulWidget {
  const MentoringRegisterScreen({Key key}) : super(key: key);

  @override
  State<MentoringRegisterScreen> createState() => _MentoringRegisterScreen();
}

class _MentoringRegisterScreen extends State<MentoringRegisterScreen> {
  User user;
  ProfileData data =
      ProfileData(DateTime.now().add(const Duration(days: 7)), [], '1', null);
  bool _firstBuild = true;
  bool _isLoading = false;
  bool _isEdition = false;
  String _error;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_firstBuild && ModalRoute.of(context).settings.arguments != null) {
      final args =
          ModalRoute.of(context).settings.arguments as Map<String, dynamic>;
      if (args['mentor profile'] != null) {
        data = args['mentor profile'];
        user = args['user'];
        _isEdition = true;
      }
    }

    _firstBuild = false;
  }

  setIsLoading(bool state) {
    setState(() {
      _isLoading = state;
    });
  }

  setError(String e) {
    setState(() {
      _error = e;
    });
  }

  showError() {
    return Container(
        margin: const EdgeInsets.only(top: 8),
        child: Text(
          _error ?? '',
          style: const TextStyle(
            color: Colors.red,
          ),
          textAlign: TextAlign.center,
        ));
  }

  @override
  Widget build(BuildContext context) {
    final String title =
        (_isEdition ? 'Edição' : 'Criação') + ' do perfil de mentor';
    final GlobalKey<FormState> formKey = GlobalKey<FormState>();

    return Scaffold(
        appBar: PrimaryAppBar(title: title),
        body: Spinner(
            isLoading: _isLoading,
            child: SingleChildScrollView(
                child: Container(
                    margin: const EdgeInsets.only(top: 24, left: 24, right: 24),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                            margin: const EdgeInsets.only(left: 8, right: 8),
                            child: Form(
                              key: formKey,
                              child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.stretch,
                                  children: <Widget>[
                                    Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 8),
                                        child: const Text(
                                            'Seleciona categorias de ajuda (min. 1):')),
                                    CategoryFormField(
                                      initialValue: data.categories,
                                      onSaved: (val) {
                                        data.categories = val;
                                      },
                                    ),
                                    InputItem(
                                        key: const Key('mentees'),
                                        label: const Text('Max. mentorados:'),
                                        formInput: FormField(
                                            initialValue: data.maxMentees,
                                            onSaved: (val) {
                                              data.maxMentees = val;
                                            },
                                            builder: (state) => CustomDropdown(
                                                initialValue: data.maxMentees,
                                                onChanged: (val) =>
                                                    state.didChange(val)))),
                                    InputItem(
                                        key: const Key('availability'),
                                        label: const Text('Disponível até:'),
                                        formInput: FormField(
                                            initialValue: data.availability,
                                            onSaved: (val) {
                                              data.availability = val;
                                            },
                                            builder: (state) =>
                                                DatePickerButton(
                                                    initialValue:
                                                        data.availability,
                                                    onChanged: (val) =>
                                                        state.didChange(val)))),
                                    Container(
                                        margin: const EdgeInsets.symmetric(
                                            vertical: 12),
                                        child: TextFormField(
                                          key: const Key('motivation'),
                                          maxLength: 200,
                                          minLines: 1,
                                          maxLines: 2,
                                          initialValue: data.motivation,
                                          style: TextStyle(color: Colors.black),
                                          onSaved: (val) {
                                            data.motivation = val;
                                          },
                                          decoration: InputDecoration(
                                              fillColor: Colors.grey.shade200,
                                              filled: true,
                                              border:
                                                  const UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color: Colors.grey,
                                                          width: 3)),
                                              focusedBorder:
                                                  UnderlineInputBorder(
                                                      borderSide: BorderSide(
                                                          color:
                                                              Theme.of(context)
                                                                  .accentColor,
                                                          width: 2,
                                                          style: BorderStyle
                                                              .solid)),
                                              hintText:
                                                  'Motivação para ser mentor',
                                              labelStyle: TextStyle(color: Colors.black),
                                              labelText: 'Motivação (opcional)',
                                              counterStyle: TextStyle(color: Colors.black54),
                                              floatingLabelStyle: TextStyle(
                                                  color: Theme.of(context)
                                                      .accentColor)),
                                          validator: ((value) => value ==
                                                      null ||
                                                  value.length > 200
                                              ? 'O limite de carateres da motivação é 200.'
                                              : null),
                                        )),
                                    PrimaryButton(
                                        key: const Key('save changes'),
                                        text: _isEdition
                                            ? 'Guardar alterações'
                                            : 'Criar perfil',
                                        callback: () {
                                          if (!formKey.currentState
                                              .validate()) {
                                            return;
                                          }

                                          formKey.currentState.save();
                                          setIsLoading(true);
                                          // UniApi()
                                          MockApi()
                                              .createMentorProfile(user, data)
                                              .then((value) {
                                                Navigator.pop(context, data);
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(SnackBar(
                                                        content: Text(
                                                            _isEdition
                                                                ? 'Perfil de mentor editado com sucesso!'
                                                                : 'Perfil de mentor criado com sucesso!',
                                                            key: const Key(
                                                                'snackbar message'))));
                                              })
                                              .catchError((e) => setError(e))
                                              .whenComplete(() {
                                                setIsLoading(false);
                                              });
                                        }),
                                    SecondaryButton(
                                        key: const Key('cancel'),
                                        text: 'Cancelar',
                                        callback: () =>
                                            Navigator.pop(context, null)),
                                    showError()
                                  ]),
                            ))
                      ],
                    )))));
  }
}
