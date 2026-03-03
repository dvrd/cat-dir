import 'package:cat_directory_app/core/network/dio_client.dart';
import 'package:cat_directory_app/features/breeds/data/models/breed_model.dart';
import 'package:dio/dio.dart';

abstract class BreedsRemoteDataSource {
  Future<List<BreedModel>> getBreeds({required int page, int limit = 10});
}

class BreedsRemoteDataSourceImpl implements BreedsRemoteDataSource {
  final DioClient _client;

  final Dio _catFactDio = Dio(BaseOptions(
    baseUrl: 'https://catfact.ninja',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
  ));

  BreedsRemoteDataSourceImpl(this._client);

  @override
  Future<List<BreedModel>> getBreeds({required int page, int limit = 10}) async {
    // catfact.ninja uses 1-based page numbers
    final response = await _catFactDio.get(
      '/breeds',
      queryParameters: {'page': page + 1, 'limit': limit},
    );

    final data = response.data['data'] as List<dynamic>;
    final breeds = data.map((e) => BreedModel.fromJson(e as Map<String, dynamic>)).toList();

    // Fetch images in parallel from thecatapi
    final breedsWithImages = await Future.wait(
      breeds.map((b) => _fetchImageUrl(b)),
    );

    return breedsWithImages;
  }

  Future<BreedModel> _fetchImageUrl(BreedModel breed) async {
    try {
      final response = await _client.dio.get(
        '/images/search',
        queryParameters: {'breed_name': breed.breed, 'limit': 1},
      );
      final data = response.data as List<dynamic>;
      if (data.isNotEmpty) {
        final url = (data.first as Map<String, dynamic>)['url'] as String?;
        return breed.copyWith(imageUrl: url);
      }
    } catch (_) {
      // No image available — return breed without image
    }
    return breed;
  }
}
