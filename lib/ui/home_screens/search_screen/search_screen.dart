import 'dart:async';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/model/news_model.dart';
import '../provider/home_screen_provider.dart';
import '../widgets/artical_card.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  Timer? debounce;
  final ScrollController scrollController = ScrollController();
  final TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    super.initState();
    scrollController.addListener(() {
      if (scrollController.position.pixels >= scrollController.position.maxScrollExtent * 0.8) {
        final provider = context.read<NewsProvider>();
        if (!provider.isSearchLoading) {
          provider.searchNews(searchController.text, isNewSearch: false);
        }
      }
    });
  }

  void onSearchChanged(String query) {
    if (debounce?.isActive ?? false) debounce!.cancel();
    debounce = Timer(const Duration(milliseconds: 500), () {
      if (query.isNotEmpty) {
        context.read<NewsProvider>().searchNews(query);
      }
    });
  }

  @override
  void dispose() {
    debounce?.cancel();
    scrollController.dispose();
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            spacing: 20,
            children: [
              TextFormField(
                controller: searchController,
                onChanged: onSearchChanged,
                cursorColor: Theme.of(context).primaryColor,
                decoration: InputDecoration(
                  hintText: "Search",
                  hintStyle: Theme.of(context).textTheme.bodyLarge,
                  prefixIcon: Icon(Icons.search,color: Theme.of(context).primaryColor),
                  suffixIcon: IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: Icon(Icons.close,color: Theme.of(context).primaryColor,)),
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(16.0),
                    borderSide: BorderSide(
                      color: Theme.of(context).primaryColor,
                    ),
                  ),
                ),

              ),
              Expanded(
                child: Consumer<NewsProvider>(
                  builder: (context, provider, child) {
                    if (provider.isSearchLoading && provider.searchArticles.isEmpty) {
                      return const Center(child: CircularProgressIndicator());
                    }
                    if (provider.searchArticles.isEmpty) {
                      return const Center(child: Text("Start searching for news..."));
                    }
                    return ListView.separated(
                      controller: scrollController,
                      itemCount: provider.searchArticles.length + (provider.isSearchLoading ? 1 : 0),
                      separatorBuilder: (context, index) => const SizedBox(height: 16),
                      itemBuilder: (context, index) {
                        if (index < provider.searchArticles.length) {
                          return InkWell(
                              onTap: (){showNewsDetailsSheet(context, provider.searchArticles[index]);},
                              child: ArticleCard(article: provider.searchArticles[index]));
                        } else {
                          return const Center(child: CircularProgressIndicator());
                        }
                      },
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}


void showNewsDetailsSheet(BuildContext context, NewsModel article) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Theme.of(context).primaryColor,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
    ),
    builder: (context) {
      return Container(
        padding: const EdgeInsets.all(8),
        height: MediaQuery.of(context).size.height * 0.6,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.network(
                article.urlToImage ?? "",
                height: 250,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) =>
                const Icon(Icons.broken_image, size: 100),
              ),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: SingleChildScrollView(
                child: Text(
                  article.description ?? "No Description available",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ),
            ),
            const SizedBox(height: 5),
            ElevatedButton(
              onPressed: () async{
                final String urlString = article.url ?? "";
                print("Attempting to open URL: $urlString");
                if (urlString.isNotEmpty) {
                  final Uri url = Uri.parse(urlString);
                  try {
                    await launchUrl(
                      url,
                      mode: LaunchMode.externalApplication,
                    );
                  } catch (e) {
                    print("Error: $e");
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text("Could not launch: $e")),
                    );
                  }
                } else {
                  print("URL is empty or null!");
                }
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Theme.of(context).scaffoldBackgroundColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text("Read Full Article",
                  style: Theme.of(context).textTheme.titleLarge,),
              ),
            ),
          ],
        ),
      );
    },
  );
}

