import 'package:flutter/material.dart';
import 'package:uni/feup_mentor/views/screens/help_screen.dart';
import 'package:uni/feup_mentor/views/screens/main_screen.dart';
import 'package:uni/feup_mentor/views/screens/mentoring_register_screen.dart';
import 'package:flutter_driver/driver_extension.dart';
import 'package:uni/view/theme.dart';

import 'test_screen.dart';

void main() {
  // This line enables the extension
  enableFlutterDriverExtension();

  // Call the `main()` function of your app or call `runApp` with any widget you
  // are interested in testing.
  runApp(App());
}


class App extends StatelessWidget {
  final List<String> routes = const ["MainScreen", "MentorRegisterScreen", "MenteeSearchScreen", "HelpScreen"];
 
  const App({Key key}) : super(key: key);

  @override 
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FEUPMentor',
      theme: applicationLightTheme,
      initialRoute: "/test",
      routes: <String, Widget Function(BuildContext)>{
        "/MainScreen": ((context) => const MainScreen()),
        "/MentorRegisterScreen": ((context) => const MentoringRegisterScreen()),
        "/HelpScreen": ((context) => const HelpScreen()),
        "/test": ((context) => TestScreen(routes: routes))
      },
      debugShowCheckedModeBanner: false,
    );
  }
}