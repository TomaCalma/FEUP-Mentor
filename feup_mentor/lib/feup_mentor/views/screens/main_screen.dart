import 'package:flutter/material.dart';
import 'package:flutter_redux/flutter_redux.dart';
import 'package:uni/controller/load_info.dart';
import 'package:uni/view/Pages/general_page_view.dart';

import '../../../model/app_state.dart';
import '../components/primary_app_bar.dart';
import '../../models/user.dart';
import '../pages/home_page.dart';
import '../pages/mentee_page.dart';
import '../pages/mentor_page.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({Key key}) : super(key: key);

  @override
  State<StatefulWidget> createState() => _MainScreenState();
}

class _MainScreenState extends GeneralPageViewState {
  int _selectedItem = 1;
  User user;

  void onItemTapped(int index) {
    setState(() {
      _selectedItem = index;
    });
  }

  @override
  didChangeDependencies() {
    user = loadUser(StoreProvider.of<AppState>(context));
  }

  Widget showIndexPage() {
    Widget page = Container();

    switch (_selectedItem) {
      case 0:
        page = MentorPage(user: user);
        break;
      case 1:
        page = const HomePage();
        break;
      case 2:
        page = MenteePage(user: user);
    }

    return page;
  }

  @override
  Widget getBody(BuildContext context) {
    return showIndexPage();
  }

  @override
  BottomNavigationBar getBottomNavigationBar(BuildContext context)
  {
    return BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Mentor'),
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Início'),
          BottomNavigationBarItem(
              icon: Icon(Icons.people_outline_outlined), label: 'Mentorado')
        ],
        currentIndex: _selectedItem,
        selectedItemColor: Theme.of(context).accentColor,
        onTap: onItemTapped,
      );
  }
}
