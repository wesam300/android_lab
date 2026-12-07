import 'package:flutter/material.dart';

import '../../../core/utils/context_extensions.dart';
import '../../../core/widgets/study_screen.dart';

/// Review questions of Lab 4 in expandable card / quiz form.
class Lab4StudyScreen extends StatelessWidget {
  const Lab4StudyScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return StudyScreen(
      heroTag: 'lab4-study',
      icon: Icons.quiz_outlined,
      title: l10n.studyTitle,
      subtitle: l10n.lab4Title,
      questions: <StudyQuestion>[
        StudyQuestion(question: l10n.lab4Q1, answer: l10n.lab4A1),
        StudyQuestion(question: l10n.lab4Q2, answer: l10n.lab4A2),
        StudyQuestion(question: l10n.lab4Q3, answer: l10n.lab4A3),
        StudyQuestion(question: l10n.lab4Q4, answer: l10n.lab4A4),
      ],
    );
  }
}
