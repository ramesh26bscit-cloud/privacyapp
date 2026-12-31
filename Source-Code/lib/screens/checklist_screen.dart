import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final List<ChecklistItem> _items = PrivacyData.defaultChecklist();

  @override
  Widget build(BuildContext context) {
    final completed = _items.where((i) => i.completed).length;
    final progress = _items.isEmpty ? 0.0 : completed / _items.length;

    return Scaffold(
      appBar: AppBar(title: const Text('Interactive Privacy Checklist')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Security Progress: $completed / ${_items.length}',
                    style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 10),
                  LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    borderRadius: BorderRadius.circular(10),
                    color: AppTheme.primary,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          ..._items.map(
            (item) => Card(
              margin: const EdgeInsets.only(bottom: 10),
              child: CheckboxListTile(
                value: item.completed,
                activeColor: AppTheme.primary,
                onChanged: (value) => setState(() => item.completed = value ?? false),
                title: Text(
                  item.title,
                  style: TextStyle(
                    fontWeight: FontWeight.w700,
                    decoration: item.completed ? TextDecoration.lineThrough : null,
                  ),
                ),
                subtitle: Text(item.description),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
