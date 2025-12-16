import 'package:flutter/material.dart';
import '../api/news_api.dart';
import '../models/article.dart';
import 'news_detail.dart';

class NewsListScreen extends StatelessWidget {
  const NewsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Tin tức')),
      body: FutureBuilder<List<Article>>(
        future: newsAPI.getTopHeadlines(),
        builder: (context, snap) {
          if (snap.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snap.hasData) {
            return const Center(child: Text('Không có dữ liệu'));
          }

          return ListView.builder(
            itemCount: snap.data!.length,
            itemBuilder: (context, index) {
              final a = snap.data![index];
              return ListTile(
                leading: a.imageUrl.isNotEmpty
                    ? Image.network(
  a.imageUrl,
  width: 80,
  fit: BoxFit.cover,
  errorBuilder: (context, error, stackTrace) {
    return Container(
      width: 80,
      color: Colors.grey[300],
      alignment: Alignment.center,
      child: const Icon(Icons.image_not_supported),
    );
  },
)

                    : null,
                title: Text(a.title),
                subtitle: Text(
                  a.description,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => NewsDetailScreen(article: a),
                    ),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
