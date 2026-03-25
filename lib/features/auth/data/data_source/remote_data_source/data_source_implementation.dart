import 'package:simple_store_app1/core/network/api_service.dart';
import '../../../../../core/constant/api_endpoint.dart';
import '../../models/user_model.dart';
import 'remote_data_source.dart';

class AuthRemoteDataSourceImpl implements AuthRemoteDataSource {
  final ApiService apiService;

  AuthRemoteDataSourceImpl(this.apiService);

  @override
  Future<AuthTokensModel> login(String username, String password) async {
    final response = await apiService.post(
      ApiEndpoints.login,
      data: {
        "username": username,
        "password": password,
      },
    );
    return AuthTokensModel.fromJson(response.data);
  }

}