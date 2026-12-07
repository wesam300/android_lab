import 'package:flutter/material.dart';

import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/study_screen.dart';

/// Review questions of Lab 5 in expandable card / quiz form.
class Lab5StudyScreen extends StatelessWidget {
  const Lab5StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StudyScreen(
      heroTag: 'lab5-study',
      icon: Icons.quiz_outlined,
      title: l10n.studyTitle,
      subtitle: l10n.lab5Title,
      questions: <StudyQuestion>[
        StudyQuestion(question: l10n.lab5Q1, answer: l10n.lab5A1),
        StudyQuestion(question: l10n.lab5Q2, answer: l10n.lab5A2),
        StudyQuestion(question: l10n.lab5Q3, answer: l10n.lab5A3),
        StudyQuestion(question: l10n.lab5Q4, answer: l10n.lab5A4),
        StudyQuestion(question: l10n.lab5Q5, answer: l10n.lab5A5),
        StudyQuestion(question: l10n.lab5Q6, answer: l10n.lab5A6),
        StudyQuestion(question: l10n.lab5Q7, answer: l10n.lab5A7),
      ],
    );
  }
}
