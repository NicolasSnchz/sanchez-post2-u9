import 'package:bloc_test/bloc_test.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:sanchez_post2_u9/bloc/product_bloc.dart';
import 'package:sanchez_post2_u9/model/product.dart';
import 'package:sanchez_post2_u9/screen/product_list_screen.dart';

class MockProductBloc extends MockBloc<ProductEvent, ProductState>
    implements ProductBloc {}

void main() {
  late MockProductBloc mockBloc;

  setUpAll(() {
    registerFallbackValue(LoadProducts());
  });

  setUp(() {
    mockBloc = MockProductBloc();
  });

  tearDown(() {
    mockBloc.close();
  });

  void arrangeState(ProductState state) {
    whenListen(
      mockBloc,
      Stream<ProductState>.empty(),
      initialState: state,
    );
    when(() => mockBloc.state).thenReturn(state);
  }

  Widget buildSubject() {
    return MaterialApp(
      home: BlocProvider<ProductBloc>.value(
        value: mockBloc,
        child: const ProductListScreen(),
      ),
    );
  }

  testWidgets('shows CircularProgressIndicator when Loading', (tester) async {
    arrangeState(ProductLoading());

    await tester.pumpWidget(buildSubject());

    expect(find.byType(CircularProgressIndicator), findsOneWidget);
  });

  testWidgets('shows product list when Success', (tester) async {
    final products = [
      const Product(id: '1', name: 'Libro Kotlin', price: 45.0),
    ];

    arrangeState(ProductSuccess(products));

    await tester.pumpWidget(buildSubject());

    expect(find.text('Libro Kotlin'), findsOneWidget);
    expect(find.text('\$45.0'), findsOneWidget);
  });

  testWidgets('shows error message when Error', (tester) async {
    arrangeState(ProductError('Sin conexión'));

    await tester.pumpWidget(buildSubject());

    expect(find.text('Sin conexión'), findsOneWidget);
  });

  testWidgets('retry button dispatches LoadProducts event', (tester) async {
    arrangeState(ProductError('Error de red'));

    await tester.pumpWidget(buildSubject());

    expect(find.byKey(const Key('retry_button')), findsOneWidget);

    await tester.tap(find.byKey(const Key('retry_button')));
    await tester.pump();

    verify(() => mockBloc.add(any(that: isA<LoadProducts>()))).called(1);
  });
}
