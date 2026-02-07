part of 'home_bloc.dart';

@immutable
abstract class HomeEvent {}

class FetchHomeData extends HomeEvent {}

class AddProduct extends HomeEvent {
  final String title;
  final String description;
  final String image;
  final double price;
  final String category;

  AddProduct({
    required this.title,
    required this.description,
    required this.image,
    required this.price,
    required this.category,
  });
}
