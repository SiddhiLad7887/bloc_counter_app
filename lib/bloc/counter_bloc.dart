import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_event.dart';
import 'counter_state.dart';

class CounterBloc extends Bloc<CounterEvent, CounterState> {
  CounterBloc() : super(CounterState(counter: 0)) {

    // Increment
    on<Increment>((event, emit) {
      if (state.counter < 10) {
        final newCounter = state.counter + 1;

        if (newCounter == 10) {
          emit(
            CounterState(
              counter: newCounter,
              message: 'Maximum limit reached',
            ),
          );
        } else {
          emit(
            CounterState(
              counter: newCounter,
            ),
          );
        }
      }
    });

    // Decrement
    on<Decrement>((event, emit) {
      if (state.counter > 0) {
        emit(
          CounterState(
            counter: state.counter - 1,
          ),
        );
      }
    });

    // Reset
    on<Reset>((event, emit) {
      emit(
        CounterState(
          counter: 0,
          message: 'Counter reset',
        ),
      );
    });
  }
}