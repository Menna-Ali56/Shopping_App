import 'package:cartizy_app/core/network/network.dart';
import 'package:cartizy_app/feature/home/data/repo/repository/home_repository_impl.dart';
import 'package:cartizy_app/feature/home/domain/entities/product_entity.dart';
import 'package:cartizy_app/feature/home/domain/repo/data_source/home_data_source_contract.dart';

class GetProductUsecase {
  final HomeDataSourceContract _repo;

  GetProductUsecase(this._repo);

  Future<NetworkResult<List<ProductEntity>>> call() => _repo.getAllProducts();
}


GetProductUsecase injectableProductUsecase() =>
    GetProductUsecase(injectableHomeRepository() as HomeDataSourceContract);
