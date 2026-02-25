import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:simple_store_app1/core/network/api_service.dart';
import 'package:simple_store_app1/features/home/data/repo/home_repo.dart';

import '../../data/models/product_model.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeInitial());
 final HomeRepo _homeRepo = HomeRepo(ApiService());


 void getDataFromApi() async {
   emit(HomeLoading());
   final response = await _homeRepo.getDataFromApi();
   response.fold(
         (l) => emit(HomeError(l.message)),
         (r) => emit(HomeSuccess(r)),
   );
 }




}
