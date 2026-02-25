import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:meta/meta.dart';
import 'package:simple_store_app1/core/constant/api_endpoint.dart';
import 'package:simple_store_app1/core/network/api_service.dart';
import 'package:simple_store_app1/core/network/error_handling.dart';

import '../../../core/network/token_storage.dart';

part 'auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  AuthCubit() : super(AuthInitial());
  final ApiService apiService = ApiService();

  void login({
    required String username,
    required String password,
  }) async {
    try {
      emit(AuthLoading());

      final response = await apiService.post(
        ApiEndpoints.login,
        data: {
          "username": username,
          "password": password,
        },
      );

      final accessToken = response.data["accessToken"];
      final refreshToken = response.data["refreshToken"];

      await TokenStorage.saveTokens(
        accessToken: accessToken,
        refreshToken: refreshToken,
      );

      emit(AuthSuccess());
    }on DioException catch (e) {
      emit(AuthError(ErrorHandler.handle(e).message));
    }
    catch (e) {
      emit(AuthError(e.toString()));
    }
  }



}
