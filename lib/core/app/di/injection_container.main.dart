part of 'injection_container.dart';

final locator = GetIt.instance;

/// DI => Dependency Injection
/// registerLazySingleton => kerak bo'lgan paytda yaratiladi va faqat bitta instance bo'ladi
Future<void> initDI() async {
  initRandomDog();
}

Future<void> initRandomDog() async {
  locator
    ..registerLazySingleton<Dio>(() => Dio())
    ..registerLazySingleton<RandomDogsRemoteDatasource>(
      () => RandomDogsRemoteDatasourceImpl(dio: locator<Dio>()),
    )
    ..registerLazySingleton<RandomDogsRepo>(
      () => RandomDogsRepoImpl(
        randomDogsRemoteDatasource: locator<RandomDogsRemoteDatasource>(),
      ),
    )
    ..registerLazySingleton<GetRandomDogUsecase>(
      () => GetRandomDogUsecase(randomDogsRepo: locator<RandomDogsRepo>()),
    )
    ..registerLazySingleton(
      () => DogProvider(randomDogUsecase: locator<GetRandomDogUsecase>()),
    );
}
