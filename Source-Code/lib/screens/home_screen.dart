import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';
import 'topic_detail_screen.dart';
import 'checklist_screen.dart';
import 'quiz_screen.dart';
import 'articles_screen.dart';
import 'reminders_screen.dart';
import 'faq_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key, required this.onOpenDashboard});

  final VoidCallback onOpenDashboard;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final options = [
      ('Privacy Rights', Icons.shield_outlined, () => _openTopic(context, 'rights')),
      ('Cyber Laws India', Icons.gavel_rounded, () => _openTopic(context, 'indian-cyber-laws')),
      ('DPDP Act 2023', Icons.policy_outlined, () => _openTopic(context, 'dpdp-2023')),
      ('Report Cybercrime', Icons.report_gmailerrorred_outlined, () => _openTopic(context, 'report-cybercrime')),
      ('Privacy Checklist', Icons.checklist_rounded, () => _push(context, const ChecklistScreen())),
      ('Privacy Quiz', Icons.quiz_outlined, () => _push(context, const QuizScreen())),
      ('Articles & Guides', Icons.menu_book_outlined, () => _push(context, const ArticlesScreen())),
      ('Daily Reminders', Icons.notifications_active_outlined, () => _push(context, const RemindersScreen())),
      ('FAQ & Support', Icons.help_outline_rounded, () => _push(context, const FaqScreen())),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.shield_rounded, color: AppTheme.primary),
            SizedBox(width: 8),
            Text('Privora', style: TextStyle(fontWeight: FontWeight.w800)),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Open Dashboard',
            onPressed: onOpenDashboard,
            icon: const Icon(Icons.dashboard_outlined),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [AppTheme.bgDark, AppTheme.bgMid],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    color: AppTheme.primary,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.shield_rounded, color: AppTheme.textOnPrimary, size: 30),
                ),
                const SizedBox(height: 16),
                const Text(
                  'Welcome to Privora',
                  style: TextStyle(color: Colors.white, fontSize: 26, fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                Text(
                  'Your companion for digital privacy, cyber law awareness, and everyday online safety.',
                  style: TextStyle(color: Colors.white.withOpacity(0.8), height: 1.4),
                ),
                const SizedBox(height: 16),
                FilledButton.icon(
                  onPressed: onOpenDashboard,
                  style: FilledButton.styleFrom(
                    backgroundColor: AppTheme.primary,
                    foregroundColor: AppTheme.textOnPrimary,
                  ),
                  icon: const Icon(Icons.arrow_forward_rounded),
                  label: const Text('Explore Dashboard'),
                ),
              ],
            ),
          ),
          const SizedBox(height: 22),
          Text(
            'Digital Privacy Options',
            style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 12),
          GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 1.35,
            ),
            itemCount: options.length,
            itemBuilder: (context, index) {
              final item = options[index];
              return Card(
                child: InkWell(
                  borderRadius: BorderRadius.circular(20),
                  onTap: item.$3,
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(item.$2, color: AppTheme.primary, size: 28),
                        const SizedBox(height: 8),
                        Text(
                          item.$1,
                          textAlign: TextAlign.center,
                          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  void _push(BuildContext context, Widget page) {
    Navigator.of(context).push(MaterialPageRoute(builder: (_) => page));
  }

  void _openTopic(BuildContext context, String id) {
    final topic = PrivacyData.topics.firstWhere((t) => t.id == id);
    _push(context, TopicDetailScreen(topic: topic));
  }
}
