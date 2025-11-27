import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'src/presentation/viewmodels/producto_viewmodel.dart';
import 'src/domain/usecases/get_productos_usecase.dart';
import 'src/domain/usecases/create_producto_usecase.dart';
import 'src/domain/usecases/update_producto_usecase.dart';
import 'src/domain/usecases/delete_producto_usecase.dart';
import 'src/data/repositories/producto_repository_impl.dart';
import 'src/data/datasources/producto_api_datasource.dart';

import 'src/presentation/routes/app_routes.dart';

void main() {
  // Inyección de dependencias
  final dataSource = ProductoApiDataSource();
  final repo = ProductoRepositoryImpl(dataSource);
  
  // Casos de uso
  final getProductosUseCase = GetProductosUseCase(repo);
  final createProductoUseCase = CreateProductosUseCase(repo);
  final updateProductoUseCase = UpdateProductoUsecase(repo);
  final deleteProductoUseCase = DeleteProductoUsecase(repo);

  runApp(MyApp(
    getProductosUseCase: getProductosUseCase,
    createProductoUseCase: createProductoUseCase,
    updateProductoUseCase: updateProductoUseCase,
    deleteProductoUseCase: deleteProductoUseCase,
  ));
}

class MyApp extends StatelessWidget {
  final GetProductosUseCase getProductosUseCase;
  final CreateProductosUseCase createProductoUseCase;
  final UpdateProductoUsecase updateProductoUseCase;
  final DeleteProductoUsecase deleteProductoUseCase;

  const MyApp({
    super.key,
    required this.getProductosUseCase,
    required this.createProductoUseCase,
    required this.updateProductoUseCase,
    required this.deleteProductoUseCase,
  });

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(
          create: (_) => ProductoViewModel(
            usecase: getProductosUseCase,
            createProductoUseCase: createProductoUseCase,
            updateProductoUseCase: updateProductoUseCase,
            deleteProductoUseCase: deleteProductoUseCase,
          )..cargarProductos(),
        ),
      ],
      child: MaterialApp(
        title: "Consumo API Flutter",
        initialRoute: "/",
        routes: AppRoutes.routes,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
