import 'package:bloc/bloc.dart';
import 'package:dio/dio.dart';
import 'package:flutter_application_bloc/Home/model/product_model.dart';
import 'package:meta/meta.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  ProductDetailBloc() : super(ProductDetailInitial()) {
    on<FetchProductDetails>(_fetchProductDetails);
  }

  final Dio _dio = Dio();

  Product product = Product();

  Future<void> _fetchProductDetails(
    FetchProductDetails event,
    Emitter<ProductDetailState> emit,
  ) async {
    emit(ProductDetailLoading());

    try {
      final response = await _dio.get(
        'https://fakestoreapi.com/products/${event.productId}',
      );

      product = Product.fromJson(response.data);

      emit(ProductDetailLoaded(product));
    } catch (e) {
      emit(ProductDetailError(e.toString()));
    }
  }
}
