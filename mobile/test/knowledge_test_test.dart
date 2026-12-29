import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:safetyquest_mobile/core/api/quest_api.dart';
import 'package:safetyquest_mobile/features/lessons/answer_record.dart';
import 'package:safetyquest_mobile/features/lessons/knowledge_checks.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_catalog.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_models.dart';
import 'package:safetyquest_mobile/features/lessons/lesson_screen.dart';

import 'lesson_learn_screen_test.dart' show lessonTestApp;
import 'widget_test.dart' show capture, phoneSize, tapVisible;

/// Records every test sent; [status] makes the server refuse them.
class TestApi extends QuestApi {
  final sent = <Map<String, dynamic>>[];
  final routes = <String>[];
  int? status;
  @override
  Future<Map<String, dynamic>> request(
    String route, {
    Map<String, dynamic>? data,
  }) async {
    routes.add(route);
    if (route == 'attempt') return {'ok': true, 'attemptsLeft': 0};
    if (route != 'knowledge-test') return {};
    if (status != null) throw ApiException('No.', status!);
    sent.add(data!);
    return {'ok': true, 'score': testPercent(data['answers'] as List)};
  }
}

const _scene = Scene(sky: [Color(0xFFFFF4E4), Color(0xFFFBE3CF)]);
final _lesson = LessonContent(
  key: 'earthquake',
  title: 'Earthquake Safety',
  emoji: '🧭',
  color: const Color(0xFFD6E7EF),
  badge: 'Ready',
  badgeEmoji: '🧭',
  matches: (_) => false,
  story: const [
    StoryPage(title: 'Warm-up', text: 'A short moment.', scene: _scene),
  ],
  quiz: const [
    QuizQuestion(
      prompt: 'Check question?',
      choices: [
        Choice('', 'Check right', correct: true),
        Choice('', 'Check wrong'),
      ],
      explain: 'Because.',
    ),
  ],
  simulation: const [
    SimStep(
      kind: SimKind.chooseAction,
      alert: 'Shaking!',
      prompt: 'What now?',
      scene: _scene,
      debrief: 'Safe.',
      choices: [
        Choice('', 'Safe move', correct: true),
        Choice('', 'Unsafe move'),
      ],
    ),
  ],
);

Widget _screen(
  QuestApi api, {
  Map<String, dynamic> lesson = const {},
  LessonProgress progress = const LessonProgress(),
  GlobalKey? key,
}) => lessonTestApp(
  LessonScreen(
    api: api,
    content: _lesson,
    lesson: {
      'id': 2,
      'name': 'Earthquake Safety',
      'practice': true,
      'attemptsLeft': 1,
      ...lesson,
    },
    studentId: 'SQ-001',
    passMark: 70,
    progress: progress,
  ),
  key: key,
);

final _bank = knowledgeChecks['earthquake']!;

/// Answers the question on screen, whichever it is, and moves on.
Future<void> _answer(WidgetTester tester, {required bool right}) async {
  final question = _bank.singleWhere(
    (q) => find.text(q.prompt).evaluate().isNotEmpty,
  );
  final choice = question.choices.firstWhere((c) => c.correct == right);
  await tapVisible(tester, find.text(choice.label));
  final finish = find.text('Finish').evaluate().isNotEmpty;
  await tapVisible(tester, find.text(finish ? 'Finish' : 'Next'));
}

