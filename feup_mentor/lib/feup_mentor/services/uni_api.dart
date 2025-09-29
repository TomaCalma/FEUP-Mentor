import 'dart:convert';

import 'package:http/http.dart';

import '../models/profile_data.dart';
import '../models/user.dart';

class UniApi {
  static String defaultUrl = 'url.com';

  String baseUrl;

  UniApi() : this.withOptions(defaultUrl);

  UniApi.withOptions(this.baseUrl);

  Future<void> createProfile(ProfileData data) async {
    final response = await post(Uri.http(baseUrl, '/profile'),
        body: jsonEncode(data.toJson()));

    if (response.statusCode != 200) {
      throw Exception('Ocorreu um erro ao criar o perfil.');
    }
  }

  Future<ProfileData> getMentorProfile(User user) async {
    final response = await get(
      Uri.http(baseUrl, '/profile', {'user': user.id}),
    );

    if (response.statusCode != 200) {
      throw Exception('Ocorreu um erro de ligação.');
    }

    final Map<String, dynamic> json =
        jsonDecode(response.body) as Map<String, dynamic>;

    return ProfileData.fromJson(json);
  }

  Future<Map<String, int>> getMentorAndMenteeCount() async {
    final response = await get(
      Uri.http(baseUrl, '/mentors/count'),
    );

    if (response.statusCode != 200) {
      throw Exception('Ocorreu um erro de ligação.');
    }

    final Map<String, int> json = jsonDecode(response.body) as Map<String, int>;

    return json;
  }
}
