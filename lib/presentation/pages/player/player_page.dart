import 'package:flutter/material.dart';

import '../../../data/song_data.dart';
import '../../../services/music_player_service.dart';
import 'add_song_page.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({super.key});

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  static final playerService = MusicPlayerService();

  int currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final song = songs[currentIndex];

    return Scaffold(
      backgroundColor: const Color(0xff090414),

      appBar: AppBar(
        backgroundColor: Colors.transparent,

        elevation: 0,

        title: const Text('Online Music'),

        actions: [
          IconButton(
            onPressed: () async {
              final result = await Navigator.push(
                context,

                MaterialPageRoute(builder: (_) => const AddSongPage()),
              );

              if (result == true) {
                setState(() {});
              }
            },

            icon: const Icon(Icons.add),
          ),
        ],
      ),

      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [
              const SizedBox(height: 20),

              // IMAGE
              ClipRRect(
                borderRadius: BorderRadius.circular(30),

                child: Image.network(
                  song.imageUrl,

                  width: double.infinity,
                  height: 350,

                  fit: BoxFit.cover,
                ),
              ),

              const SizedBox(height: 40),

              // TITLE
              Text(
                song.title,

                textAlign: TextAlign.center,

                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,

                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 10),

              // ARTIST
              Text(
                song.artist,

                style: const TextStyle(fontSize: 22, color: Colors.white70),
              ),

              const SizedBox(height: 40),

              // CONTROLS
              Row(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [
                  // PREVIOUS
                  IconButton(
                    onPressed: () async {
                      if (currentIndex > 0) {
                        setState(() {
                          currentIndex--;
                        });

                        await playerService.playSong(
                          songs[currentIndex].audioUrl,
                        );
                      }
                    },

                    icon: const Icon(Icons.skip_previous, color: Colors.white),

                    iconSize: 50,
                  ),

                  const SizedBox(width: 20),

                  // PLAY PAUSE
                  StreamBuilder<bool>(
                    stream: playerService.playingStream,

                    initialData: false,

                    builder: (context, snapshot) {
                      final isPlaying = snapshot.data ?? false;

                      return Container(
                        width: 90,
                        height: 90,

                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,

                          gradient: LinearGradient(
                            colors: [Colors.purple, Colors.blue],
                          ),
                        ),

                        child: IconButton(
                          onPressed: () async {
                            if (isPlaying) {
                              await playerService.pause();
                            } else {
                              await playerService.playSong(song.audioUrl);
                            }
                          },

                          icon: Icon(
                            isPlaying ? Icons.pause : Icons.play_arrow,

                            color: Colors.white,
                          ),

                          iconSize: 50,
                        ),
                      );
                    },
                  ),

                  const SizedBox(width: 20),

                  // NEXT
                  IconButton(
                    onPressed: () async {
                      if (currentIndex < songs.length - 1) {
                        setState(() {
                          currentIndex++;
                        });

                        await playerService.playSong(
                          songs[currentIndex].audioUrl,
                        );
                      }
                    },

                    icon: const Icon(Icons.skip_next, color: Colors.white),

                    iconSize: 50,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // PROGRESS BAR
              StreamBuilder<Duration>(
                stream: playerService.player.positionStream,

                builder: (context, snapshot) {
                  final position = snapshot.data ?? Duration.zero;

                  final duration =
                      playerService.player.duration ?? Duration.zero;

                  return Column(
                    children: [
                      Slider(
                        activeColor: Colors.purple,

                        inactiveColor: Colors.white24,

                        value: position.inSeconds.toDouble(),

                        max: duration.inSeconds.toDouble() == 0
                            ? 1
                            : duration.inSeconds.toDouble(),

                        onChanged: (value) async {
                          await playerService.player.seek(
                            Duration(seconds: value.toInt()),
                          );
                        },
                      ),

                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                        children: [
                          Text(
                            formatDuration(position),

                            style: const TextStyle(color: Colors.white70),
                          ),

                          Text(
                            formatDuration(duration),

                            style: const TextStyle(color: Colors.white70),
                          ),
                        ],
                      ),
                    ],
                  );
                },
              ),

              const SizedBox(height: 40),

              // PLAYLIST TITLE
              const Align(
                alignment: Alignment.centerLeft,

                child: Text(
                  'Playlist',

                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,

                    color: Colors.white,
                  ),
                ),
              ),

              const SizedBox(height: 20),

              // PLAYLIST
              ListView.builder(
                itemCount: songs.length,

                shrinkWrap: true,

                physics: const NeverScrollableScrollPhysics(),

                itemBuilder: (context, index) {
                  final item = songs[index];

                  final isCurrent = currentIndex == index;

                  return Card(
                    color: isCurrent
                        ? Colors.purple.withOpacity(0.3)
                        : Colors.white10,

                    child: ListTile(
                      leading: ClipRRect(
                        borderRadius: BorderRadius.circular(10),

                        child: Image.network(
                          item.imageUrl,

                          width: 55,
                          height: 55,

                          fit: BoxFit.cover,
                        ),
                      ),

                      title: Text(
                        item.title,

                        style: const TextStyle(color: Colors.white),
                      ),

                      subtitle: Text(
                        item.artist,

                        style: const TextStyle(color: Colors.white70),
                      ),

                      trailing: IconButton(
                        onPressed: () {
                          setState(() {
                            songs.removeAt(index);

                            if (currentIndex >= songs.length) {
                              currentIndex = songs.length - 1;
                            }
                          });
                        },

                        icon: const Icon(Icons.delete, color: Colors.red),
                      ),

                      onTap: () async {
                        setState(() {
                          currentIndex = index;
                        });

                        await playerService.playSong(item.audioUrl);
                      },
                    ),
                  );
                },
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  String formatDuration(Duration duration) {
    final minutes = duration.inMinutes.remainder(60).toString().padLeft(2, '0');

    final seconds = duration.inSeconds.remainder(60).toString().padLeft(2, '0');

    return '$minutes:$seconds';
  }
}
