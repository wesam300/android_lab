import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../l10n/generated/app_localizations.dart';

/// Metadata of one lab card on the home screen.
class LabInfo {
  const LabInfo({
    required this.id,
    required this.title,
    required this.description,
    required this.icon,
    required this.route,
    required this.studyRoute,
    required this.colors,
  });

  /// Stable id, also used as the Hero tag and the "visited" key.
  final String id;
  final String title;
  final String description;
  final IconData icon;
  final String route;
  final String studyRoute;
  final List<Color> colors;

  /// The five labs, fully localized.
  static List<LabInfo> all(AppLocalizations l10n) => <LabInfo>[
        LabInfo(
          id: 'lab2',
          title: l10n.lab2Title,
          description: l10n.lab2CardDesc,
          icon: Icons.login_rounded,
          route: Routes.lab2,
          studyRoute: Routes.lab2Study,
          colors: const <Color>[Color(0xFF8E24AA), Color(0xFF5C6BC0)],
        ),
        LabInfo(
          id: 'lab3',
          title: l10n.lab3Title,
          description: l10n.lab3CardDesc,
          icon: Icons.view_agenda_outlined,
          route: Routes.lab3,
          studyRoute: Routes.lab3Study,
          colors: const <Color>[Color(0xFF5C6BC0), Color(0xFF7E57C2)],
        ),
        LabInfo(
          id: 'lab4',
          title: l10n.lab4Title,
          description: l10n.lab4CardDesc,
          icon: Icons.alt_route_outlined,
          route: Routes.lab4,
          studyRoute: Routes.lab4Study,
          colors: const <Color>[Color(0xFF26A69A), Color(0xFF42A5F5)],
        ),
        LabInfo(
          id: 'lab5',
          title: l10n.lab5Title,
          description: l10n.lab5CardDesc,
          icon: Icons.folder_open_outlined,
          route: Routes.lab5,
          studyRoute: Routes.lab5Study,
          colors: const <Color>[Color(0xFFEF6C00), Color(0xFFF06292)],
        ),
        LabInfo(
          id: 'lab6',
          title: l10n.lab6Title,
          description: l10n.lab6CardDesc,
          icon: Icons.storage_outlined,
          route: Routes.lab6,
          studyRoute: Routes.lab6Study,
          colors: const <Color>[Color(0xFF3949AB), Color(0xFF00897B)],
        ),
      ];
}
