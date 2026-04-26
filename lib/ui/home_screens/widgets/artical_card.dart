import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../../data/model/news_model.dart';

class ArticleCard extends StatelessWidget {
  final NewsModel article;

  const ArticleCard({required this.article, super.key});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      //onTap: () {},
      child: Container(
        decoration: BoxDecoration(
          border: Border.all(color: Theme.of(context).primaryColor),
          borderRadius: BorderRadius.circular(8),
        ),
        padding: const EdgeInsets.all(8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(8),
              child: Image.network(
                article.urlToImage,
                height: 220,
                width: double.infinity,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  height: 220,
                  width: double.infinity,
                  color: Colors.grey[300],
                  child: const Icon(Icons.broken_image, size: 50, color: Colors.grey),
                ),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              article.title,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleLarge
            ),
            const SizedBox(height: 4),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    "By: ${article.author}" ,
                    style: const TextStyle(
                        color: AppColors.grayText,
                        fontWeight: FontWeight.w500,
                        fontFamily: "Inter",
                        fontSize: 12
                    ),
                    maxLines: 1,
                  ),
                ),
                Text(
                  article.publishedAt.length > 10
                      ? article.publishedAt.substring(0, 10)
                      : article.publishedAt,
                  style: const TextStyle(
                      color: AppColors.grayText,
                      fontWeight: FontWeight.w500,
                      fontFamily: "Inter",
                      fontSize: 12
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}