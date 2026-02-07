import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_bloc/Home/model/product_model.dart';
import 'package:meta/meta.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  HomeBloc() : super(HomeInitial()) {
    on<FetchHomeData>(_fetchHomeData);
    on<AddProduct>(_addProduct);
  }

  final Dio dio = Dio();

  List<Product> _products = [];
  List<String> _categories = [];

  Future<void> _fetchHomeData(
    FetchHomeData event,
    Emitter<HomeState> emit,
  ) async {
    emit(HomeLoading());

    try {
      final productsRes =
          await dio.get('https://fakestoreapi.com/products');
      final categoriesRes =
          await dio.get('https://fakestoreapi.com/products/categories');

      _products = (productsRes.data as List)
          .map((e) => Product.fromJson(e))
          .toList();

      _categories = List<String>.from(categoriesRes.data);
      _categories.addAll(["unisex shoes", "toys", "vessels"]);

      emit(HomeLoaded(products: _products, categories: _categories));
    } catch (_) {
      emit(HomeError('Failed to load data'));
    }
  }

  Future<void> _addProduct(
    AddProduct event,
    Emitter<HomeState> emit,
  ) async {
    emit(ProductAdding());

    try {
      final response = await dio.post(
        'https://fakestoreapi.com/products',
        data: {
          "title": event.title,
          "price": event.price,
          "description": event.description,
          "image": event.image,
          "category": event.category,
        },
      );

      final newProduct = Product.fromJson(response.data);

      _products.insert(0, newProduct);

      emit(HomeLoaded(
        products: _products,
        categories: _categories,
      ));
    } catch (_) {
      emit(HomeError('Failed to add product'));
    }
  }
}
