import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/counter_bloc.dart';
import 'bloc/counter_event.dart';
import 'bloc/counter_state.dart';

void main() {
  runApp(
    BlocProvider(
      create: (_) => CounterBloc(),
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'BLoC Counter',
      theme: ThemeData(
        useMaterial3: true,
      ),
      home: const CounterScreen(),
    );
  }
}

class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F6FA),

      appBar: AppBar(
        title: const Text(
          'BLoC Counter',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),

      body: BlocListener<CounterBloc, CounterState>(
        listener: (context, state) {
          if (state.message != null) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();

            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.message!),
                behavior: SnackBarBehavior.floating,
                duration: const Duration(seconds: 2),
              ),
            );
          }
        },

        child: BlocBuilder<CounterBloc, CounterState>(
          builder: (context, state) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [

                    // Counter Card
                    Card(
                      elevation: 5,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 60,
                          vertical: 35,
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'CURRENT COUNT',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                letterSpacing: 1.5,
                              ),
                            ),

                            const SizedBox(height: 15),

                            AnimatedSwitcher(
                              duration:
                                  const Duration(milliseconds: 250),
                              child: Text(
                                '${state.counter}',
                                key: ValueKey(state.counter),
                                style: const TextStyle(
                                  fontSize: 70,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.indigo,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 35),

                    // Increment & Decrement
                    Row(
                      children: [

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: state.counter == 0
                                ? null
                                : () {
                                    context
                                        .read<CounterBloc>()
                                        .add(Decrement());
                                  },
                            icon: const Icon(Icons.remove),
                            label: const Text('Decrement'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.red,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor:
                                  Colors.red.shade200,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                              ),
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: ElevatedButton.icon(
                            onPressed: state.counter == 10
                                ? null
                                : () {
                                    context
                                        .read<CounterBloc>()
                                        .add(Increment());
                                  },
                            icon: const Icon(Icons.add),
                            label: const Text('Increment'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.green,
                              foregroundColor: Colors.white,
                              disabledBackgroundColor:
                                  Colors.green.shade200,
                              padding: const EdgeInsets.symmetric(
                                vertical: 16,
                              ),
                              elevation: 4,
                              shape: RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.circular(16),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // Reset
                    OutlinedButton.icon(
                      onPressed: () {
                        context
                            .read<CounterBloc>()
                            .add(Reset());
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Reset Counter'),
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.indigo,
                        side: const BorderSide(
                          color: Colors.indigo,
                          width: 1.5,
                        ),
                        padding: const EdgeInsets.symmetric(
                          horizontal: 30,
                          vertical: 14,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
