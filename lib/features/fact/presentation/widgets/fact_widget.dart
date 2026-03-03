import 'package:cat_directory_app/features/fact/presentation/cubit/fact_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FactWidget extends StatelessWidget {
  const FactWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FactCubit, FactState>(
      builder: (context, state) {
        return Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.lightbulb_outline),
                    const SizedBox(width: 8),
                    Text(
                      'Fun Fact',
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                switch (state.status) {
                  FactStatus.initial || FactStatus.loading => const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: CircularProgressIndicator(),
                      ),
                    ),
                  FactStatus.loaded => Text(state.fact!.text),
                  FactStatus.failure => Text(
                      state.failure?.message ?? 'Could not load fact',
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.error,
                      ),
                    ),
                },
              ],
            ),
          ),
        );
      },
    );
  }
}
