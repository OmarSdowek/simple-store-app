import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:simple_store_app1/core/route/routes.dart';
import 'package:simple_store_app1/features/home/presentation/home_cubit/home_cubit.dart';
import 'package:simple_store_app1/features/home/presentation/views/home_screen.dart';
import '../../features/auth/data/data_source/remote_data_source/data_source_implementation.dart';
import '../../features/auth/data/repo/auth_repo_implement.dart';
import '../../features/auth/domin/use_case/refresh_token_use_case.dart';
import '../../features/auth/presentation/auth_cubit/auth_cubit.dart';
import '../../features/auth/presentation/views/login_screen.dart';
import '../../features/home/data/models/product_model.dart';
import '../../features/product_details/presentation/product_details_cubit/product_details_cubit.dart';
import '../../features/product_details/presentation/views/product_details_screen.dart';
import '../network/api_service.dart';

class AppRoutes {
  static Route onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.login:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => AuthCubit(
              LoginUseCase(
                AuthRepositoryImpl(
                  AuthRemoteDataSourceImpl(
                    ApiService(),
                  ),
                ),
              ),
            ),            child: LoginScreen(),
          ),
        );
      case Routes.home:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => HomeCubit(),
            child: HomeScreen(),
          ),
        );
      case Routes.productDetails:
        final product = settings.arguments as ProductModel;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => ProductDetailsCubit(),
            child: ProductDetailsScreen(productId: product.id,),
          ),
        );
      default:
        return CupertinoPageRoute(builder: (context) => Scaffold());
    }
  }
}
