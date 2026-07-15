import 'package:flutter/material.dart';

import 'home_page.dart';
import 'saved_page.dart';
import 'settings_page.dart';

class NavigationPage extends StatefulWidget {
  const NavigationPage({super.key});

  @override
  State<NavigationPage> createState() => _NavigationPageState();
}

class _NavigationPageState extends State<NavigationPage> {

  int currentIndex = 0;

  final pages = const [

    HomePage(),

    SavedPage(),

    SettingsPage(),

  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      body: pages[currentIndex],

      bottomNavigationBar: BottomNavigationBar(

        currentIndex: currentIndex,

        onTap: (index){

          setState(() {

            currentIndex=index;

          });

        },

        items: const [

          BottomNavigationBarItem(

            icon: Icon(Icons.home),

            label: "Home",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.favorite),

            label: "Saved",

          ),

          BottomNavigationBarItem(

            icon: Icon(Icons.settings),

            label: "Settings",

          ),

        ],

      ),

    );

  }
}