import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_application_bloc/Cart/view/my_cart_page.dart';
import 'package:flutter_application_bloc/Home/view/my_home_page.dart';
import 'package:flutter_application_bloc/ProductDetails/view/product_details_page.dart';
import 'package:flutter_application_bloc/common/routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.home:
        return MaterialPageRoute(builder: (_) => MyHomePage());

      case Routes.productDetails:
        final String productId = settings.arguments as String;
        return MaterialPageRoute(
          builder: (_) => ProductDetailsPage(productId: productId),
        );

      case Routes.cart:
        return MaterialPageRoute(builder: (_) => MyCartPage());

      default:
        return MaterialPageRoute(
          builder: (_) => Scaffold(body: Text("Route not found")),
        );
    }
  }
}
