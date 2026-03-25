import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entity/auth_entity.dart';

abstract class AuthRepository {
  Future<Either<Failure, User>> login({
    required String username,
    required String password,
  });
}