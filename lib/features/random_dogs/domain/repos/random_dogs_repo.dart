import 'package:di_lesso/core/app/typedefs/tydefs.dart';
import 'package:di_lesso/features/random_dogs/domain/entities/random_dog_entity.dart';

abstract class RandomDogsRepo {
  ResultFuture<RandomDogEntity> getRandomDog();
  // ResultFuture<String> getDog(String name, int age);
}
