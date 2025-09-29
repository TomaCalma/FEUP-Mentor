// ignore_for_file: lines_longer_than_80_chars

import 'package:flutter/material.dart';

import '../../services/mock_api.dart';
import '../components/primary_button.dart';
import '../components/role_description.dart';
import '../components/spinner.dart';
import '../components/stats_counter.dart';
import 'package:uni/utils/constants.dart' as Constants;

class HomePage extends StatefulWidget {
  const HomePage({Key key}) : super(key: key);

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int mentorCount = 1;
  int menteeCount = 1;
  bool _isLoading = false;

  @override
  void initState() {
    super.initState();
    _isLoading = true;
    MockApi().getMentorAndMenteeCount().then((value) {
      mentorCount = value['mentor_count'];
      menteeCount = value['mentee_count'];
      setIsLoading(false);
    });
  }

  setIsLoading(bool state) {
    setState(() {
      _isLoading = state;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Spinner(
        key: Key("main screen"),
        child: Container(
            margin: const EdgeInsets.only(top: 32, left: 24, right: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    StatsCounter(count: mentorCount, label: 'Mentores'),
                    StatsCounter(count: menteeCount, label: 'Mentorados')
                  ],
                ),
                Container(
                    margin: const EdgeInsets.only(top: 32),
                    child: const Text(
                      'Ès novo na FEUP e precisas de ajuda? Tens disponibilidade para ajuda os novo alunos da FEUP? Então tens o que é preciso para participar neste projeto de mentoria!',
                    )),
                Container(
                    margin: const EdgeInsets.only(top: 32),
                    child: PrimaryButton(
                      key: Key("continue"),
                      text: 'Mais informações',
                      callback: () => Navigator.pushNamed(context, '/' + Constants.help),
                    )),
                Container(
                    margin: const EdgeInsets.only(top: 32),
                    child: Row(children: [
                      const RoleDescription(
                        title: 'Mentor',
                        description:
                            'Cria um perfil de mentor e aceita pedidos de mentoria para começares o teu percurso de mentor.',
                      ),
                      Container(margin: const EdgeInsets.only(left: 24)),
                      const RoleDescription(
                          title: 'Mentorado',
                          description:
                              'Procura estudantes disponíveis para mentorar e pede-lhes mentoria para seres mentorado.')
                    ]))
              ],
            )),
        isLoading: _isLoading);
  }
}