void main() {
  setUp(() {
    SharedPreferences.setMockInitialValues({});
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  test('every lesson has ten test questions with one right answer each', () {
    expect(knowledgeChecks.keys.toSet(), {for (final l in lessonCatalog) l.key});
    for (final entry in knowledgeChecks.entries) {
      expect(entry.value, hasLength(10), reason: entry.key);
      expect({for (final q in entry.value) q.prompt}, hasLength(10));
      for (final q in entry.value) {
        expect(q.choices.where((c) => c.correct), hasLength(1), reason: q.prompt);
        expect({for (final c in q.choices) c.label}, hasLength(q.choices.length));
        expect(q.explain, isNotEmpty);
      }
    }
  });

  testWidgets('pre-test, lesson, practical, then the same post-test', (
    tester,
  ) async {
    phoneSize(tester);
    final api = TestApi();
    addTearDown(api.dispose);
    final key = GlobalKey();
    await tester.pumpWidget(_screen(api, key: key));
    await tester.pumpAndSettle();
    await capture(tester, key, 'test_intro');

    // The lesson cannot start before the pre-test.
    expect(find.text('Start Quest'), findsNothing);
    await tapVisible(tester, find.text('Start Pre-test'));
    // Next does nothing until something is picked, and a pick shows no verdict.
    await tapVisible(tester, find.text('Next'));
    expect(find.text('QUESTION 1 OF 10'), findsOneWidget);
    await tapVisible(tester, find.text('Run outside'));
    expect(find.text(_bank.first.explain), findsNothing);
    expect(find.byIcon(Icons.close_rounded), findsNothing);
    await capture(tester, key, 'test_question');
    for (var i = 0; i < 10; i++) {
      await _answer(tester, right: i < 4);
    }
    expect(find.text('Pre-test done!'), findsOneWidget);
    expect(find.textContaining('40%'), findsNothing);
    await capture(tester, key, 'test_pre_done');
    expect(api.sent.single['test'], 'pre');

    await tapVisible(tester, find.text('Start the lesson'));
    await tapVisible(tester, find.text('Start Check'));
    await tapVisible(tester, find.text('Check right'));
    await tapVisible(tester, find.text('Continue'));
    expect(find.text('Start Post-test'), findsNothing);

    // The timer of a running simulation never settles.
    Future<void> tap(String text) async {
      await tester.ensureVisible(find.text(text));
      await tester.pump();
      await tester.tap(find.text(text));
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 600));
    }

    await tap('Start Simulation');
    await tap('Safe move');
    await tap('See my results');
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Start Post-test'));
    for (var i = 0; i < 10; i++) {
      await _answer(tester, right: i != 0);
    }
    expect(find.text('40%'), findsOneWidget);
    expect(find.text('90%'), findsOneWidget);
    expect(find.text('You went up by 50 points!'), findsOneWidget);
    await capture(tester, key, 'test_results');

    // Shuffled on screen, but stored question by question like the pre-test.
    List<Object?> prompts(Map<String, dynamic> row) => [
      for (final a in row['answers'] as List) (a as Map)['prompt'],
    ];
    expect(api.sent, hasLength(2));
    expect(prompts(api.sent[1]), prompts(api.sent[0]));
    expect(api.sent[1].containsKey('studentId'), isFalse);
    expect(tester.takeException(), isNull);
  });

  testWidgets('a lesson without a practical opens the post-test after Check', (
    tester,
  ) async {
    phoneSize(tester);
    final api = TestApi();
    addTearDown(api.dispose);
    await tester.pumpWidget(
      _screen(
        api,
        lesson: {'practice': false, 'attemptsLeft': 0, 'learnOnly': true},
        progress: const LessonProgress(learned: true, preScore: 0),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Start Post-test'), findsOneWidget);
  });

  testWidgets('a practical the teacher has not opened keeps the post-test shut', (
    tester,
  ) async {
    phoneSize(tester);
    final api = TestApi();
    addTearDown(api.dispose);
    await tester.pumpWidget(
      _screen(
        api,
        lesson: {'practice': false, 'attemptsLeft': 0},
        progress: const LessonProgress(learned: true, preScore: 40),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Start Post-test'), findsNothing);
    expect(find.text('Review Story'), findsOneWidget);
  });

  testWidgets('a lesson already read before this feature is never tested', (
    tester,
  ) async {
    phoneSize(tester);
    final api = TestApi();
    addTearDown(api.dispose);
    await tester.pumpWidget(
      _screen(
        api,
        lesson: {'practiced': true},
        progress: const LessonProgress(learned: true, quizBest: 80),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('Start Simulation'), findsOneWidget);
    expect(find.text('Pre-test'), findsNothing);
    expect(find.text('Post-test'), findsNothing);
  });

  testWidgets('a pre-test taken offline is not asked for again', (
    tester,
  ) async {
    phoneSize(tester);
    final api = TestApi();
    addTearDown(api.dispose);
    await PendingTests.save({
      'studentId': 'SQ-001',
      'moduleId': 2,
      'test': 'pre',
      'answers': [choiceRecord(_bank.first, 2)],
    });
    await tester.pumpWidget(_screen(api));
    await tester.pumpAndSettle();
    expect(find.text('Start Pre-test'), findsNothing);
    expect(find.text('Start Quest'), findsOneWidget);
  });

  test('unsent tests wait for the server and keep the first answers', () async {
    final api = TestApi();
    addTearDown(api.dispose);
    Map<String, dynamic> row(String test, int pick) => {
      'studentId': 'SQ-001',
      'moduleId': 2,
      'test': test,
      'answers': [choiceRecord(_bank.first, pick)],
    };
    await PendingTests.save(row('pre', 0));
    await PendingTests.save(row('pre', 2));
    await PendingTests.save(row('post', 2));
    final rows = await PendingTests.all('SQ-001');
    expect(rows, hasLength(2));
    expect(PendingTests.scoreIn(rows, 2, 'pre'), 0);
    expect(PendingTests.scoreIn(rows, 2, 'post'), 100);

    for (final status in [0, 401, 429, 503]) {
      api.status = status;
      expect(await PendingTests.send(api, rows.first), isNull);
      expect(await PendingTests.all('SQ-001'), hasLength(2));
    }
    // A post-test waits for its unsent pre-test, but not for one that is gone.
    api.status = 409;
    await PendingTests.send(api, rows.last);
    expect(await PendingTests.all('SQ-001'), hasLength(2));
    api.status = null;
    expect(await PendingTests.send(api, rows.first), 0);
    api.status = 409;
    await PendingTests.send(api, rows.last);
    expect(await PendingTests.all('SQ-001'), isEmpty);
  });
}
