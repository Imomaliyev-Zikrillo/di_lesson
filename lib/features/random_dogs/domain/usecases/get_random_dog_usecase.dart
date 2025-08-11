import 'package:di_lesso/core/app/typedefs/tydefs.dart';
import 'package:di_lesso/core/app/usecases/usecases.dart';
import 'package:di_lesso/features/random_dogs/domain/entities/random_dog_entity.dart';
import 'package:di_lesso/features/random_dogs/domain/repos/random_dogs_repo.dart';

class GetRandomDogUsecase extends UsecasesWithoutParams<RandomDogEntity> {
  final RandomDogsRepo randomDogsRepo;

  GetRandomDogUsecase({required this.randomDogsRepo});
  @override
  ResultFuture<RandomDogEntity> call() async {
    return await randomDogsRepo.getRandomDog();
  }
}
