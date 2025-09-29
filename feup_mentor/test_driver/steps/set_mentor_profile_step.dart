import 'dart:convert';

import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';
import 'package:uni/feup_mentor/models/profile_data.dart';

StepDefinitionGeneric setMentorProfileStep() {
  return given4<String, String, String, String, FlutterWorld>(
    'I have a mentor profile with the following information: availability: {string}, categories: {string}, maxMentees: {string}, motivation: {string}',
    (inputDate, inputCat, maxMentees, motivation, context) async {
      final locator = find.byValueKey("mentor profile");

      final availability = inputDate
          .split("/")
          .map((v) => int.parse(v))
          .toList()
          .reversed
          .toList();
      final categories = inputCat.split(":");

      final profile = ProfileData(
          DateTime(availability[0], availability[1], availability[2]),
          categories,
          maxMentees,
          motivation);

      final text = jsonEncode(profile.toJson());

      await FlutterDriverUtils.enterText(context.world.driver, locator, text);
    },
  );
}
