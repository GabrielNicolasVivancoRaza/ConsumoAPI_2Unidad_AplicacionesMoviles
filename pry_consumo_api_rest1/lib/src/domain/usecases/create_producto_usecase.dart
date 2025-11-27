import '../entities/producto_entity.dart';
import '../../data/repositories/base_repository.dart';

class CreateProductosUseCase{
  final BaseRepository repository;

  CreateProductosUseCase(this.repository);

  Future<ProductEntity> call(ProductEntity producto){
    return repository.createProductos(producto);
  }
}