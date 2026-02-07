part of 'home_bloc.dart';

@immutable
abstract class HomeState {}

class HomeInitial extends HomeState {}

class HomeLoading extends HomeState {}

class HomeLoaded extends HomeState {
  final List<Product> products;
  final List<String> categories;

  HomeLoaded({
    required this.products,
    required this.categories,
  });
}

class HomeError extends HomeState {
  final String message;
  HomeError(this.message);
}

class ProductAdding extends HomeState {}

class ProductAdded extends HomeState {
  final Product product;
  ProductAdded(this.product);
}

