import 'package:cat_directory_app/features/breeds/presentation/bloc/breeds_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ErrorFooter extends StatelessWidget {
  const ErrorFooter({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          const Text('Error loading more breeds'),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: () => context.read<BreedsBloc>().add(const LoadMoreBreeds()),
            icon: const Icon(Icons.refresh),
            label: const Text('Retry'),
          ),
        ],
      ),
    );
  }
}
