import 'dart:math';

import 'package:audioplayers/audioplayers.dart';
import 'package:aura_track/models/music_data_model.dart';
import 'package:aura_track/modules/screens/favorite_screen.dart';
import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../constant/constants.dart';
import 'my_music_screen.dart';

class PlayMusicScreen extends StatefulWidget {
  const PlayMusicScreen({
    super.key,
    required this.list,
    required this.index,
    required this.onFavoriteScreen,
  });

  final List<MusicDataMusic> list;
  final int index;
  final bool onFavoriteScreen;

  @override
  State<PlayMusicScreen> createState() => _PlayMusicScreenState();
}

class _PlayMusicScreenState extends State<PlayMusicScreen>
    with TickerProviderStateMixin {
  bool isPlaying = false;
  late MusicDataMusic currentMusic;
  double val = 0.0;
  bool isFirstTime = true;
  late int currentIndex;
  final Random random = Random();
  Duration duration = Duration.zero;
  Duration position = Duration.zero;

  AudioPlayer audioPlayer = AudioPlayer();

  late final AnimationController _animationController;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    currentIndex = widget.index;
    audioPlayer.onDurationChanged.listen((newDuration) {
      setState(() {
        duration = newDuration;
      });
    });
    audioPlayer.onPositionChanged.listen((newPosition) {
      setState(() {
        position = newPosition;
      });
    });
    currentMusic = widget.list[currentIndex];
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
  void dispose() {
    _animationController.dispose();
    audioPlayer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (isPlaying) {
      _animationController.repeat();
    } else {
      _animationController.stop();
    }
    return Scaffold(
      body: Container(
        height: MediaQuery.of(context).size.height,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
            colors: [Colors.purple.shade900, Colors.purple.shade700],
          ),
        ),
        child: Column(
          children: [
            Gap(MediaQuery.of(context).size.height * 0.1),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      if (widget.onFavoriteScreen) {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => FavoriteScreen(
                              list: favoriteList,
                              index: currentIndex,
                            ),
                          ),
                        );
                      } else {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => MyMusicScreen(
                              list: widget.list,
                              index: currentIndex,
                              isPlaying: false,
                            ),
                          ),
                        );
                      }
                    },
                    icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                  ),
                  Spacer(),
                  Icon(
                    isPlaying ? Icons.volume_up : Icons.volume_off,
                    color: isPlaying ? Colors.redAccent : Colors.white,
                    size: 30,
                  ),
                  Spacer(),
                  Icon(Icons.favorite, color: currentMusic.isFavorite ? Colors.red : Colors.white,),
                ],
              ),
            ),
            Gap(MediaQuery.of(context).size.height * 0.1),
            Text(
              widget.list[currentIndex].musicName,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
              textAlign: TextAlign.center,
            ),
            const Gap(20),
            RotationTransition(
              turns: _animation,
              child: Container(
                width: 200,
                height: 200,
                margin: const EdgeInsets.symmetric(
                  vertical: 65,
                  horizontal: 35,
                ),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage(widget.list[currentIndex].imageUrl),
                  ),
                  border: Border.all(color: Colors.purpleAccent, width: 2),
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
            const Gap(20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Slider(
                value: position.inSeconds.toDouble(),
                onChanged: (value) {
                  setState(() {
                    audioPlayer.seek(Duration(seconds: value.toInt()));
                  });
                },
                min: 0,
                max: duration.inSeconds.toDouble(),
                activeColor: Colors.purpleAccent,
                inactiveColor: Colors.white,
              ),
            ),
            const Gap(10),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${position.inMinutes.toString().padLeft(2, '0')}:${position.inSeconds.remainder(60).toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                  ),
                  Text(
                    '${duration.inMinutes.toString().padLeft(2, '0')}:${duration.inSeconds.remainder(60).toString().padLeft(2, '0')}',
                    style: const TextStyle(color: Colors.white, fontSize: 15),
                  ),
                ],
              ),
            ),
            const Gap(30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    onPressed: () {
                      setState(() {
                        currentIndex = random.nextInt(widget.list.length);
                        isPlaying = true;
                        audioPlayer.play(widget.list[currentIndex].soundUrl);
                      });
                    },
                    icon: const Icon(
                      Icons.shuffle,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (currentIndex == 0) {
                          setState(() {
                            audioPlayer.stop();
                            currentIndex = widget.list.length - 1;
                            isPlaying = true;
                            isFirstTime = false;
                            audioPlayer.play(
                              widget.list[currentIndex].soundUrl,
                            );
                          });
                        } else {
                          setState(() {
                            audioPlayer.stop();
                            currentIndex--;
                            isPlaying = true;
                            isFirstTime = false;
                            audioPlayer.play(
                              widget.list[currentIndex].soundUrl,
                            );
                          });
                        }
                      });
                    },
                    icon: const Icon(
                      Icons.skip_previous,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        isPlaying = !isPlaying;
                        if (isFirstTime) {
                          _animationController.repeat();
                          audioPlayer.play(widget.list[currentIndex].soundUrl);
                          isFirstTime = !isFirstTime;
                        } else {
                          if (isPlaying) {
                            _animationController.repeat();
                            audioPlayer.resume();
                          } else {
                            _animationController.stop();
                            audioPlayer.pause();
                          }
                        }
                      });
                    },
                    icon: Icon(
                      isPlaying ? Icons.pause : Icons.play_circle_fill,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        if (currentIndex == widget.list.length - 1) {
                          setState(() {
                            audioPlayer.stop();
                            currentIndex = 0;
                            isPlaying = true;
                            isFirstTime = false;
                            audioPlayer.play(
                              widget.list[currentIndex].soundUrl,
                            );
                          });
                        } else {
                          setState(() {
                            audioPlayer.stop();
                            currentIndex++;
                            isPlaying = true;
                            isFirstTime = false;
                            audioPlayer.play(
                              widget.list[currentIndex].soundUrl,
                            );
                          });
                        }
                      });
                    },
                    icon: const Icon(
                      Icons.skip_next,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                  IconButton(
                    onPressed: () {
                      setState(() {
                        audioPlayer.stop();
                        audioPlayer = AudioPlayer();
                        audioPlayer.onPositionChanged.listen((newPosition) {
                          setState(() {
                            position = newPosition;
                          });
                        });
                        audioPlayer.play(widget.list[currentIndex].soundUrl);
                      });
                    },
                    icon: const Icon(
                      Icons.repeat,
                      color: Colors.white,
                      size: 35,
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
