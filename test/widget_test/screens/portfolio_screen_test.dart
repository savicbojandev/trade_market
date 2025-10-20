import "dart:ui";

import "package:bloc_test/bloc_test.dart";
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
import "package:trade_market/presentation/screens/portfolio/widgets/filter_button.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_body.dart";

import "../../test_utils.dart";

class MockPortfolioCubit extends MockCubit<PortfolioState>
    implements PortfolioCubit {}

void main() {
  late MockPortfolioCubit mockPortfolioCubit;

  setUp(() {
    mockPortfolioCubit = MockPortfolioCubit();

    final mockModel = PortfolioResponseModel(
      portfolio: PortfolioModel(
        balance: BalanceModel(netValue: 1234.56, pnl: 78.9, pnlPercentage: 6.4),
        positions: [
          PositionModel(
            instrument: InstrumentModel(
              ticker: "AAPL",
              name: "Apple Inc.",
              lastTradedPrice: 150.25,
              currency: "USD",
              exchange: "EUR",
            ),
            marketValue: 1500.75,
            quantity: 10,
            pnl: 25.5,
            pnlPercentage: 1.75,
            averagePrice: 0,
            cost: 0,
          ),
        ],
      ),
    );

    when(() => mockPortfolioCubit.state).thenReturn(
      PortfolioSuccessState(portfolio: mockModel, searchedPortfolio: mockModel),
    );
  });

  Future<void> setupWidget(WidgetTester tester) async {
    await pumpAndWaitLocalizedWidgetWithProviders(
      blocProviders: [
        BlocProvider<PortfolioCubit>.value(value: mockPortfolioCubit),
      ],
      tester: tester,
      widget: makeTestableWidget(child: const PortfolioBody(), locale: const Locale("en")),
    );
  }

  testWidgets("PortfolioBody renders balance and stock items correctly", (tester) async {
    await setupWidget(tester);
    await tester.pumpAndSettle();

    expect(find.text("Portfolio"), findsOneWidget);

    expect(find.text("1234.56"), findsOneWidget);
    expect(find.text("78.90"), findsOneWidget);
    expect(find.text("6.40%"), findsOneWidget);

    expect(find.text("AAPL"), findsOneWidget);
    expect(find.text("Apple Inc."), findsOneWidget);
    expect(find.text("150.25"), findsOneWidget);
    expect(find.text("USD"), findsOneWidget);
    expect(find.text("1500.75"), findsOneWidget);
    expect(find.text("You have: 10.00"), findsOneWidget);
    expect(find.text("25.50  1.75%"), findsOneWidget);

    expect(find.byType(FilterButton), findsOneWidget);
  });

  testWidgets("PortfolioBody shows EmptyView when state is PortfolioEmptyState", (tester) async {
    when(() => mockPortfolioCubit.state).thenReturn(const PortfolioEmptyState());

    await setupWidget(tester);
    await tester.pumpAndSettle();

    expect(find.text("No positions found"), findsOneWidget);
    expect(find.byType(FilterButton), findsOneWidget);
  });

  testWidgets("PortfolioBody shows FailureView when state is PortfolioFailureState", (tester) async {
    when(() => mockPortfolioCubit.state).thenReturn(
      PortfolioFailureState(
        TMError(message: "Network error"),
        portfolio: null,
        searchedPortfolio: null,
      ),
    );

    await setupWidget(tester);
    await tester.pumpAndSettle();

    expect(find.textContaining("Something went wrong"), findsOneWidget);
    expect(find.byType(FilterButton), findsOneWidget);
  });
}
