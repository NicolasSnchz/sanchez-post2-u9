# sanchez-post2-u9

Proyecto Flutter para la actividad Unidad 9 - Post Contenido 2.

## Objetivo

Implementar pruebas automatizadas para ProductListScreen usando Flutter, BLoC, MockBloc, widget tests y golden tests.

## Estados probados

- ProductLoading: muestra CircularProgressIndicator.
- ProductSuccess: muestra lista de productos.
- ProductError: muestra mensaje de error.
- retry_button: dispara el evento LoadProducts.

## Estructura

lib/bloc/product_bloc.dart  
lib/model/product.dart  
lib/repository/product_repo.dart  
lib/screen/product_list_screen.dart  

test/widget/product_list_screen_test.dart  
test/golden/product_card_golden_test.dart  
test/goldens/product_card_light.png  
test/goldens/product_card_dark.png  

## Widget tests

Archivo: test/widget/product_list_screen_test.dart

Pruebas implementadas:

1. Loading muestra CircularProgressIndicator.
2. Success muestra Libro Kotlin y precio.
3. Error muestra Sin conexión.
4. El botón retry_button dispara LoadProducts.

Ejecutar widget tests:

flutter test test/widget/product_list_screen_test.dart

## Golden tests

Archivo: test/golden/product_card_golden_test.dart

Pruebas implementadas:

1. ProductCard en tema claro.
2. ProductCard en tema oscuro.

Actualizar golden files cuando el cambio visual sea intencional:

flutter test --update-goldens test/golden/product_card_golden_test.dart

Verificar golden tests:

flutter test test/golden/product_card_golden_test.dart

## Ejecutar todo

flutter test

Salida esperada:

All tests passed!

## Paquetes usados

- flutter_bloc
- mocktail
- bloc_test
- flutter_test

## Commits realizados

- Configura proyecto Flutter base
- Agrega estructura base de productos con BLoC
- Agrega widget tests con MockBloc
- Agrega golden tests para ProductCard
