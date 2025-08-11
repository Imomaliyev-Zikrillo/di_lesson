import 'package:di_lesso/features/random_dogs/data/models/random_dog_model.dart';
import 'package:di_lesso/features/random_dogs/domain/entities/random_dog_entity.dart';

class DogMapper {
  static RandomDogEntity toEntity(RandomDogModel model) =>
      RandomDogEntity(url: model.url);
}
