import '../../domain/entities/producto_entity.dart';
import '../datasources/base_datasources.dart';
import '../models/producto_model.dart';
import 'base_repository.dart';

class ProductoRepositoryImpl implements BaseRepository{
  final BaseDataSource ds;

  ProductoRepositoryImpl(this.ds);

  @override
  Future<List<ProductEntity>> getProductos() {
    return ds.fetchProductos();
  }

  @override
  Future<ProductEntity> createProductos(ProductEntity p) {
    return ds.createProductos({
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });
  }

  @override
  Future<bool> deleteProductos(String id) {
    return ds.deleteProductos(id);
  }

  @override
  Future<ProductEntity> updateProductos(String id, ProductEntity p) {
    return ds.updateProductos(id, {
      "nombre": p.nombre,
      "precio": p.precio,
      "stock": p.stock,
      "categoria": p.categoria,
    });
  }


}