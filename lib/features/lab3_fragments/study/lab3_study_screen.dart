import 'package:flutter/material.dart';

import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/study_screen.dart';

/// Review questions of Lab 3 in expandable card / quiz form.
class Lab3StudyScreen extends StatelessWidget {
  const Lab3StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StudyScreen(
      heroTag: 'lab3-study',
      icon: Icons.quiz_outlined,
      title: l10n.studyTitle,
      subtitle: l10n.lab3Title,
      questions: <StudyQuestion>[
        StudyQuestion(question: l10n.lab3Q1, answer: l10n.lab3A1),
        StudyQuestion(question: l10n.lab3Q2, answer: l10n.lab3A2),
        StudyQuestion(question: l10n.lab3Q3, answer: l10n.lab3A3),
        StudyQuestion(question: l10n.lab3Q4, answer: l10n.lab3A4),
        StudyQuestion(question: l10n.lab3Q5, answer: l10n.lab3A5),
      ],
    );
  }
}
