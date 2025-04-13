import "package:bloc_test/bloc_test.dart";
import "package:flutter_test/flutter_test.dart";
import "package:mocktail/mocktail.dart";
import "package:multiple_result/multiple_result.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/domain/adapters/random_adapter.dart";
import "package:trade_market/domain/models/balance_model.dart";
import "package:trade_market/domain/models/portfolio_model.dart";
import "package:trade_market/domain/models/portfolio_response_model.dart";
import "package:trade_market/domain/repos/portfolio/portfolio_repository.dart";
import "package:trade_market/infrastructure/models/td_error.dart";

import "../../../mocks/mock_random_adapter.dart";

class MockPortfolioRepository extends Mock implements PortfolioRepository {}

void main() {
  group("PortfolioCubit", () {
    late PortfolioCubit portfolioCubit;
    late MockRandomAdapter mockRandomAdapter;
    late MockPortfolioRepository mockPortfolioRepository;
    late PortfolioResponseModel mockModel;

    setUp(() {
      mockRandomAdapter = MockRandomAdapter();
      mockPortfolioRepository = MockPortfolioRepository();
      mockModel = PortfolioResponseModel(
        portfolio: PortfolioModel(
          balance: BalanceModel(netValue: 0, pnl: 0, pnlPercentage: 0),
          positions: [],
        ),
      );
      when(() => mockPortfolioRepository.close()).thenAnswer((_) async {});

      when(
        () => mockPortfolioRepository.getPortfolio(),
      ).thenAnswer((_) async => Result.success(mockModel));

      when(
        () => mockPortfolioRepository.loadPortfolio,
      ).thenAnswer((_) => Stream.value(mockModel));

      portfolioCubit = PortfolioCubit(
        randomAdapter: mockRandomAdapter,
        portfolioRepository: mockPortfolioRepository,
      );
    });

    blocTest<PortfolioCubit, PortfolioState>(
      "emits [PortfolioSuccessState] when portfolio is loaded",
      build: () => portfolioCubit,
      act: (cubit) => cubit.getPortfolio(),
      expect: () => [isA<PortfolioSuccessState>()],
    );

    blocTest<PortfolioCubit, PortfolioState>(
      "emits [PortfolioFailureState] when portfolio loading fails",
      build: () {
        when(() => mockPortfolioRepository.getPortfolio()).thenAnswer(
          (_) async =>
              Result.error(TMError(message: "Error loading portfolio")),
        );
        return portfolioCubit;
      },
      act: (cubit) => cubit.getPortfolio(),
      expect: () => [isA<PortfolioFailureState>()],
    );
  });
}
