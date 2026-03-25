// features/auth/data/repo/auth_repo_impl.dart
import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import '../../../../core/error/failure.dart';
import '../../domin/entity/auth_entity.dart';
import '../../domin/repo/auth_repo.dart';
import '../data_source/remote_data_source/remote_data_source.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;

  AuthRepositoryImpl(this.remoteDataSource);

  @override
  Future<Either<Failure, User>> login({
    required String username,
    required String password,
  }) async {
    try {
      final userModel = await remoteDataSource.login(username, password);

      final user = User(
        id: 0,
        username: "",
        email: "",
        accessToken: userModel.accessToken,
        refreshToken: userModel.refreshToken,
      );

      return Right(user);
    } on DioException catch (e) {
      if (e.response?.statusCode == 401) {
        return Left(Failure("Invalid credentials"));
      } else if (e.type == DioExceptionType.connectionTimeout ||
          e.type == DioExceptionType.sendTimeout ||
          e.type == DioExceptionType.receiveTimeout) {
        return Left(Failure("No internet connection"));
      } else {
        return Left(Failure(e.toString()));
      }
    } catch (e) {
      return Left(Failure(e.toString()));
    }
  }

}