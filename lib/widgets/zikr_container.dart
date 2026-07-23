import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tsbeeh_cubit/cubit/tsbeeh_cubit.dart';
import 'package:tsbeeh_cubit/models/azkar_model.dart';

class ZikrContainer extends StatelessWidget {
  const ZikrContainer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 224, 223, 223),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Row(mainAxisSize: .min,
        mainAxisAlignment: .spaceAround,
        children: [
          IconButton(
            onPressed: () {
             BlocProvider.of<TsbeehCubit>(context).previousZikr();
            },
            icon: Icon(
              Icons.arrow_back_ios,
              color: Colors.black,
              size: 35,
            ),
          ),
          BlocBuilder<TsbeehCubit, TsbeehState>(
            builder: (context, state) {
              return Expanded(
                child: Center(
                  child: Text(
                    AzkarModel().tasbeh[state.index],
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: .w600,
                      color: Colors.black,
                    ),
                  ),
                ),
              );
            },
          ),
          IconButton(
            onPressed: () {
              BlocProvider.of<TsbeehCubit>(context).nextZikr();
            },
            icon: Icon(
              Icons.arrow_forward_ios,
              color: Colors.black,
              size: 35,
            ),
          ),
        ],
      ),
    );
  }
}