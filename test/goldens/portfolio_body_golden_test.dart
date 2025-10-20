import "package:bloc_test/bloc_test.dart";
import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/domain/models/balance_model.dart";
import "package:trade_market/domain/models/instrument_model.dart";
import "package:trade_market/domain/models/portfolio_model.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/models/position_model.dart";
import "package:trade_market/infrastructure/models/td_error.dart";
import "package:trade_market/l10n/app_localizations.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_body.dart";

class MockPortfolioCubit extends MockCubit<PortfolioState>
    implements PortfolioCubit {}

Future<void> _pumpGolden(
  WidgetTester tester, {
  required PortfolioState state,
  Size surface = const Size(390, 844),
}) async {
  final mockCubit = MockPortfolioCubit();
  when(() => mockCubit.state).thenReturn(state);

  await tester.binding.setSurfaceSize(surface);
  addTearDown(() async {
    await tester.binding.setSurfaceSize(null);
  });

  await tester.pumpWidget(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: const Locale("en"), 
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      supportedLocales: AppLocalizations.supportedLocales,
      theme: ThemeData(useMaterial3: true),
      builder: (context, child) => MediaQuery(
        data: const MediaQueryData(
          textScaler: TextScaler.noScaling,
          boldText: false,
        ),
        child: child ?? const SizedBox.shrink(),
      ),
      home: BlocProvider<PortfolioCubit>.value(
        value: mockCubit,
        child: const Scaffold(body: PortfolioBody()),
      ),
    ),
  );

  await tester.pumpAndSettle(const Duration(milliseconds: 200));
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  PortfolioResponseModel successModel() => PortfolioResponseModel(
        portfolio: PortfolioModel(
          balance: BalanceModel(
            netValue: 1234.56,
            pnl: 78.9,
            pnlPercentage: 6.4,
          ),
          positions: [
            PositionModel(
              instrument: InstrumentModel(
                ticker: "AAPL",
                name: "Apple Inc.",
                lastTradedPrice: 150.25,
                currency: "USD",
                exchange: "NASDAQ",
              ),
              marketValue: 1500.75,
              quantity: 10,
              pnl: 25.5,
              pnlPercentage: 1.75,
              averagePrice: 0,
              cost: 0,
            ),
            PositionModel(
              instrument: InstrumentModel(
                ticker: "MSFT",
                name: "Microsoft",
                lastTradedPrice: 310.10,
                currency: "USD",
                exchange: "NASDAQ",
              ),
              marketValue: 620.20,
              quantity: 2,
              pnl: 5.2,
              pnlPercentage: 0.85,
              averagePrice: 0,
              cost: 0,
            ),
          ],
        ),
      );

  testWidgets("PortfolioBody – Success (golden)", (tester) async {
    final model = successModel();
    final state = PortfolioSuccessState(
      portfolio: model,
      searchedPortfolio: model,
    );

    await _pumpGolden(tester, state: state);

    await expectLater(
      find.byType(PortfolioBody),
      matchesGoldenFile("goldens/portfolio_body_success.png"),
    );
  });

  testWidgets("PortfolioBody – Empty (golden)", (tester) async {
    const state = PortfolioEmptyState();

    await _pumpGolden(tester, state: state);

    await expectLater(
      find.byType(PortfolioBody),
      matchesGoldenFile("goldens/portfolio_body_empty.png"),
    );
  });

  testWidgets("PortfolioBody – Failure (golden)", (tester) async {
    final state = PortfolioFailureState(
      TMError(message: "Network error"),
      portfolio: null,
      searchedPortfolio: null,
    );

    await _pumpGolden(tester, state: state);

    await expectLater(
      find.byType(PortfolioBody),
      matchesGoldenFile("goldens/portfolio_body_failure.png"),
    );
  });
}
