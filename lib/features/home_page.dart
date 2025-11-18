import 'package:flutter/material.dart';
import 'package:responsi_ppam/data/services/api_service.dart';
import 'package:responsi_ppam/data/models/anime_model.dart';
import 'package:responsi_ppam/features/anime_card.dart';
import 'package:responsi_ppam/features/favorites_page.dart';
import 'package:responsi_ppam/features/profile_page.dart';


class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;
  bool _isGrid = false;
  late Future<List<Anime>> _animeFuture;

  @override
  void initState() {
    super.initState();
    _animeFuture = ApiService.fetchTopAnime();
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _toggleView() {
    setState(() {
      _isGrid = !_isGrid;
    });
  }

  Widget _buildAnimeList(List<Anime> animeList) {
    if (_isGrid) {
      return ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: animeList.length,
        itemBuilder: (context, index) =>
            AnimeCard(anime: animeList[index]),
      );
    } else {
      return GridView.builder(
        padding: const EdgeInsets.all(8),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2, childAspectRatio: 0.7,
        ),
        itemCount: animeList.length,
        itemBuilder: (context, index) =>
            AnimeCard(anime: animeList[index], isGrid: true),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      FutureBuilder<List<Anime>>(
        future: _animeFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (snapshot.hasData) {
            return _buildAnimeList(snapshot.data!);
          } else {
            return const Center(child: Text("No data"));
          }
        },
      ),
      const FavoritesPage(),
      const ProfilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text("Home"),
        actions: [
          if (_selectedIndex == 0)
            IconButton(
              icon: Icon(_isGrid ? Icons.list : Icons.grid_view),
              onPressed: _toggleView,
            ),
        ],
      ),
      body: pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.add_business), label: "Cart"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}