import 'package:flutter/material.dart';
import 'package:flutter_project/widget/bottom_bar.dart';
import 'package:flutter_project/screen/home_screen.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "mNetflix",

      home: DefaultTabController(
        length: 4,
        child: Scaffold(
          body: TabBarView(
            physics: NeverScrollableScrollPhysics(), // 스크롤해도 밀리지 않도록
            children: <Widget>[
              HomeScreen(),
              Container(child: Center(child: Text('search'))),
              Container(child: Center(child: Text('saved'))),
              Container(child: Center(child: Text('more'))),
            ],
          ),
          bottomNavigationBar: Bottom(),
        ),
      ),
    );
  }
}
