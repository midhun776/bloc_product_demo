import 'package:flutter/material.dart';
import 'package:flutter_application_bloc/Cart/bloc/cart_bloc.dart';
import 'package:flutter_application_bloc/Home/bloc/home_bloc.dart';
import 'package:flutter_application_bloc/Home/view/my_home_page.dart';
import 'package:flutter_application_bloc/ProductDetails/bloc/product_detail_bloc.dart';
import 'package:flutter_application_bloc/common/router.dart';
import 'package:flutter_application_bloc/common/routes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

void main() {
  runApp(
    MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => HomeBloc()),
        BlocProvider(create: (_) => ProductDetailBloc()),
        BlocProvider(create: (_) => CartBloc()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      initialRoute: Routes.home,
      onGenerateRoute: AppRouter.generateRoute,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: const MyHomePage(),
    );
  }
}
