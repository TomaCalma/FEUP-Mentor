import 'dart:convert';

import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';
import 'package:uni/feup_mentor/models/user.dart';

StepDefinitionGeneric setUserStep() {
  return given4<String, String, String, String, FlutterWorld>(
    'I am signed in with the following information: id: {string}, name: {string}, email: {string}, picture: {string}',
    (id, name, email, picture, context) async {
      final locator = find.byValueKey("user");
      final user = User(id, name, email);

      final text = jsonEncode(user.toJson());
      
      await FlutterDriverUtils.enterText(context.world.driver, locator, text);
    },
  );
}
