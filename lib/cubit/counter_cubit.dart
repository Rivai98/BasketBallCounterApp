import 'package:basketball_counter_app/cubit/counter_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(CounterIntialState());

  int counterAValue = 0;
  int counterBValue = 0; 


  void incrementCounterA({required  String team ,required int buttonNumber}){

 if(team == 'A'){
  counterAValue += buttonNumber;
  emit(CounterAStateIncrement());
 }else if(team == 'B'){
  counterBValue += buttonNumber;
  emit(CounterBStateIncrement());
 }
  }

  void resetCounter(){
    counterAValue = 0;
    counterBValue = 0;
    emit(CounterIntialState());
  }
}
