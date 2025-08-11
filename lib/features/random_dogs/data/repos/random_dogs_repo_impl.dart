import 'package:dartz/dartz.dart';
import 'package:di_lesso/core/app/exceptions/app_exceptions.dart';
import 'package:di_lesso/core/app/typedefs/tydefs.dart';
import 'package:di_lesso/features/random_dogs/data/mapper/dog_mapper.dart';
import 'package:di_lesso/features/random_dogs/data/source/random_dogs_remote_datasource.dart';
import 'package:di_lesso/features/random_dogs/domain/entities/random_dog_entity.dart';
import 'package:di_lesso/features/random_dogs/domain/repos/random_dogs_repo.dart';

class RandomDogsRepoImpl implements RandomDogsRepo {
  final RandomDogsRemoteDatasource randomDogsRemoteDatasource;

  RandomDogsRepoImpl({required this.randomDogsRemoteDatasource});
  @override
  ResultFuture<RandomDogEntity> getRandomDog() async {
    try {
      final result = await randomDogsRemoteDatasource.getRandomDog();
      return Right(DogMapper.toEntity(result));
    } on ServerException catch (e) {
      return Left(e);
    }
  }
}
