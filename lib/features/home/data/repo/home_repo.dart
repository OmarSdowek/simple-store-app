import 'package:dartz/dartz.dart';
import 'package:dio/src/dio_exception.dart';
import 'package:simple_store_app1/core/constant/api_endpoint.dart';
import 'package:simple_store_app1/core/network/api_service.dart';
import 'package:simple_store_app1/core/network/error_handling.dart';
import 'package:simple_store_app1/features/home/data/models/product_model.dart';

import '../../../../core/network/api_exception.dart';

class HomeRepo {

  final ApiService apiService;

  HomeRepo(this.apiService);

  Future<Either<ApiException, List<ProductModel>>> getDataFromApi() async {
    try {

      final response = await apiService.get(
        ApiEndpoints.products,
        queryParameters: {},
      );

      final List<dynamic> products = response.data['products'];

      final productList = products
          .map((item) => ProductModel.fromJson(item))
          .toList();

      return Right(productList);

    } on DioException catch (e) {
      return Left(ErrorHandler.handle(e));
    } catch (e) {
      return Left(
        ApiException(message: "Unexpected error occurred"),
      );
    }
  }
}