import 'package:flutter/material.dart';

import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/study_screen.dart';

/// Self-test questions of Lab 2 (the "Self-test questions" block of the
/// lab sheet) in expandable card / quiz form, each with its Flutter
/// counterpart.
class Lab2StudyScreen extends StatelessWidget {
  const Lab2StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StudyScreen(
      heroTag: 'lab2-study',
      icon: Icons.quiz_outlined,
      title: l10n.studyTitle,
      subtitle: l10n.lab2Title,
      questions: <StudyQuestion>[
        StudyQuestion(question: l10n.lab2Q1, answer: l10n.lab2A1),
        StudyQuestion(question: l10n.lab2Q2, answer: l10n.lab2A2),
        StudyQuestion(question: l10n.lab2Q3, answer: l10n.lab2A3),
        StudyQuestion(question: l10n.lab2Q4, answer: l10n.lab2A4),
        StudyQuestion(question: l10n.lab2Q5, answer: l10n.lab2A5),
        StudyQuestion(question: l10n.lab2Q6, answer: l10n.lab2A6),
        StudyQuestion(question: l10n.lab2Q7, answer: l10n.lab2A7),
        StudyQuestion(question: l10n.lab2Q8, answer: l10n.lab2A8),
      ],
    );
  }
}
