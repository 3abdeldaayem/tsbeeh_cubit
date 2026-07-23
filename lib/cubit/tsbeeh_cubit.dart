import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:tsbeeh_cubit/models/azkar_model.dart';


part 'tsbeeh_state.dart';

class TsbeehCubit extends Cubit<TsbeehState> {
  TsbeehCubit() : super(TsbeehInitial(counter: 0, round: 0, index: 0));
 final azkarList = AzkarModel().tasbeh;
  void increment(){
    if(state.counter >= 32){
      emit(TsbeehValueChanged(counter: 0,round: state.round + 1, index: state.index));
    }else{
    emit(TsbeehValueChanged(counter: state.counter + 1, round: state.round, index: state.index));
    }
  }

  void reset(){
    emit(TsbeehInitial(counter: 0, round: 0, index: 0));
  }
  
  void nextZikr(){
    if(state.index >= azkarList.length - 1){
      emit(TsbeehValueChanged(counter: 0, round: state.round, index: 0));
    }else{
      emit(TsbeehValueChanged(counter: 0, round: state.round, index: state.index + 1));
    }
  }

  void previousZikr(){
    if(state.index <= 0){
      emit(TsbeehValueChanged(counter: 0, round: state.round, index: azkarList.length - 1));
    }else{
      emit(TsbeehValueChanged(counter: 0, round: state.round, index: state.index - 1));
    }
  }
}
