import 'package:get_it/get_it.dart';
import 'package:di_lesso/features/random_dogs/data/repos/random_dogs_repo_impl.dart';
import 'package:di_lesso/features/random_dogs/data/source/random_dogs_remote_datasource.dart';
import 'package:di_lesso/features/random_dogs/domain/repos/random_dogs_repo.dart';
import 'package:di_lesso/features/random_dogs/domain/usecases/get_random_dog_usecase.dart';
import 'package:di_lesso/features/random_dogs/presentation/provider/dog_provider.dart';
import 'package:dio/dio.dart';

part 'injection_container.main.dart';
