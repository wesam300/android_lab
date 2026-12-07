import 'package:flutter/material.dart';

import '../utils/context_extensions.dart';
import 'lab_scaffold.dart';
import 'state_views.dart';

/// One review question with its short answer.
class StudyQuestion {
  const StudyQuestion({required this.question, required this.answer});

  final String question;
  final String answer;
}

enum StudyMode { cards, quiz }

/// Shared "Self-Test" screen used by all four labs.
///
/// Android counterpart: the review section at the end of every lab sheet;
/// here it becomes expandable cards plus a simple flashcard/quiz mode.
class StudyScreen extends StatefulWidget {
  const StudyScreen({
    super.key,
    required this.heroTag,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.questions,
  });

  final String heroTag;
  final String title;
  final String subtitle;
  final IconData icon;
  final List<StudyQuestion> questions;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  StudyMode _mode = StudyMode.cards;
  int _index = 0;
  bool _revealed = false;
  final Set<int> _known = <int>{};

  void _goTo(int index) {
    setState(() {
      _index = index.clamp(0, widget.questions.length - 1);
      _revealed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final ColorScheme colors = Theme.of(context).colorScheme;

    if (widget.questions.isEmpty) {
      return LabScaffold(
        heroTag: widget.heroTag,
        icon: widget.icon,
        title: widget.title,
        subtitle: widget.subtitle,
        body: EmptyStateView(title: l10n.emptyState),
      );
    }

    return LabScaffold(
      heroTag: widget.heroTag,
      icon: widget.icon,
      title: widget.title,
      subtitle: widget.subtitle,
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          Padding(
            padding: const EdgeInsets.only(bottom: 14),
            child: Text(
              l10n.studySubtitle,
              style: TextStyle(
                color: colors.onSurfaceVariant,
                height: 1.45,
                fontSize: 13.5,
              ),
            ),
          ),
          SegmentedButton<StudyMode>(
            showSelectedIcon: false,
            segments: <ButtonSegment<StudyMode>>[
              ButtonSegment<StudyMode>(
                value: StudyMode.cards,
                label: Text(l10n.studyModeCards),
                icon: const Icon(Icons.expand_more),
              ),
              ButtonSegment<StudyMode>(
                value: StudyMode.quiz,
                label: Text(l10n.studyModeQuiz),
                icon: const Icon(Icons.quiz_outlined),
              ),
            ],
            selected: <StudyMode>{_mode},
            onSelectionChanged: (Set<StudyMode> value) =>
                setState(() => _mode = value.first),
          ),
          const SizedBox(height: 18),
          if (_mode == StudyMode.cards)
            _CardsList(questions: widget.questions)
          else
            _QuizPane(
              questions: widget.questions,
              index: _index,
              revealed: _revealed,
              known: _known,
              onGoTo: _goTo,
              onReveal: () => setState(() => _revealed = true),
              onMark: (bool known) {
                setState(() {
                  if (known) {
                    _known.add(_index);
                  } else {
                    _known.remove(_index);
                  }
                  if (_index < widget.questions.length - 1) {
                    _index += 1;
                  }
                  _revealed = false;
                });
              },
            ),
        ],
      ),
    );
  }
}

class _CardsList extends StatelessWidget {
  const _CardsList({required this.questions});

  final List<StudyQuestion> questions;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        for (int i = 0; i < questions.length; i++)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: _QuestionCard(
              number: i + 1,
              question: questions[i].question,
              answer: questions[i].answer,
            ),
          ),
      ],
    );
  }
}

class _QuestionCard extends StatelessWidget {
  const _QuestionCard({
    required this.number,
    required this.question,
    required this.answer,
  });

  final int number;
  final String question;
  final String answer;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;

    return Card(
      child: ExpansionTile(
        shape: const Border(),
        collapsedShape: const Border(),
        tilePadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        leading: CircleAvatar(
          radius: 14,
          backgroundColor: colors.primaryContainer,
          foregroundColor: colors.onPrimaryContainer,
          child: Text(
            '$number',
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
          ),
        ),
        title: Text(
          question,
          style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14.5),
        ),
        children: <Widget>[
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.surfaceContainerHighest.withValues(alpha: 0.6),
              borderRadius: BorderRadius.circular(14),
            ),
            child: Text(
              answer,
              style: TextStyle(height: 1.5, color: colors.onSurface),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizPane extends StatelessWidget {
  const _QuizPane({
    required this.questions,
    required this.index,
    required this.revealed,
    required this.known,
    required this.onGoTo,
    required this.onReveal,
    required this.onMark,
  });

  final List<StudyQuestion> questions;
  final int index;
  final bool revealed;
  final Set<int> known;
  final ValueChanged<int> onGoTo;
  final VoidCallback onReveal;
  final ValueChanged<bool> onMark;

  @override
  Widget build(BuildContext context) {
    final ColorScheme colors = Theme.of(context).colorScheme;
    final StudyQuestion current = questions[index];
    final bool last = index == questions.length - 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Row(
          children: <Widget>[
            Text(
              '${index + 1} / ${questions.length}',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: colors.primary,
              ),
            ),
            const Spacer(),
            Text(
              '${known.length} ✓',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                color: colors.tertiary,
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        Card(
          color: colors.surfaceContainerLow,
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Text(
                  current.question,
                  style: Theme.of(context)
                      .textTheme
                      .titleLarge
                      ?.copyWith(fontWeight: FontWeight.w700, height: 1.35),
                ),
                const SizedBox(height: 16),
                if (revealed) ...<Widget>[
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(14),
                    decoration: BoxDecoration(
                      color: colors.primaryContainer.withValues(alpha: 0.65),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Text(
                      current.answer,
                      style: TextStyle(
                        height: 1.5,
                        color: colors.onPrimaryContainer,
                      ),
                    ),
                  ),
                ] else
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: onReveal,
                      icon: const Icon(Icons.visibility_outlined),
                      label: Text(context.l10n.studyReveal),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (revealed)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: () => onMark(false),
                    icon: const Icon(Icons.refresh),
                    label: Text(context.l10n.studyStillLearning),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: FilledButton.icon(
                    onPressed: () => onMark(true),
                    icon: const Icon(Icons.check),
                    label: Text(context.l10n.studyKnown),
                  ),
                ),
              ],
            ),
          ),
        const SizedBox(height: 14),
        Row(
          children: <Widget>[
            IconButton.outlined(
              onPressed: index > 0 ? () => onGoTo(index - 1) : null,
              icon: const Icon(Icons.arrow_back),
              tooltip: context.l10n.studyPrev,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            ),
            const Spacer(),
            if (last)
              Text(
                context.l10n.studyKnownCount(known.length, questions.length),
                style: TextStyle(
                  color: colors.onSurfaceVariant,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            const Spacer(),
            IconButton.outlined(
              onPressed:
                  index < questions.length - 1 ? () => onGoTo(index + 1) : null,
              icon: const Icon(Icons.arrow_forward),
              tooltip: context.l10n.studyNext,
              constraints: const BoxConstraints(minWidth: 48, minHeight: 48),
            ),
          ],
        ),
      ],
    );
  }
}
