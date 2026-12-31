import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topic});

  final PrivacyTopic topic;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(topic.category)),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(22),
              gradient: const LinearGradient(
                colors: [AppTheme.bgDark, AppTheme.bgMid],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Chip(
                  label: Text(topic.category),
                  backgroundColor: AppTheme.primary.withOpacity(0.2),
                  labelStyle: const TextStyle(color: AppTheme.primaryLight, fontWeight: FontWeight.w700),
                ),
                const SizedBox(height: 10),
                Text(
                  topic.title,
                  style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(topic.subtitle, style: TextStyle(color: Colors.white.withOpacity(0.75))),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Text('Overview', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          Text(topic.summary, style: theme.textTheme.bodyLarge?.copyWith(height: 1.5)),
          const SizedBox(height: 20),
          Text('Key Points', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 10),
          ...topic.points.map(
            (point) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ListTile(
                leading: const Icon(Icons.check_circle_rounded, color: AppTheme.primary),
                title: Text(point, style: const TextStyle(height: 1.35)),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
