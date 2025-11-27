// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';
import 'package:pry_consumo_api_rest1/main.dart';
import 'package:pry_consumo_api_rest1/src/data/datasources/producto_api_datasource.dart';
import 'package:pry_consumo_api_rest1/src/data/repositories/producto_repository_impl.dart';
import 'package:pry_consumo_api_rest1/src/domain/usecases/get_productos_usecase.dart';

void main() {
  testWidgets('App carga correctamente', (WidgetTester tester) async {
    // Setup de dependencias para el test
    final dataSource = ProductoApiDataSource();
    final repo = ProductoRepositoryImpl(dataSource);
    final usecase = GetProductosUseCase(repo);

    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp(usecase: usecase));
    await tester.pump();

    // Verificar que la app carga con el título correcto
    expect(find.text('Productos'), findsOneWidget);
  });
}
