import 'package:casacrew_core/casacrew_core.dart';

typedef FutureEither<T> = Future<Either<CasacrewError<dynamic>, T>>;
typedef TaskEitherCasacrew<T> = TaskEither<CasacrewError<dynamic>, T>;
