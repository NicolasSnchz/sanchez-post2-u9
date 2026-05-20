import '../model/product.dart';

abstract class ProductRepository {
  Future<List<Product>> getProducts();
}

class FakeProductRepository implements ProductRepository {
  @override
  Future<List<Product>> getProducts() async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    return const [
      Product(id: '1', name: 'Libro Flutter', price: 39.99),
      Product(id: '2', name: 'Libro Kotlin', price: 45.00),
      Product(id: '3', name: 'Guía Testing Móvil', price: 29.50),
    ];
  }
}
