import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/data/data_cubit.dart";

class DashboardBody extends StatelessWidget {
  const DashboardBody({super.key});

  @override
  Widget build(BuildContext context) => BlocListener(
    listener: (context, state) {
      if(state is DataFailureState) {

      }
    },
    child: BlocBuilder<DataCubit, DataState>(
      builder:
          (context, state) => Center(
            child: SizedBox(
              width: 100,
              height: 100,
              child: Text(
                state is DataSuccessState
                    ? state.portfolio.portfolio.balance.netValue.toString()
                    : "",
              ),
            ),
          ),
    ),
  );
}
