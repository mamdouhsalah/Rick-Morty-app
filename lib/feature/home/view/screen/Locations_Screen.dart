import 'package:flutter/material.dart';
import 'package:rick_and_morty/feature/home/model/data.dart';
import 'package:rick_and_morty/feature/home/model/model.dart';

class LocationsScreen extends StatelessWidget {
  const LocationsScreen({super.key});

  

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: fetchLocations(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(child: CircularProgressIndicator());
        } else if (snapshot.hasError) {
          return Center(child: Text("Error: ${snapshot.error}"));
        } else {
          final locations = snapshot.data as List<LocationModel>;
          return ListView.builder(
            itemCount: locations.length,
            itemBuilder: (context, index) {
              final loc = locations[index];
              return Card(
                elevation: 4,
                margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
                child: ListTile(
                  leading: CircleAvatar(
                    backgroundColor: Colors.teal.shade100,
                    child: Icon(
                      Icons.travel_explore,
                      color: Colors.teal,
                    ),
                  ),
                  title: Text(
                    loc.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  subtitle: Text(
                    "${loc.type} • ${loc.dimension}",
                    style: TextStyle(color: Colors.grey.shade600),
                  ),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                  },
                ),
              );
            },
          );
        }
      },
    );
  }
}
