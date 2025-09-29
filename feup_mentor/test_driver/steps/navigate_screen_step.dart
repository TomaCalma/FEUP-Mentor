import 'package:flutter_driver/flutter_driver.dart';
import 'package:flutter_gherkin/flutter_gherkin.dart';
import 'package:gherkin/gherkin.dart';

StepDefinitionGeneric navigateScreenStep() {
  return given1<String, FlutterWorld>(
    'I navigate to {string}',
      (route, context) async {
        final key = route.replaceAll(" ", "");
        final locator = find.byValueKey(key);

        await FlutterDriverUtils.tap(context.world.driver, locator);
      },
  );
}
