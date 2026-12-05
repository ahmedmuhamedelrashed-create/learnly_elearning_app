import 'dart:ui';

import 'package:equatable/equatable.dart';

/// Content that ships in both languages (course titles, lesson bodies, quiz
/// questions). UI chrome lives in ARB files; *data* lives here, because it
/// comes from the catalog, not from the app bundle's l10n.
class LocalizedText extends Equatable {
  const LocalizedText({required this.en, required this.ar});

  factory LocalizedText.fromJson(Map<String, dynamic> json) =>
      LocalizedText(en: json['en'] as String, ar: json['ar'] as String);

  final String en;
  final String ar;

  String resolve(Locale locale) => locale.languageCode == 'ar' ? ar : en;

  @override
  List<Object?> get props => [en, ar];
}
