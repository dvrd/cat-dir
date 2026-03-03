import 'package:cat_directory_app/core/network/dio_client.dart';
import 'package:cat_directory_app/features/breeds/data/models/breed_model.dart';

abstract class BreedsRemoteDataSource {
  Future<List<BreedModel>> getBreeds({required int page, int limit = 10});
}

class BreedsRemoteDataSourceImpl implements BreedsRemoteDataSource {
  final DioClient _client;
  BreedsRemoteDataSourceImpl(this._client);

  @override
  Future<List<BreedModel>> getBreeds({required int page, int limit = 10}) async {
    final response = await _client.dio.get(
      '/breeds',
      queryParameters: {'page': page, 'limit': limit},
    );
    final data = response.data as List<dynamic>;
    return data
        .map((e) => BreedModel.fromJson(e as Map<String, dynamic>))
        .toList();
  }
}
