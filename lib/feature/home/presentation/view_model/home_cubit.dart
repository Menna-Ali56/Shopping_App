import 'package:cartizy_app/core/network/network.dart';

import 'package:cartizy_app/feature/home/domain/entities/category_entity.dart';
import 'package:cartizy_app/feature/home/domain/entities/product_entity.dart';
import 'package:cartizy_app/feature/home/domain/use_case/get_categories_usecase.dart';
import 'package:cartizy_app/feature/home/domain/use_case/get_product_usecase.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:meta/meta.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit(this._getCategoriesUsecase, this._getProductUsecase) : super(HomeCategoryInitial());
  final GetCategoriesUsecase _getCategoriesUsecase;
  final GetProductUsecase _getProductUsecase;
  List<CategoryEntity> categories = [];
  List<ProductEntity> products = [];
  Future<void> getAllCategories() async {
    emit(HomeCategoryLoading());
    final result = await _getCategoriesUsecase.call();

    switch (result) {
      case NetworkSuccess<List<CategoryEntity>>():
        categories = result.data;
        emit(HomeCategorySuccess());
      case NetworkError<List<CategoryEntity>>():
        emit(HomeCategoryError());
    }
  }

  Future<void> getAllProducts() async {
    emit(HomeProductLoading());
    final result = await _getProductUsecase.call();
    switch (result) {
      case NetworkSuccess<List<ProductEntity>>():
        products = result.data;
        emit(HomeProductsSuccess());
      case NetworkError<List<ProductEntity>>():
        emit(HomeProductsError());
    }
  }

  
}
