import 'dart:convert';

import 'package:uni/feup_mentor/models/profile_data.dart';
import 'package:uni/feup_mentor/models/user.dart';

class TestUtils {
  static Map<String, dynamic> getArgs(String user, String mentorProfile)
  {
    Map<String, dynamic> args = {};

    if (user.isNotEmpty)
    {
      args["user"] = User.fromJson(jsonDecode(user));
    }

    if (mentorProfile.isNotEmpty)
    {
      args["mentor profile"] = ProfileData.fromJson(jsonDecode(mentorProfile));
    }
    
    return args.isEmpty ? null : args;
  }
}
