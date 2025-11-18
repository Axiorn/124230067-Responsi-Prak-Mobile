import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class DetailPage extends StatefulWidget {
  final Map<String, dynamic> anime;

  const DetailPage({super.key, required this.anime});

  @override
  State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool isFavorite = false;

  @override
  void initState() {
    super.initState();
    _checkFavorite();
  }

  Future<void> _checkFavorite() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString("session");
    if (username == null) return;

    String key = "favorites_$username";
    String? favString = prefs.getString(key);
    if (favString != null) {
      List<dynamic> favList = jsonDecode(favString);
      setState(() {
        isFavorite = favList.any((item) => item['id'] == widget.anime['id']);
      });
    }
  }

  Future<void> _toggleFavorite() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    String? username = prefs.getString("session");
    if (username == null) return;

    String key = "favorites_$username";
    String? favString = prefs.getString(key);
    List<dynamic> favList = favString != null ? jsonDecode(favString) : [];

    bool exists = favList.any((item) => item['id'] == widget.anime['id']);

    if (exists) {
      favList.removeWhere((item) => item['id'] == widget.anime['id']);
    } else {
      favList.add(widget.anime);
    }

    await prefs.setString(key, jsonEncode(favList));

    setState(() {
      isFavorite = !exists;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(exists ? "Dihapus dari keranjang" : "Ditambahkan ke keranjang"),
        backgroundColor: exists ? Colors.red : Colors.green,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final anime = widget.anime;

    return Scaffold(
      appBar: AppBar(
        title: Text(anime['title']),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Image.network(anime['imageUrl'], height: 250, fit: BoxFit.cover),
            const SizedBox(height: 16),
            Text(anime['title'],
                style: const TextStyle(
                    fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text("IDR ${anime['price']}"),
            const SizedBox(height: 16),
            Text(anime['description'] ?? "Sinopsis tidak tersedia"),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _toggleFavorite,
        backgroundColor: isFavorite ? Colors.red : Colors.grey,
        child: Icon(
          isFavorite ? Icons.business_center : Icons.business_center_outlined,
          color: Colors.white,
        ),
      ),
    );
  }
}