import 'package:aura_track/models/music_data_model.dart';
import 'package:aura_track/modules/layouts/home_layout.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../screens/my_music_screen.dart';

class MusicLibraryLayout extends StatefulWidget {
  const MusicLibraryLayout({super.key});

  @override
  State<MusicLibraryLayout> createState() => _MusicLibraryLayoutState();
}

class _MusicLibraryLayoutState extends State<MusicLibraryLayout> {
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Gap(40),
            Padding(
              padding: const EdgeInsets.only(left: 14),
              child: GestureDetector(
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeLayout()),
                  );
                },
                child: Icon(
                  Icons.arrow_back_ios,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            ),
            Gap(10),
            Center(
              child: Column(
                children: [
                  Text(
                    'My Library',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.purple, // The core text color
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
                        MaterialPageRoute(
                          builder: (context) => MyMusicScreen(
                            list: quranDataList,
                            index: 0,
                            isPlaying: false,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: 200,
                      height: 200,
                      margin: EdgeInsets.symmetric(
                        vertical: 65,
                        horizontal: 35,
                      ),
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
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image(
                          image: AssetImage(
                            'assets/images/اَلْقُرْآن اَلْكَرِيم.png',
                          ),
                          width: 200,
                          height: 200,
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => MyMusicScreen(
                            list: musicData,
                            index: 0,
                            isPlaying: false,
                          ),
                        ),
                      );
                    },
                    child: Container(
                      width: 200,
                      height: 200,
                      margin: EdgeInsets.symmetric(
                        vertical: 35,
                        horizontal: 35,
                      ),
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
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image(
                          image: AssetImage('assets/images/Note Music.png'),
                          fit: BoxFit.cover,
                          width: 200,
                          height: 200,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
