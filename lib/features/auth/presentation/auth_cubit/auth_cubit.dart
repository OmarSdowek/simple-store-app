import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import '../../../../core/error/failure.dart';
import '../../domin/entity/auth_entity.dart';
import '../../domin/use_case/refresh_token_use_case.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final LoginUseCase loginUseCase;

  AuthCubit(this.loginUseCase) : super(AuthInitial());

  Future<void> login({
    required String username,
    required String password,
  }) async {
    emit(AuthLoading());

    final result = await loginUseCase(
      username: username,
      password: password,
    );

    result.fold(
          (failure) {
        emit(AuthError(failure.massge));
      },
          (user) {
        emit(AuthSuccess(user));
      },
    );
  }

}