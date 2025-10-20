// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Trade Market';

  @override
  String get home_title => 'Home';

  @override
  String get nav_portfolio => 'Portfolio';

  @override
  String get nav_markets => 'Markets';

  @override
  String get nav_orders => 'Orders';

  @override
  String get nav_settings => 'Settings';

  @override
  String get action_buy => 'Buy';

  @override
  String get action_sell => 'Sell';

  @override
  String get action_cancel => 'Cancel';

  @override
  String get action_refresh => 'Refresh';

  @override
  String get action_try_again => 'Try again';

  @override
  String get login_title => 'Sign In';

  @override
  String get login_email => 'Email';

  @override
  String get login_password => 'Password';

  @override
  String get login_submit => 'Continue';

  @override
  String get error_generic => 'Something went wrong';

  @override
  String get error_network => 'Network error. Please try again.';

  @override
  String error_with_message(String message) {
    return 'Something went wrong:\n$message';
  }

  @override
  String pnl_today(String value) {
    return 'PnL today: $value';
  }

  @override
  String positions_count(num count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '# positions',
      one: '# position',
      zero: 'No positions',
    );
    return '$_temp0';
  }

  @override
  String get portfolio_title => 'Portfolio';

  @override
  String get no_positions_title => 'No positions found';

  @override
  String you_have_qty(String qty) {
    return 'You have: $qty';
  }

  @override
  String get market_value => 'Market value';

  @override
  String get balance_title => 'Balance';
}
