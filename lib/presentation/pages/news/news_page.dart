import 'package:flutter/material.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final news = [
      'Top trending songs today',
      'New music released this week',
      'Spotify updates new features',
      'Music industry latest news',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('Music News')),
      body: ListView.builder(
        itemCount: news.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(10),
            child: ListTile(
              leading: const Icon(Icons.article),
              title: Text(news[index]),
            ),
          );
        },
      ),
    );
  }
}
