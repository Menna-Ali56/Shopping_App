part of 'home_cubit.dart';

@immutable
sealed class HomeState {}

final class HomeCategoryInitial extends HomeState {}

final class HomeCategoryLoading extends HomeState {}

final class HomeCategorySuccess extends HomeState {}

final class HomeCategoryError extends HomeState {}

final class HomeProductLoading extends HomeState {}

final class HomeProductsSuccess extends HomeState {}

final class HomeProductsError extends HomeState {}