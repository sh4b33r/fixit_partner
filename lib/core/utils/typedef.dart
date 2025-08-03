import 'package:dartz/dartz.dart';
import 'package:fixit_partner/core/errors/failure.dart';

typedef ResultFuture<T> = Future<Either<Failure,T>>;