import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:phosphor_flutter/phosphor_flutter.dart';
import 'package:safetyquest_mobile/core/theme/quest_theme.dart';
import 'package:safetyquest_mobile/features/lessons/answer_record.dart';
import 'package:safetyquest_mobile/features/lessons/interactive_scene.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_catalog.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_models.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_widgets.dart';

/// The pre-test or post-test: plain questions, one at a time. Nothing on screen
/// says whether an answer is right, so the pre-test cannot teach the post-test.
class KnowledgeTestView extends StatefulWidget {
  const KnowledgeTestView({
    super.key,
    required this.questions,
    required this.onDone,
    this.shuffle = false,
  });
  final List<QuizQuestion> questions;

  /// Asks the questions in a new order. Choices always keep the order printed
  /// in the module, since one of them can be "All of the above".
  final bool shuffle;

  /// Every answer, in the order of [questions] whatever order they were asked.
  final void Function(List<Map<String, dynamic>> answers) onDone;

  @override
  State<KnowledgeTestView> createState() => _KnowledgeTestViewState();
}

class _KnowledgeTestViewState extends State<KnowledgeTestView> {
  late final List<int> order = List.generate(widget.questions.length, (i) => i);
  late final List<int?> picks = List.filled(widget.questions.length, null);
  int index = 0;
  bool finished = false;

  @override
  void initState() {
    super.initState();
    if (widget.shuffle) order.shuffle();
  }

  void next() {
    if (finished) return;
    Narrator.stop();
    if (index + 1 < order.length) {
      setState(() => index++);
      return;
    }
    finished = true;
    widget.onDone([
      for (var i = 0; i < picks.length; i++)
        choiceRecord(widget.questions[i], picks[i]!),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final current = order[index];
    final question = widget.questions[current];
    final picked = picks[current];
    final last = index + 1 == order.length;
    return Column(
      children: [
        LessonProgressBar(
          total: order.length,
          current: index,
          filledThroughCurrent: picked != null,
        ),
        Expanded(
          child: SingleChildScrollView(
            key: ValueKey(index),
            padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Eyebrow('Question ${index + 1} of ${order.length}'),
                const SizedBox(height: 10),
                Text(
                  question.prompt,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.w800,
                    height: 1.25,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 10),
                ListenButton(
                  [
                    question.prompt,
                    for (final choice in question.choices) choice.label,
                  ].join('. '),
                ),
                const SizedBox(height: 16),
                TextChoiceList(
                  choices: question.choices,
                  picked: picked,
                  onPick: (choice) {
                    HapticFeedback.selectionClick();
                    setState(() => picks[current] = choice);
                  },
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
          child: QuestButton(
            last ? 'Finish' : 'Next',
            onPressed: picked == null ? null : next,
            icon: last ? PhosphorIconsBold.check : PhosphorIconsBold.arrowRight,
          ),
        ),
      ],
    );
  }
}

/// What a learner scored before and after the lesson, side by side.
class TestComparison extends StatelessWidget {
  const TestComparison({super.key, required this.pre, required this.post});
  final int pre;
  final int post;

  @override
  Widget build(BuildContext context) {
    final gain = post - pre;
    Widget score(String label, int value) => Expanded(
      child: Column(
        children: [
          Text(
            '$value%',
            style: const TextStyle(
              fontSize: 34,
              height: 1.1,
              fontWeight: FontWeight.w800,
              letterSpacing: -1,
              color: QuestColors.ink,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
              color: QuestColors.muted,
            ),
          ),
        ],
      ),
    );
    return ClayCard(
      child: Column(
        children: [
          Row(
            children: [
              score('Pre-test', pre),
              const Icon(
                PhosphorIconsBold.arrowRight,
                size: 22,
                color: QuestColors.coral,
              ),
              score('Post-test', post),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            gain > 0
                ? 'You went up by $gain points!'
                : gain == 0
                ? pre == 100
                      ? 'A perfect score both times!'
                      : 'Same score as before. Read the story again to learn more.'
                : 'Read the story again to remember the safe steps.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              height: 1.4,
              fontWeight: FontWeight.w800,
              color: QuestColors.ink,
            ),
          ),
        ],
      ),
    );
  }
}
