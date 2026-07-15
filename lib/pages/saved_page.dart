import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../helpers/preference_helper.dart';

class SavedPage extends StatefulWidget {
  const SavedPage({super.key});

  @override
  State<SavedPage> createState() => _SavedPageState();
}

class _SavedPageState extends State<SavedPage> {
  List<Map<String, dynamic>> favorites = [];

  @override
  void initState() {
    super.initState();
    loadFavorites();
  }

  Future<void> loadFavorites() async {
    favorites = await PreferenceHelper.getFavorites();
    setState(() {});
  }

  Future<void> deleteFavorite(String url) async {
    await PreferenceHelper.removeFavorite(url);
    loadFavorites();
  }

  Future<void> openArticle(String url) async {
    final uri = Uri.parse(url);

    if (await canLaunchUrl(uri)) {
      await launchUrl(
        uri,
        mode: LaunchMode.externalApplication,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Saved Articles"),
      ),

      body: favorites.isEmpty
          ? const Center(
              child: Text(
                "No Saved Articles",
                style: TextStyle(fontSize: 18),
              ),
            )
          : ListView.builder(
              itemCount: favorites.length,
              itemBuilder: (context, index) {
                final article = favorites[index];

                return Card(
                  margin: const EdgeInsets.all(10),

                  child: ListTile(
                    title: Text(article["title"]),

                    subtitle: Text(article["url"]),

                    onTap: () {
                      openArticle(article["url"]);
                    },

                    trailing: IconButton(
                      icon: const Icon(
                        Icons.delete,
                        color: Colors.red,
                      ),
                      onPressed: () {
                        deleteFavorite(article["url"]);
                      },
                    ),
                  ),
                );
              },
            ),
    );
  }
}