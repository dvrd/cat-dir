import 'package:cat_directory_app/core/network/dio_client.dart';
import 'package:cat_directory_app/features/fact/data/models/fact_model.dart';

abstract class FactRemoteDataSource {
  Future<FactModel> getFact(String breedId);
}

class FactRemoteDataSourceImpl implements FactRemoteDataSource {
  final DioClient _client;
  FactRemoteDataSourceImpl(this._client);

  @override
  Future<FactModel> getFact(String breedId) async {
    final response = await _client.dio.get(
      '/facts',
      queryParameters: {'breed_id': breedId, 'limit': 1},
    );
    final data = response.data as List<dynamic>;
    if (data.isEmpty) {
      return const FactModel(text: 'No fact available for this breed.');
    }
    return FactModel.fromJson(data.first as Map<String, dynamic>);
  }
}
