import 'package:flutter/material.dart';
import 'package:news/ui/home_screens/widgets/artical_card.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../data/model/news_model.dart';
import '../provider/home_screen_provider.dart';

class NewsTabContent extends StatefulWidget {
  final String sourceId;
  const NewsTabContent({required this.sourceId, super.key});

  @override
  State<NewsTabContent> createState() => _NewsTabContentState();
}

class _NewsTabContentState extends State<NewsTabContent> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() =>
        context.read<NewsProvider>().loadNews(widget.sourceId)
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<NewsProvider>(
      builder: (context, provider, child) {
        if (provider.isNewsLoading) return const Center(child: CircularProgressIndicator());
        if (provider.articles.isEmpty) return Center(child: Text("No articles found", style: Theme.of(context).textTheme.titleLarge));

        return ListView.separated(
          itemCount: provider.articles.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final article = provider.articles[index];

            return InkWell(
              onTap: (){showNewsDetailsSheet(context, article);},
              child: ArticleCard(article: article),
            );
          },
        );
      },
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