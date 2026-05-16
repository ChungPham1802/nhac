import 'package:flutter/material.dart';

import '../../../data/song_data.dart';
import '../../../models/song_model.dart';

class AddSongPage extends StatefulWidget {
  const AddSongPage({super.key});

  @override
  State<AddSongPage> createState() => _AddSongPageState();
}

class _AddSongPageState extends State<AddSongPage> {
  final titleController = TextEditingController();

  final artistController = TextEditingController();

  final imageController = TextEditingController();

  final audioController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Song')),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(
          children: [
            TextField(
              controller: titleController,

              decoration: const InputDecoration(labelText: 'Song Title'),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: artistController,

              decoration: const InputDecoration(labelText: 'Artist'),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: imageController,

              decoration: const InputDecoration(labelText: 'Image URL'),
            ),

            const SizedBox(height: 20),

            TextField(
              controller: audioController,

              decoration: const InputDecoration(labelText: 'Audio URL'),
            ),

            const SizedBox(height: 30),

            ElevatedButton(
              onPressed: () {
                songs.add(
                  SongModel(
                    title: titleController.text,
                    artist: artistController.text,
                    imageUrl: imageController.text,
                    audioUrl: audioController.text,
                  ),
                );

                Navigator.pop(context, true);
              },

              child: const Text('Add Song'),
            ),
          ],
        ),
      ),
    );
  }
}
