import 'package:di_lesso/core/app/exceptions/app_exceptions.dart';
import 'package:di_lesso/features/random_dogs/data/models/random_dog_model.dart';
import 'package:dio/dio.dart';

abstract class RandomDogsRemoteDatasource {
  Future<RandomDogModel> getRandomDog();
}

class RandomDogsRemoteDatasourceImpl implements RandomDogsRemoteDatasource {
  final Dio dio;

  RandomDogsRemoteDatasourceImpl({required this.dio});

  @override
  Future<RandomDogModel> getRandomDog() async {
    try {
      final response = await dio.get("https://randomfox.ca/floof/");
      if (response.statusCode == 200) {
        return RandomDogModel.fromJson(response.data);
      }
      throw ServerException(
        message: response.statusMessage.toString(),
        statusCode: response.statusCode ?? 500,
      );
    } catch (e) {
      throw ServerException(message: e.toString(), statusCode: 500);
    }
  }
}
