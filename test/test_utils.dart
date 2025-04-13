import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";

Widget makeTestableWidget({required Widget child}) => MaterialApp(home: child);

Future<void> pumpWidget(WidgetTester tester, Widget widget) async {
  await tester.pumpWidget(widget);
  await tester.pumpAndSettle();
}

Future<BuildContext> pumpAndWaitLocalizedWidgetWithProviders({
  required List<BlocProvider> blocProviders,
  required WidgetTester tester,
  required Widget widget,
}) async {
  late BuildContext buildContext;

  await tester.pumpWidget(
    MultiBlocProvider(
      providers: blocProviders,
      child: MaterialApp(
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
