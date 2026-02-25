import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:simple_store_app1/core/network/api_service.dart';

import '../../../home/data/models/product_model.dart';
import '../../data/repo/product_details_repo.dart';

part 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  ProductDetailsCubit() : super(ProductDetailsInitial());

  final ProductDetailsRepo productDetailsRepo = ProductDetailsRepo(ApiService());

  Future<void> getProductItem(int index)async {
    emit(ProductDetailsLoading());

    final result = await productDetailsRepo.getProductItem(index);

    result.fold(
          (l) => emit(ProductDetailsError(l.message)),
          (r) => emit(ProductDetailsSuccess(r)),
    );
  }
}
