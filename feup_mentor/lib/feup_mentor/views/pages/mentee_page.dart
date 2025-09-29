import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:uni/controller/load_info.dart';

import 'package:uni/utils/constants.dart' as Constants;
import '../../../model/app_state.dart';
import '../../services/mock_api.dart';
import '../components/secondary_button.dart';
import '../components/spinner.dart';
import '../../models/user.dart';

class MenteePage extends StatefulWidget {
  final User user;
  const MenteePage({Key key, this.user}) : super(key: key);

  @override
  State<MenteePage> createState() => _MenteePageState();
}

class _MenteePageState extends State<MenteePage> {
  User mentor;
  List<User> previousMentors = [];
  bool _isLoading = false;
  File profilePic;

  @override
  void initState() {
    super.initState();
    _isLoading = true;
    MockApi()
        .getMenteePageData(widget.user)
        .then((data) => setPageData(data))
        .whenComplete(() => setIsLoading(false));
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    loadProfilePic(StoreProvider.of<AppState>(context))
        .then((value) => setProfilePic(value));
  }

  setProfilePic(File pic) {
    setState(() {
      profilePic = pic;
    });
  }

  setPageData(Map<String, dynamic> data) {
    setState(() {
      mentor = data['mentor'];
      previousMentors = data['previous_mentors'];
    });
  }

  setIsLoading(bool state) {
    setState(() {
      _isLoading = state;
    });
  }

  Widget userToCard(User user, List<Widget> actions) {
    return Container(
        margin: const EdgeInsets.only(bottom: 4),
        color: Colors.grey.shade200,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Container(
                    margin: const EdgeInsets.only(right: 16),
                    width: 42,
                    height: 42,
                    child: CircleAvatar(
                      radius: 100,
                    ),
                  ),
                  SizedBox(
                      width: MediaQuery.of(context).size.width / 3,
                      child: Text(
                        user.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontSize: 16),
                      ))
                ],
              )
            ],
          ),
          Column(children: [
            Row(mainAxisAlignment: MainAxisAlignment.end, children: actions),
          ])
        ]));
  }

  @override
  Widget build(BuildContext context) {
    return Spinner(
        isLoading: _isLoading,
        child: SingleChildScrollView(
            child: Column(children: [
          Container(
              margin: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        margin: const EdgeInsets.only(right: 16),
                        width: 64,
                        height: 64,
                        child: CircleAvatar(
                          radius: 100,
                          backgroundImage: profilePic == null
                              ? AssetImage('images/user.png')
                              : FileImage(profilePic)
                        ),
                      ),
                      Expanded(
                        child: Text(
                          widget.user.name,
                          style: const TextStyle(fontSize: 20),
                        ),
                      )
                    ],
                  ),
                  Container(
                      margin: const EdgeInsets.only(top: 16),
                      child: SecondaryButton(
                          text: 'Procurar mentores',
                          callback: () => Navigator.pushNamed(
                                  context, '/' + Constants.mentorSearch,
                                  arguments: {
                                    'user': widget.user,
                                    'mentor': mentor
                                  })))
                ],
              )),
          Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).accentColor)),
              child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    iconColor: Theme.of(context).accentColor,
                    textColor: Theme.of(context).accentColor,
                    title: const Text('Mentor atual'),
                    children: [
                      mentor == null
                          ? const Center(
                              child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child: Text('Não tens mentor neste momento.'),
                            ))
                          : userToCard(mentor, [
                              IconButton(
                                iconSize: 32,
                                padding: const EdgeInsets.all(2),
                                icon: Icon(
                                  Icons.chat_outlined,
                                  color: Theme.of(context).accentColor,
                                ),
                                onPressed: () => Navigator.pushNamed(
                                    context, "/" + Constants.chat,
                                    arguments: {"user": mentor}),
                              ),
                            ])
                    ],
                    initiallyExpanded: true,
                  ))),
          Container(
              decoration: BoxDecoration(
                  border: Border.all(color: Theme.of(context).accentColor)),
              child: Theme(
                  data: Theme.of(context)
                      .copyWith(dividerColor: Colors.transparent),
                  child: ExpansionTile(
                    iconColor: Theme.of(context).accentColor,
                    textColor: Theme.of(context).accentColor,
                    title: Text('Mentores anteriores (' +
                        previousMentors.length.toString() +
                        ')'),
                    children: previousMentors.isEmpty
                        ? [
                            const Center(
                                child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 16),
                              child:
                                  Text('Não tens mentores no teu histórico.'),
                            ))
                          ]
                        : previousMentors
                            .map((u) => userToCard(u, [
                                  IconButton(
                                    iconSize: 32,
                                    padding: const EdgeInsets.all(2),
                                    icon: Icon(
                                      Icons.chat_outlined,
                                      color: Theme.of(context).accentColor,
                                    ),
                                    onPressed: () => Navigator.pushNamed(
                                        context, "/" + Constants.chat,
                                        arguments: {"user": u}),
                                  ),
                                ]))
                            .toList(),
                    initiallyExpanded: true,
                  )))
        ])));
  }
}
