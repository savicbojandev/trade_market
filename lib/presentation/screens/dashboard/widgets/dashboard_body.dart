import "package:flutter/material.dart";
import "package:flutter_bloc/flutter_bloc.dart";
import "package:trade_market/application/cubit/data/data_cubit.dart";

class DashboardBody extends StatelessWidget {
  const DashboardBody({super.key});

  @override
  Widget build(BuildContext context) => BlocBuilder<DataCubit, DataState>(
    builder:
        (context, state) => Center(
          child: Container(
            width: 100,
            height: 100,
            color: state is DataSuccessState ? Colors.green : Colors.red,
          ),
        ),
  );
}
