import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/portfolio/portfolio_cubit.dart";
import "package:trade_market/presentation/screens/portfolio/widgets/portfolio_body.dart";

class PortfolioScreen extends StatelessWidget {
  static const String routeName = "/portfolioScreen";

  const PortfolioScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
        body: BlocBuilder<PortfolioCubit, PortfolioState>(
          builder: (context, state) => Stack(
            children: [
              const PortfolioBody(),
              if (state is PortfolioLoadingState) ...[
                ModalBarrier(
                  dismissible: false,
                  color: Colors.black.withValues(alpha: .05),
                ),
                const Center(child: CircularProgressIndicator()),
              ],
            ],
          ),
        ),
      );
}
