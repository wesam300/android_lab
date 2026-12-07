import 'package:flutter/material.dart';

import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/study_screen.dart';

/// Review questions of Lab 6 in expandable card / quiz form.
class Lab6StudyScreen extends StatelessWidget {
  const Lab6StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StudyScreen(
      heroTag: 'lab6-study',
      icon: Icons.quiz_outlined,
      title: l10n.studyTitle,
      subtitle: l10n.lab6Title,
      questions: <StudyQuestion>[
        StudyQuestion(question: l10n.lab6Q1, answer: l10n.lab6A1),
        StudyQuestion(question: l10n.lab6Q2, answer: l10n.lab6A2),
        StudyQuestion(question: l10n.lab6Q3, answer: l10n.lab6A3),
        StudyQuestion(question: l10n.lab6Q4, answer: l10n.lab6A4),
        StudyQuestion(question: l10n.lab6Q5, answer: l10n.lab6A5),
        StudyQuestion(question: l10n.lab6Q6, answer: l10n.lab6A6),
      ],
    );
  }
}
