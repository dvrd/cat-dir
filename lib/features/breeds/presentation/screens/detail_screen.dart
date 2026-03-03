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
        Text(
          'About',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
        ),
        const SizedBox(height: 8),
        Text(breed.description),
        const SizedBox(height: 16),
        _InfoRow(label: 'Origin', value: breed.origin),
        if (breed.countryCode != null)
          _InfoRow(label: 'Country', value: breed.countryCode!),
        _InfoRow(label: 'Life Span', value: '${breed.lifeSpan} years'),
        _InfoRow(label: 'Temperament', value: breed.temperament),
        if (breed.coatLength != null)
          _InfoRow(
            label: 'Coat',
            value: _coatDescription(breed.coatLength!),
          ),
      ],
    );
  }

  String _coatDescription(int length) {
    return switch (length) {
      0 => 'Hairless',
      1 => 'Short',
      2 => 'Medium-Short',
      3 => 'Medium',
      4 => 'Medium-Long',
      5 => 'Long',
      _ => 'Unknown',
    };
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
