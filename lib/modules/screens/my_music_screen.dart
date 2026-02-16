import 'package:audioplayers/audioplayers.dart';
import 'package:aura_track/modules/screens/play_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../constant/constants.dart';
import '../../models/music_data_model.dart';
import '../layouts/music_library_layout.dart';

class MyMusicScreen extends StatefulWidget {
  const MyMusicScreen({
    super.key,
    required this.list,
    required this.index,
    required this.isPlaying,
  });
  final bool isPlaying;
  final List<MusicDataMusic> list;
  final int index;

  @override
  State<MyMusicScreen> createState() => _MyMusicScreenState();
}

class _MyMusicScreenState extends State<MyMusicScreen>
    with TickerProviderStateMixin {
  late bool isPlay;
  late MusicDataMusic currentMusic;
  bool isFirstTime = true;
  AudioPlayer audioPlayer = AudioPlayer();

  late final AnimationController _animationController;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    isPlay = widget.isPlaying;
    currentMusic = widget.list[widget.index];
    _animationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    );
  }

  @override
  Widget build(BuildContext context) {
    if (isPlay) {
      _animationController.repeat();
    } else {
      _animationController.stop();
    }
    return Scaffold(
      body: Stack(
        children: [
          Container(
            height: 240,
            width: MediaQuery.of(context).size.width,
            padding: const EdgeInsets.all(30),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
                colors: [Colors.lime, Colors.yellowAccent],
              ),
            ),
            child: RotationTransition(
              turns: _animation,
              child: Container(
                height: 240,
                width: MediaQuery.of(context).size.width,
                decoration: BoxDecoration(
                  color: Colors.cyanAccent,
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(widget.list[widget.index].imageUrl),
                    fit: BoxFit.scaleDown,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 10,
                      offset: const Offset(0, 5),
                      spreadRadius: 5,
                    ),
                  ],
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    audioPlayer.stop();
                  });
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MusicLibraryLayout(),
                    ),
                  );
                },
                child: const Icon(
                  Icons.arrow_back_ios,
                  size: 30,
                  color: Colors.purple,
                ),
              ),
            ),
          ),
          Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
              child: GestureDetector(
                onTap: () {
                  setState(() {
                    currentMusic.isFavorite = !currentMusic.isFavorite;
                    if (currentMusic.isFavorite) {
                      favoriteList.add(widget.list[widget.index]);
                    } else if (currentMusic.isFavorite == false &&
                        favoriteList.contains(currentMusic)) {
                      favoriteList.remove(currentMusic);
                    }
                  });
                },
                child: Icon(
                  Icons.favorite,
                  size: 30,
                  color: currentMusic.isFavorite ? Colors.red : Colors.white,
                ),
              ),
            ),
          ),
          Positioned(
            top: 150,
            child: Padding(
              padding: const EdgeInsets.all(7.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    widget.list[widget.index].musicName,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  Text(
                    widget.list[widget.index].singerName,
                    style: TextStyle(fontSize: 15, fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
          ),
          Positioned(
            top: 220,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Container(
                  height: MediaQuery.of(context).size.height - 220,
                  width: MediaQuery.of(context).size.width,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(15),
                      topRight: Radius.circular(15),
                    ),
                    gradient: LinearGradient(
                      begin: Alignment.topRight,
                      end: Alignment.bottomLeft,
                      colors: [
                        Colors.purple.shade900,
                        Colors.purple.shade700,
                        Colors.purple.shade500,
                        Colors.purple.shade300,
                        Colors.pink.shade300,
                        Colors.pink.shade500,
                        Colors.pink.shade700,
                        Colors.pink.shade900,
                      ],
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'PLAYLIST',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                      const Gap(10),
                      Expanded(
                        child: ListView.separated(
                          itemBuilder: (context, index) => Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    audioPlayer.stop();
                                  });
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PlayMusicScreen(
                                        list: widget.list,
                                        index: index,
                                        onFavoriteScreen: false,
                                      ),
                                    ),
                                  );
                                },
                                child: Row(
                                  children: [
                                    Container(
                                      width: 65,
                                      height: 65,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(10),
                                        image: DecorationImage(
                                          image: AssetImage(
                                            widget.list[index].imageUrl,
                                          ),
                                          fit: BoxFit.cover,
                                        ),
                                      ),
                                    ),
                                    Gap(20),
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          widget.list[index].musicName,
                                          style: TextStyle(
                                            fontSize: 15,
                                            color: Colors.white,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                        Text(
                                          widget.list[index].singerName,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: Colors.white,
                                            fontWeight: FontWeight.w500,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Spacer(),
                              GestureDetector(
                                onTap: () {
                                  if (widget.list[index].isFavorite) {
                                    setState(() {
                                      if (favoriteList.contains(
                                        widget.list[index],
                                      )) {
                                        widget.list[index].isFavorite = false;
                                        favoriteList.remove(widget.list[index]);
                                      }
                                    });
                                  } else {
                                    setState(() {
                                      widget.list[index].isFavorite = true;
                                      favoriteList.add(widget.list[index]);
                                    });
                                  }
                                },
                                child: Icon(
                                  widget.list[index].isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: Colors.white,
                                  size: 22,
                                ),
                              ),
                            ],
                          ),
                          itemCount: widget.list.length,
                          separatorBuilder: (context, index) => const Gap(15),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  top: -21.5,
                  right: MediaQuery.of(context).size.width / 8,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isPlay = !isPlay;
                        if (isFirstTime) {
                          _animationController.repeat();
                          audioPlayer.play(widget.list[widget.index].soundUrl);
                          isFirstTime = false;
                        } else {
                          if (isPlay) {
                            _animationController.repeat();
                            audioPlayer.resume();
                          } else {
                            _animationController.stop();
                            audioPlayer.pause();
                          }
                        }
                      });
                    },
                    child: Icon(
                      isPlay
                          ? Icons.pause_circle_filled
                          : Icons.play_circle_fill,
                      size: 40,
                      color: Colors.blueAccent,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
