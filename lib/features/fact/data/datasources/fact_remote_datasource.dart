import 'package:cat_directory_app/core/network/dio_client.dart';
import 'package:cat_directory_app/features/fact/data/models/fact_model.dart';
import 'package:dio/dio.dart';

abstract class FactRemoteDataSource {
  Future<FactModel> getFact(String breedId);
}

class FactRemoteDataSourceImpl implements FactRemoteDataSource {
  final DioClient _client;

  // Separate Dio instance — different base URL, no API key needed
  final Dio _factDio = Dio(BaseOptions(
    baseUrl: 'https://catfact.ninja',
    connectTimeout: const Duration(seconds: 10),
    receiveTimeout: const Duration(seconds: 15),
  ));

  FactRemoteDataSourceImpl(this._client);

  @override
  Future<FactModel> getFact(String breedId) async {
    final response = await _factDio.get('/fact');
    final data = response.data as Map<String, dynamic>;
    return FactModel(text: data['fact'] as String);
  }
}
