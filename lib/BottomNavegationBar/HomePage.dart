import 'package:flutter/material.dart';
import 'package:untitled/BottomNavegationBar/HomePageContent.dart';
import 'package:untitled/BottomNavegationBar/ProfilePage.dart';
import 'package:untitled/BottomNavegationBar/SettingsPage.dart';

import 'SearchPage.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _indexNumber = 0;

  String _gettitle(int index) {
    switch (index) {
      case 0:
        return 'الصفحة الرئيسية';
      case 1:
        return 'صفحة البحث';
      case 2:
        return 'صفحة الاعدادات';
      case 3:
        return 'صفحة الحساب';
      default:
        return 'data';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_gettitle(_indexNumber)),
        backgroundColor: Colors.amber,
      ),
      body: IndexedStack(
          index: _indexNumber,
          children: [
            Homepagecontent(),
            Searchpage(),
            Settingspage(),
            Profilepage()
          ]),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _indexNumber,
        onTap: (index) {
          setState(() {
            _indexNumber = index;
          });
        },
        selectedItemColor: Colors.amber,
        unselectedItemColor: Colors.blueGrey,
        items: [
          BottomNavigationBarItem(label: 'الرئيسية', icon: Icon(Icons.home)),
          BottomNavigationBarItem(label: 'البحث', icon: Icon(Icons.search)),
          BottomNavigationBarItem(
            label: 'الاعدادات',
            icon: Icon(Icons.settings),
          ),
          BottomNavigationBarItem(
            label: 'الحساب',
            icon: Icon(Icons.account_box),
          ),
        ],
      ),
    );
  }
}
