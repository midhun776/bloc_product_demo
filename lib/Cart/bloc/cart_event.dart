part of 'cart_bloc.dart';

@immutable
sealed class CartEvent {}

class AddToCart extends CartEvent {
  final Product product;
  AddToCart(this.product);
}

class RemoveFromCart extends CartEvent {
  final int productId;
  RemoveFromCart(this.productId);
}

class IncreaseQuantity extends CartEvent {
  final int productId;
  IncreaseQuantity(this.productId);
}

class DecreaseQuantity extends CartEvent {
  final int productId;
  DecreaseQuantity(this.productId);
}

class ClearCart extends CartEvent {}