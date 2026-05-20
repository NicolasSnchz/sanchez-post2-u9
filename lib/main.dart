import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'bloc/product_bloc.dart';
import 'repository/product_repo.dart';
import 'screen/product_list_screen.dart';

void main() {
  runApp(const ProductTestingApp());
}

class ProductTestingApp extends StatelessWidget {
  const ProductTestingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return RepositoryProvider<ProductRepository>(
      create: (_) => FakeProductRepository(),
      child: BlocProvider<ProductBloc>(
        create: (context) => ProductBloc(
          context.read<ProductRepository>(),
        ),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'Product Testing App',
          theme: ThemeData(
            useMaterial3: true,
            colorSchemeSeed: Colors.teal,
          ),
          home: const ProductListScreen(),
        ),
      ),
    );
  }
}
