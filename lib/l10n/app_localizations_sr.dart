// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Serbian (`sr`).
class AppLocalizationsSr extends AppLocalizations {
  AppLocalizationsSr([String locale = 'sr']) : super(locale);

  @override
  String get appTitle => 'Trade Market';

  @override
  String get home_title => 'Početna';

  @override
  String get nav_portfolio => 'Portfolio';

  @override
  String get nav_markets => 'Tržišta';

  @override
  String get nav_orders => 'Nalozi';

  @override
  String get nav_settings => 'Podešavanja';

  @override
  String get action_buy => 'Kupi';

  @override
  String get action_sell => 'Prodaj';

  @override
  String get action_cancel => 'Otkaži';

  @override
  String get action_refresh => 'Osveži';

  @override
  String get action_try_again => 'Pokušaj ponovo';

  @override
  String get login_title => 'Prijava';

  @override
  String get login_email => 'Email';

  @override
  String get login_password => 'Lozinka';

  @override
  String get login_submit => 'Nastavi';

  @override
  String get error_generic => 'Nešto je pošlo naopako';

  @override
  String get error_network => 'Greška mreže. Pokušaj ponovo.';

  @override
  String error_with_message(String message) {
    return 'Nešto je pošlo naopako:\n$message';
  }

  @override
  String pnl_today(String value) {
    return 'Današnji PnL: $value';
  }

  @override
  String positions_count(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# pozicija',
      one: '# pozicija',
      zero: 'Nema pozicija',
    );
    return '$_temp0';
  }

  @override
  String get portfolio_title => 'Portfolio';

  @override
  String get no_positions_title => 'Nema pronađenih pozicija';

  @override
  String you_have_qty(String qty) {
    return 'Imaš: $qty';
  }

  @override
  String get market_value => 'Vrednost na tržištu';

  @override
  String get balance_title => 'Stanje';
}
