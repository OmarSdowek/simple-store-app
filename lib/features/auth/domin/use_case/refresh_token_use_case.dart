import 'package:dartz/dartz.dart';
import '../../../../core/error/failure.dart';
import '../entity/auth_entity.dart';
import '../repo/auth_repo.dart';

class LoginUseCase {
  final AuthRepository repository;

  LoginUseCase(this.repository);

  Future<Either<Failure, User>> call({
    required String username,
    required String password,
  }) {
    return repository.login(
      username: username,
      password: password,
    );
  }
}