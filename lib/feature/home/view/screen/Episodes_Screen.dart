import 'package:flutter/material.dart';
import 'package:rick_and_morty/feature/home/model/data.dart';
import 'package:rick_and_morty/feature/home/model/model.dart';

class EpisodesScreen extends StatelessWidget {
  const EpisodesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchEpisodes(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else {
          final episodes = snapshot.data as List<Episode>;
          return ListView.builder(
            itemCount: episodes.length,
            itemBuilder: (context, index) {
              final ep = episodes[index];
              return Card(
                margin: const EdgeInsets.all(10),
                child: ListTile(
                  leading: const Icon(Icons.movie, color: Colors.teal),
                  title: Text(ep.name),
                  subtitle: Text("${ep.episode} • ${ep.airDate}"),
                ),
              );
            },
          );
        }
      },
    );
  }
}
