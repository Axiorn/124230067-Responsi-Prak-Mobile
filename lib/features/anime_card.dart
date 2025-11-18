import 'package:flutter/material.dart';
import 'package:responsi_ppam/data/models/anime_model.dart';
import 'package:responsi_ppam/routes/app_routes.dart';

class AnimeCard extends StatelessWidget {
  final Anime anime;
  final bool isGrid;

  const AnimeCard({super.key, required this.anime, this.isGrid = false});

  @override
  Widget build(BuildContext context) {
    final animeMap = {
      "id": anime.id,
      "title": anime.title,
      "imageUrl": anime.imageUrl,
      "score": anime.price,
      "description": anime.description,
    };

    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.detail, arguments: animeMap);
      },
      child: Card(
        child: isGrid
            ? Column(
                children: [
                  Image.network(anime.imageUrl,
                      height: 150, fit: BoxFit.cover),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(anime.title,
                        style: const TextStyle(fontWeight: FontWeight.bold)),
                  ),
                  Text("IDR ${anime.price}"),
                ],
              )
            : ListTile(
                leading: Image.network(anime.imageUrl,
                    width: 50, fit: BoxFit.cover),
                title: Text(anime.title),
                subtitle: Text("IDR ${anime.price}"),
              ),
      ),
    );
  }
}