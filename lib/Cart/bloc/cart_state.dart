part of 'cart_bloc.dart';

@immutable
class CartState {
  final List<CartItem> items;

  const CartState(this.items);

  double get totalAmount => items.fold(0, (sum, item) => sum + item.totalPrice);
}
