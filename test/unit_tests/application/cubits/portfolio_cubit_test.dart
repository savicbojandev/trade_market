import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:multiple_result/multiple_result.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/domain/adapters/random_adapter.dart";
import "package:trade_market/domain/models/balance_model.dart";
import "package:trade_market/domain/models/instrument_model.dart";
import "package:trade_market/domain/models/portfolio_model.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/models/position_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

class MockPortfolioRepository extends Mock implements PortfolioRepository {}
class MockRandomAdapter extends Mock implements RandomAdapter {}

class TestPortfolioCubit extends PortfolioCubit {
  TestPortfolioCubit({
    required PortfolioRepository repo,
    required RandomAdapter adapter,
  }) : super(portfolioRepository: repo, randomAdapter: adapter);

  bool _ignoredFirstCall = false;

  @override
  Future<void> getPortfolio() async {
    if (!_ignoredFirstCall) {
      _ignoredFirstCall = true;
      return; // preskoči auto-poziv iz konstruktora
    }
    return super.getPortfolio();
  }
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  late MockPortfolioRepository repo;
  late MockRandomAdapter adapter;

  setUpAll(() {
    registerFallbackValue(
      PortfolioResponseModel(
        portfolio: PortfolioModel(
          balance: BalanceModel(netValue: 0, pnl: 0, pnlPercentage: 0),
          positions: const [],
        ),
      ),
    );
  });

  PortfolioResponseModel buildModel({
    required List<PositionModel> positions,
    BalanceModel? balance,
  }) =>
      PortfolioResponseModel(
        portfolio: PortfolioModel(
          balance:
              balance ?? BalanceModel(netValue: 1000, pnl: 10, pnlPercentage: 1),
          positions: positions,
        ),
      );

  PositionModel pos({
    required String ticker,
    String? name,
    double price = 10,
    double qty = 1,
    String currency = "USD",
  }) =>
      PositionModel(
        instrument: InstrumentModel(
          ticker: ticker,
          name: name ?? ticker,
          lastTradedPrice: price,
          currency: currency,
          exchange: "NYSE",
        ),
        quantity: qty,
        marketValue: price * qty,
        pnl: 0,
        pnlPercentage: 0,
        averagePrice: 0,
        cost: 0,
      );

  setUp(() {
    repo = MockPortfolioRepository();
    adapter = MockRandomAdapter();

    when(() => adapter.updatePortfolio(any()))
        .thenAnswer((i) => i.positionalArguments.first);

    when(() => repo.loadPortfolio).thenAnswer((_) => const Stream.empty());

    when(() => repo.close()).thenReturn(null);
  });

  group("PortfolioCubit", () {
    blocTest<TestPortfolioCubit, PortfolioState>(
      "emits [Loading, Success] na getPortfolio success",
      build: () {
        final model =
            buildModel(positions: [pos(ticker: "AAPL", name: "Apple Inc")]);
        when(() => repo.getPortfolio()).thenAnswer((_) async => Success(model));
        return TestPortfolioCubit(repo: repo, adapter: adapter);
      },
      act: (c) async {
        await c.getPortfolio(); 
      },
      expect: () => [
        isA<PortfolioLoadingState>(),
        isA<PortfolioSuccessState>(),
      ],
      verify: (_) {
        verify(() => repo.getPortfolio()).called(1);
      },
    );

    blocTest<TestPortfolioCubit, PortfolioState>(
      "emits [Loading, Empty] kada nema pozicija",
      build: () {
        final model = buildModel(positions: []);
        when(() => repo.getPortfolio()).thenAnswer((_) async => Success(model));
        return TestPortfolioCubit(repo: repo, adapter: adapter);
      },
      act: (c) async {
        await c.getPortfolio();
      },
      expect: () => [
        isA<PortfolioLoadingState>(),
        isA<PortfolioEmptyState>(),
      ],
    );

    blocTest<TestPortfolioCubit, PortfolioState>(
      "emits [Loading, Failure] na error",
      build: () {
        when(() => repo.getPortfolio())
            .thenAnswer((_) async => Error(TMError(message: "Network error")));
        return TestPortfolioCubit(repo: repo, adapter: adapter);
      },
      act: (c) async {
        await c.getPortfolio();
      },
      expect: () => [
        isA<PortfolioLoadingState>(),
        isA<PortfolioFailureState>(),
      ],
    );

    blocTest<TestPortfolioCubit, PortfolioState>(
      "searchPositions filtrira po ticker-u ILI imenu (case-insensitive)",
      build: () {
        final model = buildModel(positions: [
          pos(ticker: "AAPL", name: "Apple Inc"),
          pos(ticker: "TSLA", name: "Tesla"),
          pos(ticker: "MSFT", name: "Microsoft"),
        ]);
        when(() => repo.getPortfolio()).thenAnswer((_) async => Success(model));
        return TestPortfolioCubit(repo: repo, adapter: adapter);
      },
      act: (c) async {
        await c.getPortfolio(); 
        c.searchPositions("apple"); 
      },
      expect: () => [
        isA<PortfolioLoadingState>(),
        isA<PortfolioSuccessState>(), 
        isA<PortfolioSuccessState>().having(
          (s) => s.searchedPortfolio?.portfolio.positions.length,
          "filtered count",
          1,
        ), 
      ],
    );
  });
}
