import 'package:cartizy_app/core/network/network.dart';
import 'package:cartizy_app/feature/home/data/model/response/product_response_dto.dart';
import 'package:cartizy_app/feature/home/domain/entities/category_entity.dart';
import 'package:cartizy_app/feature/home/domain/entities/product_entity.dart';

abstract class HomeRepositoryContract {
  Future<NetworkResult<List<CategoryEntity>>> getAllCategories();
  Future<NetworkResult<List<ProductEntity>>>
  getAllProducts();
 
}
