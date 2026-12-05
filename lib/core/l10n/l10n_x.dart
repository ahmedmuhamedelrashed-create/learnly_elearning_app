import 'package:flutter/widgets.dart';

import '../../l10n/generated/app_localizations.dart';
import 'localized_text.dart';

extension BuildContextL10n on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this);

  /// Picks the catalog text for the active app locale.
  String tr(LocalizedText text) => text.resolve(Localizations.localeOf(this));
}
