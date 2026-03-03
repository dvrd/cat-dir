import 'package:cat_directory_app/features/breeds/presentation/bloc/breeds_bloc.dart';
import 'package:cat_directory_app/features/breeds/presentation/widgets/breed_card.dart';
import 'package:cat_directory_app/features/breeds/presentation/widgets/error_footer.dart';
import 'package:cat_directory_app/features/breeds/presentation/widgets/skeleton_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _scrollController = ScrollController();
  final _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_onScroll)
      ..dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<BreedsBloc>().add(const LoadMoreBreeds());
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final current = _scrollController.offset;
    return current >= maxScroll * 0.9;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cat Directory'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Search breeds...',
              leading: const Icon(Icons.search),
              trailing: [
                BlocBuilder<BreedsBloc, BreedsState>(
                  buildWhen: (p, c) => p.query != c.query,
                  builder: (_, state) => state.query.isNotEmpty
                      ? IconButton(
                          icon: const Icon(Icons.clear),
                          onPressed: () {
                            _searchController.clear();
                            context.read<BreedsBloc>().add(const SearchBreeds(''));
                          },
                        )
                      : const SizedBox.shrink(),
                ),
              ],
              onChanged: (q) => context.read<BreedsBloc>().add(SearchBreeds(q)),
            ),
          ),
          const SizedBox(height: 8),
          Expanded(
            child: BlocBuilder<BreedsBloc, BreedsState>(
              builder: (context, state) {
                if (state.status == BreedsStatus.initial ||
                    state.status == BreedsStatus.loading) {
                  return ListView.builder(
                    itemCount: 6,
                    itemBuilder: (_, __) => const SkeletonCard(),
                  );
                }

                if (state.status == BreedsStatus.failure && state.breeds.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.wifi_off, size: 64),
                        const SizedBox(height: 16),
                        Text(state.failure?.message ?? 'Something went wrong'),
                        const SizedBox(height: 16),
                        FilledButton.icon(
                          onPressed: () => context.read<BreedsBloc>().add(const LoadBreeds()),
                          icon: const Icon(Icons.refresh),
                          label: const Text('Try again'),
                        ),
                      ],
                    ),
                  );
                }

                return RefreshIndicator(
                  onRefresh: () async {
                    context.read<BreedsBloc>().add(const RefreshBreeds());
                    await context.read<BreedsBloc>().stream.firstWhere(
                          (s) => s.status == BreedsStatus.success || s.status == BreedsStatus.failure,
                        );
                  },
                  child: ListView.builder(
                    controller: _scrollController,
                    itemCount: state.breeds.length + 1,
                    itemBuilder: (context, index) {
                      if (index == state.breeds.length) {
                        if (state.status == BreedsStatus.loadingMore) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: CircularProgressIndicator()),
                          );
                        }
                        if (state.status == BreedsStatus.failure) {
                          return const ErrorFooter();
                        }
                        if (state.hasReachedMax) {
                          return const Padding(
                            padding: EdgeInsets.all(16),
                            child: Center(child: Text('All breeds loaded')),
                          );
                        }
                        return const SizedBox.shrink();
                      }
                      return BreedCard(breed: state.breeds[index]);
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
