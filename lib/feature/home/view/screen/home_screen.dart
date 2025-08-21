import 'package:flutter/material.dart';
import 'package:rick_and_morty/feature/home/view/screen/Characters_Screen.dart';
import 'package:rick_and_morty/feature/home/view/screen/Episodes_Screen.dart';
import 'package:rick_and_morty/feature/home/view/screen/Locations_Screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;

  final List<Widget> _screens = const [
    CharactersScreen(),
    LocationsScreen(),
    EpisodesScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rick and Morty',
          style: TextStyle(fontFamily: 'Playfair Display'),
        ),
        centerTitle: true,
        leading: IconButton(onPressed: () {}, icon: Icon(Icons.construction)),
        actions: [IconButton(onPressed: () {}, icon: Icon(Icons.search))],
      ),

      body: _screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        selectedItemColor: Colors.teal,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.people),
            label: 'Characters',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.public), label: 'Locations'),
          BottomNavigationBarItem(icon: Icon(Icons.movie), label: 'Episodes'),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.teal,
        onPressed: () {},
        child: Icon(Icons.video_collection_rounded, color: Colors.white),
      ),
    );
  }
}
