// T => qaytadigan tip, Params => usecasega kerak bo'ladigan parameterlar
import 'package:di_lesso/core/app/typedefs/tydefs.dart';

abstract class UseCaseWithParams<T, Params> {
  ResultFuture<T> call(Params params);
}

abstract class UsecasesWithoutParams<T> {
  ResultFuture<T> call();
}
