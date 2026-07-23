import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsbeeh_cubit/cubit/tsbeeh_cubit.dart';
import 'package:tsbeeh_cubit/widgets/outlined_reset_button.dart';
import 'package:tsbeeh_cubit/widgets/tsbeeh_button.dart';
import 'package:tsbeeh_cubit/widgets/zikr_container.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.orange,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ZikrContainer(),
            ),
            SizedBox(height: 10),
            BlocBuilder<TsbeehCubit, TsbeehState>(
              builder: (context, state) {
                return Text(
                  '${state.counter}/32',
                  style: TextStyle(
                    fontSize: 40,
                    fontWeight: .w600,
                    color: Colors.black,
                  ),
                );
              },
            ),
            SizedBox(height: 15),
            BlocBuilder<TsbeehCubit, TsbeehState>(
              builder: (context, state) {
                return Text(
                  'Round ${state.round}',
                  style: TextStyle(
                    fontSize: 25,
                    fontWeight: .w600,
                    color: Colors.black,
                  ),
                );
              },
            ),
            SizedBox(height: 20),
            Row(
              children: [
                SizedBox(width: 5),
                OutlinedResetButton(),
              ],
            ),
            SizedBox(height: 40),
            InkWell(
              onLongPress: () {
              BlocProvider.of<TsbeehCubit>(context).increment();
              },
              onTap: () {
               BlocProvider.of<TsbeehCubit>(context).increment();
              },
              child: TsbeehButton(),
            ),
          ],
        ),
      ),
    );
  }
}