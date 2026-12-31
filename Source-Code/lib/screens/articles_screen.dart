import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class ArticlesScreen extends StatelessWidget {
  const ArticlesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Articles & Educational Materials')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: PrivacyData.articles.length,
        itemBuilder: (context, index) {
          final article = PrivacyData.articles[index];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Chip(label: Text(article.category)),
                      const Spacer(),
                      Text(article.readTime, style: const TextStyle(color: AppTheme.primary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(article.title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 8),
                  Text(article.content, style: const TextStyle(height: 1.5)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
