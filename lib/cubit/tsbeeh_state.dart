part of 'tsbeeh_cubit.dart';
@immutable
sealed class TsbeehState {
  final int counter;
  final int round;
  final int index;

 const TsbeehState({required this.counter,required this.round,required this.index});
  
}

class TsbeehInitial extends TsbeehState {
 const TsbeehInitial({required super.counter, required super.round, required super.index});
}
class TsbeehValueChanged extends TsbeehState {
 const TsbeehValueChanged({required super.counter, required super.round, required super.index});
}

