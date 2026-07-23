import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsbeeh_cubit/cubit/tsbeeh_cubit.dart';


class OutlinedResetButton extends StatelessWidget {
  const OutlinedResetButton({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
      onPressed: () {
        BlocProvider.of<TsbeehCubit>(context).reset();
      },
      style: OutlinedButton.styleFrom(
        side: BorderSide(color: Colors.cyan),
      ),
      child: Text(
        'Reset',
        style: TextStyle(
          fontSize: 20,
          fontWeight: .w600,
          color: Colors.black,
        ),
      ),
    );
  }
}