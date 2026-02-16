import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../constant/constants.dart';
import '../screens/favorite_screen.dart';
import 'music_library_layout.dart';

class HomeLayout extends StatefulWidget {
  const HomeLayout({super.key});

  @override
  State<HomeLayout> createState() => _HomeLayoutState();
}

class _HomeLayoutState extends State<HomeLayout> with TickerProviderStateMixin {
  final Color neonColor = Colors.cyanAccent;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(colors: [Colors.red, Colors.deepOrange]),
        ),
        child: Column(
          children: [
            Gap(60),
            Text(
              'Aura Track',
              style: TextStyle(
                fontSize: 40,
                fontWeight: FontWeight.bold,
                color: Colors.blueAccent.shade700, // The core text color
                shadows: [
                  // Inner glow
                  Shadow(
                    color: neonColor.withOpacity(0.5),
                    blurRadius: 5,
                    offset: Offset(0, 0),
                  ),
                  // Main glow
                  Shadow(
                    color: neonColor,
                    blurRadius: 20,
                    offset: Offset(0, 0),
                  ),
                  // Outer glow for more spread
                  Shadow(
                    color: neonColor.withOpacity(0.7),
                    blurRadius: 40,
                    offset: Offset(0, 0),
                  ),
                ],
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => MusicLibraryLayout()),
                );
              },
              child: Container(
                width: 200,
                height: 200,
                margin: EdgeInsets.symmetric(vertical: 65, horizontal: 35),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      Colors.purple.shade900,
                      Colors.purple.shade700,
                      Colors.purple.shade500,
                      Colors.purple.shade300,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.5),
                      blurRadius: 5,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.deepPurple,
                      blurRadius: 20,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.deepPurple.withOpacity(0.7),
                      blurRadius: 40,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.my_library_music_outlined,
                  size: 150,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
            GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        FavoriteScreen(list: favoriteList, index: 0),
                  ),
                );
              },
              child: Container(
                width: 200,
                height: 200,
                margin: EdgeInsets.symmetric(vertical: 35, horizontal: 35),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  gradient: LinearGradient(
                    begin: Alignment.topRight,
                    end: Alignment.bottomLeft,
                    colors: [
                      Colors.grey.shade700,
                      Colors.grey.shade500,
                      Colors.grey.shade300,
                      Colors.grey.shade100,
                    ],
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blueGrey.withOpacity(0.5),
                      blurRadius: 5,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.blueGrey,
                      blurRadius: 20,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                    BoxShadow(
                      color: Colors.blueGrey.withOpacity(0.7),
                      blurRadius: 40,
                      offset: Offset(0, 0),
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Icon(
                  Icons.favorite,
                  size: 150,
                  color: Colors.red.shade700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
