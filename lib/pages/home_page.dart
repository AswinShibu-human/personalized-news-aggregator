import 'package:flutter/material.dart';
import '../helpers/constants.dart';
import '../models/article.dart';
import '../services/news_service.dart';
import 'detail_page.dart';
import 'package:shared_preferences/shared_preferences.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final NewsService _newsService = NewsService();
  final TextEditingController searchController =
      TextEditingController();

  List<Article> articles = [];

  bool isLoading = true;

  String selectedCategory = "general";
  String country = "in";
  Future<void> loadPreferences() async {

    final prefs =
        await SharedPreferences.getInstance();

    selectedCategory =
        prefs.getString("category") ??
        "general";

    country =
        prefs.getString("country") ??
        "in";

  }
  @override
  void initState() {

    super.initState();

    initialize();

  }

  Future<void> initialize() async {

    await loadPreferences();

    loadNews();

  }

  Future<void> loadNews() async {
    setState(() {
      isLoading = true;
    });

    try {
      articles =await _newsService.getTopHeadlines(selectedCategory,country,);
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      isLoading = false;
    });
  }
  Future<void> searchNews() async {

    if (searchController.text.trim().isEmpty) {
      loadNews();
      return;
    }

    setState(() {
      isLoading = true;
    });

    try {
      articles = await _newsService.searchNews(
        searchController.text.trim(),
        country,
      );
    } catch (e) {
      debugPrint(e.toString());
    }

    setState(() {
      isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Personalized News"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: TextField(
              controller: searchController,
              decoration: InputDecoration(
                hintText: "Search News...",
                prefixIcon: const Icon(Icons.search),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.clear),
                  onPressed: () {
                    searchController.clear();
                    loadNews();
                  },
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              onSubmitted: (_) {
                searchNews();
              },
            ),
          ),          
          SizedBox(
            height: 55,
            child: ListView(
              scrollDirection: Axis.horizontal,
              children: AppConstants.categories.map((category) {

                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),

                  child: ChoiceChip(

                    label: Text(category.toUpperCase()),

                    selected: selectedCategory == category,

                    onSelected: (value) async {

                      selectedCategory = category;

                      await loadNews();

                      setState(() {});

                    },

                  ),

                );

              }).toList(),
            ),
          ),

          Expanded(

            child: isLoading
                ? const Center(
                    child: CircularProgressIndicator(),
                  )
                : RefreshIndicator(
                    onRefresh: loadNews,
                    child: ListView.builder(
                      itemCount: articles.length,

                      itemBuilder: (context, index) {

                        final article = articles[index];


                        return GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => DetailPage(
                                  article: article,
                                ),
                              ),
                            );
                          },
                          child: Card(
                            margin: const EdgeInsets.all(10),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [

                                article.image.isNotEmpty
                                    ? Image.network(
                                        article.image,
                                        width: double.infinity,
                                        height: 200,
                                        fit: BoxFit.cover,
                                        errorBuilder: (context, error, stackTrace) {
                                          return Container(
                                            height: 200,
                                            color: Colors.grey.shade300,
                                            child: const Center(
                                              child: Icon(
                                                Icons.image,
                                                size: 70,
                                              ),
                                            ),
                                          );
                                        },
                                      )
                                    : Container(),

                                Padding(
                                  padding: const EdgeInsets.all(12),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [

                                      Text(
                                        article.title,
                                        style: const TextStyle(
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),

                                      const SizedBox(height: 10),

                                      Text(article.description),

                                      const SizedBox(height: 12),

                                      Text(
                                        article.source,
                                        style: const TextStyle(
                                          color: Colors.grey,
                                        ),
                                      ),

                                    ],
                                  ),
                                ),

                              ],
                            ),
                          ),
                        );

                      },
                    ),
                  ),
          ),

        ],
      ),
      


    );
  }
}