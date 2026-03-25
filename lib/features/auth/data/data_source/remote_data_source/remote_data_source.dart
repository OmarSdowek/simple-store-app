// features/auth/data/data_source/remote_data_source/remote_data_source.dart
import '../../models/user_model.dart';

abstract class AuthRemoteDataSource {
  Future<AuthTokensModel> login(String username, String password);
}