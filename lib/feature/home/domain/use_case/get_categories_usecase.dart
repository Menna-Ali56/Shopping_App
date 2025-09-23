import 'package:cartizy_app/core/network/network.dart';
import 'package:cartizy_app/feature/home/data/repo/repository/home_repository_impl.dart';
import 'package:cartizy_app/feature/home/domain/entities/category_entity.dart';
import 'package:cartizy_app/feature/home/domain/repo/repository/home_repository_contract.dart';

class GetCategoriesUsecase {
  final HomeRepositoryContract _repo;
  GetCategoriesUsecase(
  this. _repo,
  );

  Future<NetworkResult<List<CategoryEntity>>> call() => _repo.getAllCategories();
}


GetCategoriesUsecase injectablCategoriesUsecase() =>GetCategoriesUsecase(injectableHomeRepository());
