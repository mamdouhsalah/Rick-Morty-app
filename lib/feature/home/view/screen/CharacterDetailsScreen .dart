import 'package:flutter/material.dart';
import 'package:rick_and_morty/feature/home/model/data.dart';
import 'package:rick_and_morty/feature/home/model/model.dart';
import 'package:rick_and_morty/feature/home/view/widget/customwidget._screen.dart';

class CharacterDetailsScreen extends StatefulWidget {
  final Character character;

  const CharacterDetailsScreen({super.key, required this.character});

  @override
  State<CharacterDetailsScreen> createState() => _CharacterDetailsScreenState();
}

class _CharacterDetailsScreenState extends State<CharacterDetailsScreen> {
  List<Map<String, dynamic>> episodes = [];
  bool isLoading = true;

  @override
  void initState() {
    super.initState();
    _fetchEpisodes();
  }

  Future<void> _fetchEpisodes() async {
    final data = await fetchCharacterEpisodes(widget.character.episode);
    setState(() {
      episodes = data;
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final character = widget.character;

    return Scaffold(
      appBar: AppBar(title: Text(character.name), centerTitle: true),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(15),
              child: Image.network(
                character.image,
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),

            Text(
              character.name,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 15),

            // بيانات في GridView
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              childAspectRatio: 2.5,
              children: [
                infoCard("Status", character.status, Colors.teal.shade100),
                infoCard("Species", character.species, Colors.orange.shade100),
                infoCard(
                  "Type",
                  character.type.isEmpty ? "Unknown" : character.type,
                  Colors.blue.shade100,
                ),
                infoCard("Gender", character.gender, Colors.purple.shade100),
                infoCard("Origin", character.origin.name, Colors.red.shade100),
                infoCard(
                  "Location",
                  character.location.name,
                  Colors.green.shade100,
                ),
              ],
            ),

            const SizedBox(height: 20),
            const Text(
              "Episodes:",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.teal,
              ),
            ),
            const SizedBox(height: 10),

            isLoading
                ? const Center(child: CircularProgressIndicator())
                : Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: episodes.map((ep) {
                      return Card(
                        margin: const EdgeInsets.symmetric(vertical: 5),
                        child: ListTile(
                          leading: const Icon(Icons.movie, color: Colors.teal),
                          title: Text(ep["name"]),
                          subtitle: Text(ep["code"]),
                        ),
                      );
                    }).toList(),
                  ),
          ],
        ),
      ),
    );
  }
}
