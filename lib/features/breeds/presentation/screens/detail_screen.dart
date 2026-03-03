import 'package:cached_network_image/cached_network_image.dart';
import 'package:cat_directory_app/features/breeds/domain/entities/breed.dart';
import 'package:cat_directory_app/features/fact/presentation/cubit/fact_cubit.dart';
import 'package:cat_directory_app/features/fact/presentation/widgets/fact_widget.dart';
import 'package:cat_directory_app/injection.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class DetailScreen extends StatelessWidget {
  final Breed breed;
  const DetailScreen({super.key, required this.breed});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => sl<FactCubit>()..loadFact(breed.id),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 260,
              pinned: true,
              flexibleSpace: FlexibleSpaceBar(
                title: Text(
                  breed.name,
                  style: const TextStyle(shadows: [Shadow(blurRadius: 4)]),
                ),
                background: Hero(
                  tag: 'breed_image_${breed.id}',
                  child: breed.imageUrl != null
                      ? CachedNetworkImage(
                          imageUrl: breed.imageUrl!,
                          fit: BoxFit.cover,
                          placeholder: (_, __) => const _HeroPlaceholder(),
                          errorWidget: (_, __, ___) => const _HeroPlaceholder(),
                        )
                      : const _HeroPlaceholder(),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  _InfoSection(breed: breed),
                  const SizedBox(height: 16),
                  const FactWidget(),
                  const SizedBox(height: 32),
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _InfoSection extends StatelessWidget {
  final Breed breed;
  const _InfoSection({required this.breed});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _InfoRow(label: 'Country', value: breed.country),
        _InfoRow(label: 'Origin', value: breed.origin),
        _InfoRow(label: 'Coat', value: breed.coat),
        _InfoRow(label: 'Pattern', value: breed.pattern),
      ],
    );
  }
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String value;

  const _InfoRow({required this.label, required this.value});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 110,
            child: Text(
              label,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
          ),
          Expanded(child: Text(value)),
        ],
      ),
    );
  }
}

class _HeroPlaceholder extends StatelessWidget {
  const _HeroPlaceholder();

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: const Center(child: Icon(Icons.pets, size: 80)),
    );
  }
}
