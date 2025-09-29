import 'package:flutter/material.dart';
import 'package:uni/feup_mentor/views/components/primary_app_bar.dart';

import '../../models/profile_data.dart';
import '../../models/user.dart';
import '../../services/mock_api.dart';
import '../components/secondary_button.dart';
import '../components/spinner.dart';

class MentorSearchScreen extends StatefulWidget {
  const MentorSearchScreen({Key key}) : super(key: key);

  @override
  State<MentorSearchScreen> createState() => _MentorSearchScreenState();
}

class _MentorSearchScreenState extends State<MentorSearchScreen> {
  bool _isLoading = false;
  bool _firstBuild = true;
  User user;
  List<Map<String, dynamic>> availableMentors = [];

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();

    if (_firstBuild && ModalRoute.of(context).settings.arguments != null) {
      final args =
          ModalRoute.of(context).settings.arguments as Map<String, dynamic>;

      user = args['user'];

      _isLoading = true;
      MockApi()
          .getSearchScreenData(user)
          .then((data) => setData(data['mentors']))
          .whenComplete(() => setIsLoading(false));
    }
    _firstBuild = false;
  }

  setData(List<Map<String, dynamic>> data) {
    availableMentors = data;
  }

  setIsLoading(bool state) {
    setState(() {
      _isLoading = state;
    });
  }

  Widget mentorToCard(Map<String, dynamic> m) {
    final User mentor = m['user'];
    final ProfileData profile = m['profile'];
    final String nMentees = m['mentees'];
    final DateTime availability = profile.availability;
    final bool canRequestMentorship = m['can_request_mentorship'] ?? true;

    return Container(
        margin: const EdgeInsets.only(bottom: 16),
        color: Colors.grey.shade200,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            IntrinsicHeight(
              child:
                  Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Container(
                  margin: const EdgeInsets.only(right: 16),
                  width: 64,
                  height: 64,
                  child: const CircleAvatar(
                    radius: 100,
                    // backgroundImage: AssetImage(
                    //   'images/user.png',
                    // ),
                  ),
                ),
                Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      width: MediaQuery.of(context).size.width * 2 / 5,
                      child: Text(
                        mentor.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    Text(
                      nMentees + '/' + profile.maxMentees + ' mentorados',
                      style: TextStyle(
                          color: int.parse(nMentees) <
                                  int.parse(profile.maxMentees)
                              ? Colors.green
                              : Colors.red),
                    )
                  ],
                ),
              ]),
            ),
            Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Disponível até: ${availability.day}/${availability.month}/${availability.year}',
                      style: TextStyle(color: Colors.grey.shade600),
                    ),
                    SecondaryButton(
                        text: canRequestMentorship
                            ? 'Pedir mentoria'
                            : 'Cancelar pedido',
                        callback: () {
                          setIsLoading(true);
                          MockApi()
                              .requestMentorship(
                                  user, mentor, canRequestMentorship)
                              .then((value) {
                            availableMentors.firstWhere((element) =>
                                    (element['user'] as User).id ==
                                    mentor.id)['can_request_mentorship'] =
                                !canRequestMentorship;
                          }).whenComplete(() => setIsLoading(false));
                        })
                  ],
                )),
            Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                    profile.motivation ?? 'Este mentor não tem motivação.')),
            Wrap(
              spacing: 8,
              alignment: WrapAlignment.start,
              children: profile.categories
                  .map((tag) => Chip(
                      label: Text(tag,
                          style: const TextStyle(color: Colors.white)),
                      backgroundColor: Theme.of(context).accentColor))
                  .toList(),
            )
          ],
        ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: PrimaryAppBar(
          title: 'Procura de mentores',
        ),
        body: Spinner(
            isLoading: _isLoading,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  padding: const EdgeInsets.all(16),
                  width: 100,
                  decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: Theme.of(context).accentColor,
                              width: 2))),
                  child: Text(
                    'Resultados',
                    style: TextStyle(fontSize: 24, color: Colors.grey.shade600),
                  ),
                ),
                Expanded(
                    child: ListView.separated(
                        itemBuilder: (c, i) =>
                            mentorToCard(availableMentors[i]),
                        separatorBuilder: (c, i) => Container(),
                        itemCount: availableMentors.length))
              ],
            )));
  }
}
