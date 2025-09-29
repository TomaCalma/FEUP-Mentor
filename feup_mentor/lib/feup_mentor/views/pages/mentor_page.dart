import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';

import 'package:uni/utils/constants.dart' as Constants;
import '../../../controller/load_info.dart';
import '../../../model/app_state.dart';
import '../../models/profile_data.dart';
import '../../services/mock_api.dart';
import '../components/secondary_button.dart';
import '../components/spinner.dart';
import '../../models/user.dart';

class MentorPage extends StatefulWidget {
  final User user;

  const MentorPage({Key key, this.user}) : super(key: key);

  @override
  State<MentorPage> createState() => _MentorPageState();
}

class _MentorPageState extends State<MentorPage> {
  ProfileData mentorProfile;
  List<User> mentorshipRequests = [];
  List<User> mentees = [];
  bool _isLoading = false;
  File profilePic;

  @override
  void initState() {
    super.initState();
    _isLoading = true;
    MockApi()
        .getMentorPageData(widget.user)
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
      mentorProfile = data['mentor_profile'];
      mentorshipRequests = data['mentorship_requests'];
      mentees = data['mentees'];
    });
  }

  setMentorProfile(ProfileData p) {
    if (p != null) {
      setState(() {
        mentorProfile = p;
      });
    }
  }

  setIsLoading(bool state) {
    setState(() {
      _isLoading = state;
    });
  }

  answerRequest(String id, bool isAccept) {
    setIsLoading(true);
    MockApi().answerMentorshipRequest(widget.user.id, id, isAccept).then((r) {
      final User u = mentorshipRequests.firstWhere((e) => e.id == id);
      mentorshipRequests.remove(u);
      if (isAccept) {
        mentees.add(u);
      }
    }).onError((error, stackTrace) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
          content: Text('Ocooreu um erro na ligação ao servidor.',
              key: Key('error_snackbar'))));
    }).whenComplete(() => setIsLoading(false));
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
                    child: const CircleAvatar(
                      radius: 100,
                      // backgroundImage: AssetImage(
                      //   'images/user.png',
                      // ),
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
                        margin: EdgeInsets.only(right: 16),
                        width: 64,
                        height: 64,
                        child: CircleAvatar(
                          radius: 100,
                          backgroundImage: profilePic == null
                            ? AssetImage('images/user.png')
                            : FileImage(profilePic),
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
                          text: (mentorProfile == null ? 'Criar' : 'Editar') +
                              ' perfil',
                          callback: () => Navigator.pushNamed(
                                  context, '/' + Constants.profileCreation,
                                  arguments: {'mentor profile': mentorProfile})
                              .then((p) => setMentorProfile(p as ProfileData))))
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
                    title: Text('Pedidos de mentoria (' +
                        mentorshipRequests.length.toString() +
                        ')'),
                    children: mentorshipRequests
                        .map((i) => userToCard(i, [
                              IconButton(
                                iconSize: 32,
                                padding: const EdgeInsets.all(2),
                                icon: const Icon(
                                  Icons.check,
                                  color: Colors.green,
                                ),
                                onPressed: () => answerRequest(i.id, true),
                              ),
                              IconButton(
                                iconSize: 32,
                                padding: const EdgeInsets.all(2),
                                icon: const Icon(
                                  Icons.clear,
                                  color: Colors.red,
                                ),
                                onPressed: () => answerRequest(i.id, false),
                              )
                            ]))
                        .toList(),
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
                    title:
                        Text('Mentorados (' + mentees.length.toString() + ')'),
                    children: mentees.map((i) => userToCard(i, [])).toList(),
                    initiallyExpanded: true,
                  )))
        ])));
  }
}
