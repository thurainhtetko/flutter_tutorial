import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

//statefull
//stateless
//setstate 

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.teal,
          brightness: Brightness.dark,
        ),
      ),
      home: MyHomePage(),
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  int currentIndex = 0;
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
        appBar: AppBar(title: Text('Flutter'), centerTitle: true),
        drawer: Drawer(
          child: DrawerHeader(
            child: Text("Drawer"),
          ),
        ),
        body: currentIndex == 0 ? Center(child: Text('1'),) : Center(child: Text('2'),),
        floatingActionButton: FloatingActionButton(onPressed: () {}, child: Icon(Icons.add),),
        bottomNavigationBar: NavigationBar(
          destinations: [
            NavigationDestination(icon: Icon(Icons.home), label: 'Home'),
            NavigationDestination(icon: Icon(Icons.person), label: 'Profile'),
          ],
          onDestinationSelected: (value) {
            setState(() {
            currentIndex = value;
            });
          },
          selectedIndex: currentIndex,
        ),
      );
  }
}
