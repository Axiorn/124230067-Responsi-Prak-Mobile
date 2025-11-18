import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:responsi_ppam/routes/app_routes.dart';

class FavoritesPage extends StatefulWidget {
  const FavoritesPage({super.key});

  @override
  State<FavoritesPage> createState() => _FavoritesPageState();
}

class _FavoritesPageState extends State<FavoritesPage> {
  List<Map<String, dynamic>> _favorites = [];

  @override
  void initState() {
    super.initState();
    _loadFavorites();
  }

  Future<void> _loadFavorites() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString("session");
    if (username == null) return;

    String key = "favorites_$username";
    String? favString = prefs.getString(key);

    if (favString != null) {
      List<dynamic> favList = jsonDecode(favString);
      setState(() {
        _favorites = favList.cast<Map<String, dynamic>>();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_favorites.isEmpty) {
      return const Center(child: Text("Belum ada yang masuk keranjang"));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: _favorites.length,
      itemBuilder: (context, index) {
        final anime = _favorites[index];
        return Card(
          child: ListTile(
            leading: Image.network(anime['imageUrl'], width: 50, fit: BoxFit.cover),
            title: Text(anime['title']),
            subtitle: Text("IDR ${anime['price']}"),
            onTap: () {
              Navigator.pushNamed(context, AppRoutes.detail, arguments: anime)
                  .then((_) => _loadFavorites());
            },
          ),
        );
      },
    );
  }
}