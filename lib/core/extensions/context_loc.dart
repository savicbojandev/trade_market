import "package:flutter/widgets.dart";
import "package:trade_market/l10n/app_localizations.dart";

extension ContextLoc on BuildContext {
  AppLocalizations get loc => AppLocalizations.of(this)!;
}
