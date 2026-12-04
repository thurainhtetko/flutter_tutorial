import 'package:flutter/material.dart';
import 'package:tutorial/data/notifier.dart';
import 'package:tutorial/views/pages/home_page.dart';
import 'package:tutorial/views/pages/profile_page.dart';

import 'widgets/navbar_widget.dart';

List<Widget> pages = [HomePage(), ProfilePage()];

class WigeteTree extends StatelessWidget {
  const WigeteTree({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Center(child: Text('Flutter Map'))),
      body: ValueListenableBuilder(
        valueListenable: selectedPageNotifier,
        builder: (context, selectedPage, child) {
          return pages.elementAt(selectedPage);
        }
      ),
      bottomNavigationBar: NavbarWidget(),
    );
  }
}
