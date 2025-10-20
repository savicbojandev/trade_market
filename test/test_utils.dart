import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";

// L10n
import "package:trade_market/l10n/app_localizations.dart";

Widget makeTestableWidget({
  required Widget child,
  Locale locale = const Locale("en"),
}) => MaterialApp(
    debugShowCheckedModeBanner: false,
    locale: locale,
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    theme: ThemeData(useMaterial3: true),
    builder: (context, widget) => MediaQuery(
      data: const MediaQueryData(
        textScaler: TextScaler.noScaling,
        boldText: false,
      ),
      child: widget ?? const SizedBox.shrink(),
    ),
    home: child,
  );

Future<void> pumpWidget(WidgetTester tester, Widget widget) async {
  await tester.pumpWidget(widget);
  await tester.pumpAndSettle();
}

Future<BuildContext> pumpAndWaitLocalizedWidgetWithProviders({
  required List<BlocProvider> blocProviders,
  required WidgetTester tester,
  required Widget widget,
  Locale locale = const Locale("en"),
}) async {
  late BuildContext buildContext;

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: blocProviders,
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        locale: locale,
        localizationsDelegates: AppLocalizations.localizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
        theme: ThemeData(useMaterial3: true),
        builder: (context, w) => MediaQuery(
          data: const MediaQueryData(
            textScaler: TextScaler.noScaling,
            boldText: false,
          ),
          child: w ?? const SizedBox.shrink(),
        ),
        home: Material(
          child: Builder(
            builder: (context) {
              buildContext = context;
              return widget;
            },
          ),
        ),
      ),
    ),
  );

  await tester.pump();
  await tester.pump();

  return buildContext;
}
