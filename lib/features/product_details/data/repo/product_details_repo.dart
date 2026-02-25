import 'package:dartz/dartz.dart';
import 'package:dio/src/dio_exception.dart';
import 'package:simple_store_app1/core/constant/api_endpoint.dart';
import 'package:simple_store_app1/core/network/api_service.dart';
import 'package:simple_store_app1/core/network/error_handling.dart';
import 'package:simple_store_app1/features/home/data/models/product_model.dart';

import '../../../../core/network/api_exception.dart';

class ProductDetailsRepo {

  final ApiService apiService;

  ProductDetailsRepo(this.apiService);

  Future<Either<ApiException, ProductModel>> getProductItem(int index) async {
    try {

      final response = await apiService.get(
        "${ApiEndpoints.products}/${index}",
        queryParameters: {},
      );


      final productList =  ProductModel.fromJson(response.data);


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