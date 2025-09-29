import 'package:flutter/material.dart';
import 'package:uni/feup_mentor/views/components/primary_app_bar.dart';

import '../pages/help_page_one.dart';
import '../pages/help_page_three.dart';
import '../pages/help_page_two.dart';

class HelpScreen extends StatefulWidget {
  const HelpScreen({Key key}) : super(key: key);

  @override
  State<HelpScreen> createState() => _HelpScreenState();
}

class _HelpScreenState extends State<HelpScreen> with TickerProviderStateMixin {
  final _pages = [HelpPageOne(), HelpPageTwo(), HelpPageThree()];
  TabController _tabController;
  PageController _pageController;

  @override
  void initState() {
    _tabController = TabController(initialIndex: 0, length: 3, vsync: this);
    _pageController = PageController(initialPage: 0);
  }

  setPage(p) {
    setState(() {
      _tabController.index = p;
    });
  }

  Color getDotColor(int i) {
    return i == _tabController.index ? Theme.of(context).accentColor : Colors.black;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: PrimaryAppBar(title: 'Mais informações'),
      body: Column(
      key: Key("help page"),
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: PageView(
              controller: _pageController,
              children: _pages,
              onPageChanged: (p) => setPage(p)),
        ),
        Container(
          margin: EdgeInsets.only(bottom: 14),
          child: Center(
          child: TabPageSelector(
            indicatorSize: 8,
            controller: _tabController,
          ),
        )
        )
      ],
    ),
    ) 
    ;
  }
}
