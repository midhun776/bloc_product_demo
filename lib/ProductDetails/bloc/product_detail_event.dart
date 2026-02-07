part of 'product_detail_bloc.dart';

@immutable
sealed class ProductDetailEvent {}

class FetchProductDetails extends ProductDetailEvent {
  final String productId;

  FetchProductDetails(this.productId);
}
