import 'package:material_ui/material_ui.dart';

import '../data/privacy_data.dart';
import '../theme/app_theme.dart';

class QuizScreen extends StatefulWidget {
  const QuizScreen({super.key});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int _current = 0;
  int _score = 0;
  int? _selected;
  bool _finished = false;

  void _selectOption(int index) {
    if (_selected != null) return;
    setState(() {
      _selected = index;
      if (index == PrivacyData.quizQuestions[_current].correctIndex) {
        _score++;
      }
    });
  }

  void _next() {
    if (_current + 1 >= PrivacyData.quizQuestions.length) {
      setState(() => _finished = true);
    } else {
      setState(() {
        _current++;
        _selected = null;
      });
    }
  }

  void _restart() {
    setState(() {
      _current = 0;
      _score = 0;
      _selected = null;
      _finished = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final questions = PrivacyData.quizQuestions;

    return Scaffold(
      appBar: AppBar(title: const Text('Digital Privacy Quiz')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: _finished
            ? Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.emoji_events_rounded, size: 64, color: AppTheme.primary),
                    const SizedBox(height: 16),
                    Text(
                      'Score: $_score / ${questions.length}',
                      style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w800),
                    ),
                    const SizedBox(height: 8),
                    const Text('Great job learning digital privacy awareness!'),
                    const SizedBox(height: 24),
                    FilledButton(
                      onPressed: _restart,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: AppTheme.textOnPrimary,
                      ),
                      child: const Text('Retake Quiz'),
                    ),
                  ],
                ),
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Question ${_current + 1} of ${questions.length}',
                    style: const TextStyle(fontWeight: FontWeight.w700, color: AppTheme.primary),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    questions[_current].question,
                    style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  const SizedBox(height: 20),
                  ...List.generate(questions[_current].options.length, (i) {
                    final isSelected = _selected == i;
                    final isCorrect = i == questions[_current].correctIndex;
                    Color? tileColor;
                    if (_selected != null) {
                      if (isCorrect) tileColor = Colors.green.withOpacity(0.18);
                      if (isSelected && !isCorrect) tileColor = Colors.red.withOpacity(0.18);
                    }
                    return Card(
                      color: tileColor,
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        onTap: () => _selectOption(i),
                        title: Text(questions[_current].options[i]),
                        trailing: _selected != null && isCorrect
                            ? const Icon(Icons.check_circle, color: Colors.green)
                            : null,
                      ),
                    );
                  }),
                  if (_selected != null) ...[
                    const SizedBox(height: 12),
                    Text(
                      questions[_current].explanation,
                      style: const TextStyle(fontStyle: FontStyle.italic),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      onPressed: _next,
                      style: FilledButton.styleFrom(
                        backgroundColor: AppTheme.primary,
                        foregroundColor: AppTheme.textOnPrimary,
                      ),
                      child: Text(_current + 1 == questions.length ? 'Finish Quiz' : 'Next Question'),
                    ),
                  ],
                ],
              ),
      ),
    );
  }
}
