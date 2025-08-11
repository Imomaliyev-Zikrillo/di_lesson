import 'package:flutter/material.dart';

import 'package:di_lesso/features/random_dogs/domain/entities/random_dog_entity.dart';
import 'package:di_lesso/features/random_dogs/domain/usecases/get_random_dog_usecase.dart';

class DogProvider extends ChangeNotifier {
  bool isLoading = false;

  RandomDogEntity? dog;

  String? errorMessage;

  GetRandomDogUsecase randomDogUsecase;

  DogProvider({required this.randomDogUsecase});

  Future<void> getRandomDog() async {
    errorMessage = null;
    notifyListeners();
    isLoading = true;
    final result = await randomDogUsecase();
    result.fold(
      (l) {
        errorMessage = l.message;
        notifyListeners();
      },
      (dogData) {
        dog = dogData;
        notifyListeners();
      },
    );
    isLoading = false;
    notifyListeners();
  }
}
