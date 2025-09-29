import 'package:uni/model/entities/profile.dart';

class User
{
  final String id;
  final String name;
  final String email;

  User(this.id, this.name, this.email);

  User.fromProfile(Profile user) :
    id = getIdFromEmail(user.email),
    name = user.name,
    email = user.email;

  User.fromJson(Map<String, dynamic> json) :
    id = json['id'],
    name = json['name'],
    email = json['email'];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'email': email
    };
  }

  static String getIdFromEmail(String email) {
    return email.split('@').first.substring(2);
  }

}