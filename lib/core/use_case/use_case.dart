import 'package:bookly/core/errors/failures.dart';
import 'package:dartz/dartz.dart';

abstract class UseCase<ReturnType, Param> {
  Future<Either<Failure, ReturnType>> call([Param? param]);
}


class NoParam {}