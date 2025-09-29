import 'dart:convert';
import 'dart:developer';
import 'dart:math';

import '../models/profile_data.dart';
import '../models/user.dart';

class MockApi {
  MockApi();

  MockApi.withOptions(String str);

  Future<void> createMentorProfile(User user, ProfileData data) async {
    return Future.delayed(const Duration(seconds: 2));
  }

  Future<ProfileData> getMentorProfile(User user) async {
    return Future.delayed(
        const Duration(seconds: 1),
        () => ProfileData(
            DateTime.utc(2023), const ["Erasmus"], "3", "Hello World!"));
  }

  Future<Map<String, int>> getMentorAndMenteeCount() async {
    return Future.delayed(
        const Duration(seconds: 1),
        () => {
              "mentor_count": Random().nextInt(1900) + 100,
              "mentee_count": Random().nextInt(1900) + 100
            });
  }

  Future<Map<String, dynamic>> getMentorPageData(User user) async {
    return Future.delayed(
        const Duration(seconds: 1),
        () => {
              "mentor_profile": ProfileData(
                  DateTime(2023, 5, 3), ["Ajuda UCs"], "3", "Hello World!"),
              "mentorship_requests": [
                User(
                  "202300005",
                  "Mentor request example",
                  "",
                ),
                User(
                  "202300004",
                  "Mentor request with a very long name example",
                  "",
                )
              ],
              "mentees": [
                User(
                  "202300001",
                  "Mentee example 1",
                  "",
                ),
                User(
                  "202300002",
                  "Mentee example 2",
                  "",
                ),
                User(
                  "202300003",
                  "Mentee example with a very long name",
                  "",
                )
              ]
            });
  }

  Future<bool> answerMentorshipRequest(
      String mentor, String requester, bool isAccept) {
    return Future.delayed(const Duration(seconds: 1), () => true);
  }

  Future<Map<String, dynamic>> getMenteePageData(User user) async {
    return Future.delayed(
        const Duration(seconds: 1),
        () => {
              "mentor": User(
                "202300005",
                "Mentor example",
                "",
              ),
              "previous_mentors": [
                User(
                  "202300005",
                  "Previous mentor example",
                  "",
                ),
                User(
                  "202300004",
                  "Another previous mentor with a very long name example",
                  "",
                )
              ],
            });
  }

  Future<Map<String, dynamic>> getSearchScreenData(User user) async {
    return Future.delayed(
        const Duration(seconds: 1),
        () => {
              "mentors": [
                {
                  "user": User(
                    "202300003",
                    "Another Mentor example",
                    "",
                  ),
                  "profile": ProfileData(DateTime(2023, 5, 3),
                      ["Ajuda UCs", "Integração"], "3", "Hello World!"),
                  "mentees": "3"
                },
                {
                  "user": User(
                    "202300004",
                    "Mentor example with a long name",
                    "",
                  ),
                  "profile": ProfileData(DateTime(2022, 10, 5), ["Erasmus"],
                      "3", "Hello, I want to mentor!"),
                  "mentees": "2"
                },
                {
                  "user": User(
                    "202300005",
                    "Mentor example",
                    "",
                  ),
                  "profile": ProfileData(
                      DateTime(2024, 11, 7),
                      [
                        "Ajuda UCs",
                        "Erasmus",
                        "Integração",
                        "Instalações FEUP"
                      ],
                      "3",
                      "I guess I'm willing to mentor."),
                  "mentees": "2"
                },
              ]
            });
  }

  Future<bool> requestMentorship(User user, User mentor, bool isRequest) {
    return Future.delayed(const Duration(seconds: 1), () => true);
  }
}
