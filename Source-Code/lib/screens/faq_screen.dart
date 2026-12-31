import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class FaqScreen extends StatelessWidget {
  const FaqScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('FAQ & Support')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ...PrivacyData.faqs.map(
            (faq) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: ExpansionTile(
                title: Text(faq.question, style: const TextStyle(fontWeight: FontWeight.w700)),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                    child: Text(faq.answer, style: const TextStyle(height: 1.45)),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.support_agent_rounded, color: AppTheme.primary),
              title: const Text('National Cyber Crime Helpline', style: TextStyle(fontWeight: FontWeight.w700)),
              subtitle: const Text('Call 1930 or visit cybercrime.gov.in'),
            ),
          ),
        ],
      ),
    );
  }
}
