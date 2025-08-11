// import 'package:di_lesso/core/app/typedefs/tydefs.dart';
// import 'package:di_lesso/core/app/usecases/usecases.dart';
// import 'package:di_lesso/features/random_dogs/domain/repos/random_dogs_repo.dart';

// class GetDogUsecase extends UseCaseWithParams<String, GetDogUsecaseParams> {
//   final RandomDogsRepo randomDogsRepo;

//   GetDogUsecase({required this.randomDogsRepo});

//   @override
//   ResultFuture<String> call(GetDogUsecaseParams params) async {
//     return await randomDogsRepo.getDog(params.name, params.age);
//   }
// }

// class GetDogUsecaseParams {
//   final String name;
//   final int age;

//   GetDogUsecaseParams({required this.name, required this.age});
// }
